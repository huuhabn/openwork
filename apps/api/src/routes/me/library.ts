import { and, asc, eq, inArray, isNull } from "@saas/db/drizzle"
import {
  AuthUserTable,
  ConfigObjectTable,
  MarketplaceAccessGrantTable,
  MarketplacePluginTable,
  MarketplaceTable,
  MemberTable,
  PluginAccessGrantTable,
  PluginConfigObjectTable,
  PluginTable,
} from "@saas/db/schema"
import type { Hono } from "hono"
import { describeRoute } from "hono-openapi"
import { z } from "zod"
import { db } from "../../db.js"
import { orgMemberRoute, type OrganizationContextVariables } from "../../middleware/index.js"
import { jsonResponse, unauthorizedSchema } from "../../openapi.js"
import { listTeamsForMember } from "../../orgs.js"
import type { AuthContextVariables } from "../../session.js"
import { canManageAllPluginArchResources, resolvePluginArchGrantRole, type PluginArchActorContext, type PluginArchRole } from "../org/plugin-system/access.js"

type Variables = AuthContextVariables & Partial<OrganizationContextVariables>

type LibraryEdge =
  | { kind: "mine" }
  | { kind: "person"; sharedBy: { orgMembershipId: string; name: string } | null; grantedAt: string }
  | { kind: "team"; team: { id: string; name: string } }
  | { kind: "org_wide" }
  | { kind: "catalog"; marketplace: { id: string; name: string } }

const edgeOrder: Record<LibraryEdge["kind"], number> = {
  mine: 0,
  person: 1,
  team: 2,
  org_wide: 3,
  catalog: 4,
}

const roleRank: Record<PluginArchRole, number> = {
  viewer: 1,
  editor: 2,
  manager: 3,
}

const meLibraryResponseSchema = z.object({
  items: z.array(z.object({}).passthrough()),
}).meta({ ref: "MeLibraryListResponse" })

function maxRole(a: PluginArchRole | null, b: PluginArchRole | null): PluginArchRole | null {
  if (!a) return b
  if (!b) return a
  return roleRank[a] >= roleRank[b] ? a : b
}

export function registerMeLibraryRoutes<T extends { Variables: Variables }>(app: Hono<T>) {
  app.get(
    "/v1/me/library",
    describeRoute({
      tags: ["Plugins"],
      summary: "List my library",
      description: "Lists plugins available to the signed-in organization member.",
      responses: {
        200: jsonResponse("Effective member library returned successfully.", meLibraryResponseSchema),
        401: jsonResponse("The caller must be signed in to view their library.", unauthorizedSchema),
      },
    }),
    orgMemberRoute(),
    async (c) => {
      const organizationContext = c.get("organizationContext")
      const organizationId = organizationContext.organization.id
      const memberId = organizationContext.currentMember.id

      const plugins = await db
        .select()
        .from(PluginTable)
        .where(and(eq(PluginTable.organizationId, organizationId), isNull(PluginTable.deletedAt), eq(PluginTable.status, "active")))
        .orderBy(asc(PluginTable.name), asc(PluginTable.id))

      if (plugins.length === 0) {
        return c.json({ items: [] })
      }

      const memberTeams = await listTeamsForMember({ organizationId, memberId })

      const actorContext: PluginArchActorContext = {
        apiKey: c.get("apiKey") ? true : undefined,
        memberTeams,
        organizationContext,
        session: c.get("session"),
      }
      const manageAll = await canManageAllPluginArchResources(actorContext)
      const pluginIds = plugins.map((plugin) => plugin.id)
      const teamIds = memberTeams.map((team) => team.id)
      const teamsById = new Map(memberTeams.map((team) => [team.id, team]))

      const [pluginGrants, marketplacePlugins, componentRows] = await Promise.all([
        db
          .select()
          .from(PluginAccessGrantTable)
          .where(and(eq(PluginAccessGrantTable.organizationId, organizationId), inArray(PluginAccessGrantTable.pluginId, pluginIds), isNull(PluginAccessGrantTable.removedAt))),
        db
          .select()
          .from(MarketplacePluginTable)
          .where(and(eq(MarketplacePluginTable.organizationId, organizationId), inArray(MarketplacePluginTable.pluginId, pluginIds), isNull(MarketplacePluginTable.removedAt))),
        db
          .select({
            pluginId: PluginConfigObjectTable.pluginId,
            objectType: ConfigObjectTable.objectType,
          })
          .from(PluginConfigObjectTable)
          .innerJoin(ConfigObjectTable, eq(PluginConfigObjectTable.configObjectId, ConfigObjectTable.id))
          .where(and(
            eq(PluginConfigObjectTable.organizationId, organizationId),
            inArray(PluginConfigObjectTable.pluginId, pluginIds),
            isNull(PluginConfigObjectTable.removedAt),
            isNull(ConfigObjectTable.deletedAt),
            eq(ConfigObjectTable.status, "active"),
          )),
      ])

      const marketplaceIds = [...new Set(marketplacePlugins.map((entry) => entry.marketplaceId))]
      const [marketplaces, marketplaceGrants] = marketplaceIds.length === 0
        ? [[], []]
        : await Promise.all([
            db
              .select()
              .from(MarketplaceTable)
              .where(and(eq(MarketplaceTable.organizationId, organizationId), inArray(MarketplaceTable.id, marketplaceIds), isNull(MarketplaceTable.deletedAt), eq(MarketplaceTable.status, "active"))),
            db
              .select()
              .from(MarketplaceAccessGrantTable)
              .where(and(eq(MarketplaceAccessGrantTable.organizationId, organizationId), inArray(MarketplaceAccessGrantTable.marketplaceId, marketplaceIds), isNull(MarketplaceAccessGrantTable.removedAt))),
          ])

      const activeMarketplacesById = new Map(marketplaces.map((m) => [m.id, m]))
      const creatorIds = [...new Set(pluginGrants.filter((g) => g.orgMembershipId === memberId).map((g) => g.createdByOrgMembershipId))]
      const creators = creatorIds.length === 0
        ? []
        : await db
            .select({ orgMembershipId: MemberTable.id, name: AuthUserTable.name })
            .from(MemberTable)
            .leftJoin(AuthUserTable, eq(MemberTable.userId, AuthUserTable.id))
            .where(and(eq(MemberTable.organizationId, organizationId), inArray(MemberTable.id, creatorIds)))
      const creatorNames = new Map(creators.map((creator) => [creator.orgMembershipId, creator.name]))

      const componentsByPlugin = new Map<string, { count: number; kinds: Set<string> }>()
      for (const row of componentRows) {
        const entry = componentsByPlugin.get(row.pluginId) ?? { count: 0, kinds: new Set<string>() }
        entry.count += 1
        entry.kinds.add(row.objectType)
        componentsByPlugin.set(row.pluginId, entry)
      }

      const items = []
      for (const plugin of plugins) {
        const grantsForPlugin = pluginGrants.filter((grant) => grant.pluginId === plugin.id)
        let role: PluginArchRole | null = manageAll || plugin.createdByOrgMembershipId === memberId
          ? "manager"
          : resolvePluginArchGrantRole({ grants: grantsForPlugin, memberId, teamIds })

        const edges = new Map<string, LibraryEdge>()
        if (plugin.createdByOrgMembershipId === memberId) {
          edges.set("mine", { kind: "mine" })
        }
        for (const grant of grantsForPlugin) {
          if (grant.orgWide) {
            edges.set("org_wide", { kind: "org_wide" })
          }
          if (grant.orgMembershipId === memberId) {
            const creatorName = creatorNames.get(grant.createdByOrgMembershipId)?.trim()
            edges.set(`person:${grant.id}`, {
              kind: "person",
              sharedBy: creatorName ? { orgMembershipId: grant.createdByOrgMembershipId, name: creatorName } : null,
              grantedAt: grant.createdAt.toISOString(),
            })
          }
          if (grant.teamId) {
            const team = teamsById.get(grant.teamId)
            if (team) {
              edges.set(`team:${team.id}`, { kind: "team", team: { id: team.id, name: team.name } })
            }
          }
        }

        for (const link of marketplacePlugins) {
          if (link.pluginId !== plugin.id) continue
          const marketplace = activeMarketplacesById.get(link.marketplaceId)
          if (!marketplace) continue
          const grantsForMarketplace = marketplaceGrants.filter((grant) => grant.marketplaceId === marketplace.id)
          const marketplaceRole = resolvePluginArchGrantRole({ grants: grantsForMarketplace, memberId, teamIds })
          if (marketplaceRole || manageAll) {
            role = maxRole(role, manageAll ? "manager" : "viewer")
            edges.set(`catalog:${marketplace.id}`, {
              kind: "catalog",
              marketplace: { id: marketplace.id, name: marketplace.name },
            })
          }
        }

        if (!role) {
          continue
        }
        if (edges.size === 0) {
          edges.set("org_wide", { kind: "org_wide" })
        }

        const sortedEdges = [...edges.values()].sort((left, right) => edgeOrder[left.kind] - edgeOrder[right.kind])
        const components = componentsByPlugin.get(plugin.id)

        items.push({
          type: "plugin" as const,
          id: plugin.id,
          name: plugin.name,
          description: plugin.description,
          componentCount: components?.count ?? 0,
          componentKinds: [...(components?.kinds ?? [])].sort(),
          sourceRepositoryUrl: plugin.sourceRepositoryUrl,
          edges: sortedEdges,
          role,
        })
      }

      items.sort((left, right) => left.name.localeCompare(right.name) || left.id.localeCompare(right.id))
      return c.json({ items })
    },
  )
}
