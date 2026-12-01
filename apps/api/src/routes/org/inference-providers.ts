import { desc, eq } from "@saas/db/drizzle"
import { GatewayProviderTable } from "@saas/db/schema"
import { type GatewayProviderSummary } from "@saas/shared/types/den/gateway"
import { gatewayMemberConnectionsResponseSchema } from "@saas/shared/types/den/inference"
import type { Context, Hono } from "hono"
import { describeRoute } from "hono-openapi"
import { z } from "zod"
import { db } from "../../db.js"
import { env } from "../../env.js"
import { gatewayManagementUnavailable } from "../../gateway-deployment.js"
import {
  effectiveGatewaySummaryGrants,
  gatewaySummary,
  GatewayWriteError,
  readGatewaySummaries,
} from "../../llm/gateway-matrix.js"
import { gatewayMemberConnections } from "../../llm/gateway-member-connections.js"
import { orgMemberRoute, queryValidator, userSessionRoute } from "../../middleware/index.js"
import { forbiddenSchema, invalidRequestSchema, jsonResponse, unauthorizedSchema } from "../../openapi.js"
import { publicRequestUrl } from "../../request-url.js"
import {
  hasPermission,
  orgAccessFailureStatus,
  permissionFailureHeaders,
  requirePermission,
  type OrgRouteVariables,
} from "./shared.js"

const VIEW = "gateway_providers.view" as const
const MANAGE = "gateway_providers.manage" as const

const inferenceProvidersListResponseSchema = z.object({
  inferenceProviders: z.array(z.object({}).passthrough()),
}).meta({ ref: "InferenceProvidersListResponse" })

function publicBase(request: Request) {
  return (env.apiPublicUrl ?? publicRequestUrl(request).origin).replace(/\/+$/, "")
}

function respondGatewayError(c: Context, error: unknown) {
  if (error instanceof GatewayWriteError) {
    return c.json({ error: error.code, message: error.message }, error.status)
  }
  throw error
}

export function registerOrgInferenceProviderRoutes<T extends { Variables: OrgRouteVariables }>(app: Hono<T>) {
  app.get(
    "/v1/inference-providers/member-connections",
    describeRoute({
      tags: ["Inference"],
      summary: "List the caller's member sign-in connections",
      description: "Returns member-scoped credential sets and current connection readiness for the signed-in caller in the active organization.",
      responses: {
        200: jsonResponse("Member sign-in connections returned.", gatewayMemberConnectionsResponseSchema),
        401: jsonResponse("Caller must be signed in.", unauthorizedSchema),
        403: jsonResponse("Caller must have an active user session in the organization.", forbiddenSchema),
      },
    }),
    orgMemberRoute(),
    userSessionRoute(),
    async (c) => {
      try {
        const actor = c.get("organizationContext")
        const userId = c.get("user")?.id
        if (!userId) {
          throw new GatewayWriteError(403, "forbidden")
        }
        c.header("Cache-Control", "no-store")
        return c.json(await gatewayMemberConnections({
          organizationId: actor.organization.id,
          memberId: actor.currentMember.id,
          userId,
        }))
      } catch (error) {
        return respondGatewayError(c, error)
      }
    },
  )

  app.get(
    "/v1/inference-providers",
    describeRoute({
      tags: ["Inference"],
      summary: "List organization inference gateway providers",
      description: "Lists active usable providers granted to the caller (scope=usable) or manageable providers (scope=manageable).",
      responses: {
        200: jsonResponse("Inference gateway providers returned.", inferenceProvidersListResponseSchema),
        400: jsonResponse("Invalid query parameters.", invalidRequestSchema),
        401: jsonResponse("Caller must be signed in.", unauthorizedSchema),
        403: jsonResponse("Caller lacks permission for scope=manageable.", forbiddenSchema),
      },
    }),
    orgMemberRoute(),
    queryValidator(z.object({ scope: z.enum(["usable", "manageable"]).default("usable") })),
    async (c) => {
      try {
        const actor = c.get("organizationContext")
        const manage = c.req.valid("query").scope === "manageable"
        if (manage) {
          const permission = await requirePermission(c, VIEW)
          if (!permission.ok) {
            return c.json(permission.response, orgAccessFailureStatus(permission.response), permissionFailureHeaders(permission.response))
          }
          const unavailable = gatewayManagementUnavailable()
          if (unavailable) {
            return c.json(unavailable, 403)
          }
        }

        const managerDetails = manage && await hasPermission(c, MANAGE)
        const providers = (await db
          .select()
          .from(GatewayProviderTable)
          .where(eq(GatewayProviderTable.organization_id, actor.organization.id))
          .orderBy(desc(GatewayProviderTable.updated_at)))
          .filter((provider) => manage || provider.status === "active")

        if (!providers.length) {
          return c.json({ inferenceProviders: [] })
        }

        const reads = await readGatewaySummaries({
          identities: managerDetails,
          manage,
          memberId: actor.currentMember.id,
          organizationId: actor.organization.id,
          providers,
        })

        const summaries: GatewayProviderSummary[] = []
        for (const provider of providers) {
          if (!manage && !effectiveGatewaySummaryGrants(provider, actor.currentMember.id, reads).length) {
            continue
          }
          summaries.push(await gatewaySummary(
            provider,
            actor.currentMember.id,
            publicBase(c.req.raw),
            manage,
            { managerDetails },
            reads,
          ))
        }

        return c.json({ inferenceProviders: summaries })
      } catch (error) {
        return respondGatewayError(c, error)
      }
    },
  )
}
