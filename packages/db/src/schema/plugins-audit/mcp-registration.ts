import { MCP_REGISTRATION_OUTCOMES, MCP_REGISTRATION_SOURCES, MCP_REGISTRATION_STATUSES } from "@saas/shared/types/den/mcp-registration"
import { boolean, index, integer, pgTable, text, timestamp, uniqueIndex, varchar } from "drizzle-orm/pg-core"
import { denTypeIdColumn } from "../../columns"

/**
 * Whether each MCP OAuth authorization server lets OpenWork sign people in without an admin-created OAuth app, keyed
 * by issuer. Deployment-wide (not per organization): it describes the provider, learned from members' real sign-ins
 * and from the scheduled preset check. Holds no credentials or client secrets.
 */
export const McpRegistrationStatusTable = pgTable("mcp_registration_status", {
  id: denTypeIdColumn("mcpRegistrationStatus", "id").notNull().primaryKey(),
  issuer: varchar("issuer", { length: 512 }).notNull(),
  presetId: varchar("preset_id", { length: 64 }),
  serverUrl: varchar("server_url", { length: 2048 }),
  status: text("status", { enum: MCP_REGISTRATION_STATUSES }).notNull().default("unknown"),
  clientMetadataSupported: boolean("client_metadata_supported"),
  dynamicRegistrationSupported: boolean("dynamic_registration_supported"),
  registrationEndpoint: varchar("registration_endpoint", { length: 2048 }),
  lastSource: text("last_source", { enum: MCP_REGISTRATION_SOURCES }),
  lastHttpStatus: integer("last_http_status"),
  lastDiagnosticCode: varchar("last_diagnostic_code", { length: 96 }),
  lastReference: varchar("last_reference", { length: 96 }),
  acceptedCount: integer("accepted_count").notNull().default(0),
  refusedCount: integer("refused_count").notNull().default(0),
  lastAcceptedAt: timestamp("last_accepted_at", { precision: 3 }),
  lastRefusedAt: timestamp("last_refused_at", { precision: 3 }),
  lastObservedAt: timestamp("last_observed_at", { precision: 3 }),
  lastProbedAt: timestamp("last_probed_at", { precision: 3 }),
  probeLeaseUntil: timestamp("probe_lease_until", { precision: 3 }),
  createdAt: timestamp("created_at", { precision: 3 }).notNull().defaultNow(),
  updatedAt: timestamp("updated_at", { precision: 3 }).notNull().defaultNow(),
}, table => [
  uniqueIndex("mcp_registration_status_issuer").on(table.issuer),
  index("mcp_registration_status_status").on(table.status),
])

/** Every observation, append-only, for reports (who hit a refusal, when, and how often). */
export const McpRegistrationEventTable = pgTable("mcp_registration_event", {
  id: denTypeIdColumn("mcpRegistrationEvent", "id").notNull().primaryKey(),
  issuer: varchar("issuer", { length: 512 }).notNull(),
  presetId: varchar("preset_id", { length: 64 }),
  source: text("source", { enum: MCP_REGISTRATION_SOURCES }).notNull(),
  outcome: text("outcome", { enum: MCP_REGISTRATION_OUTCOMES }).notNull(),
  organizationId: denTypeIdColumn("organization", "organization_id"),
  connectionId: varchar("connection_id", { length: 64 }),
  httpStatus: integer("http_status"),
  diagnosticCode: varchar("diagnostic_code", { length: 96 }),
  reference: varchar("reference", { length: 96 }),
  createdAt: timestamp("created_at", { precision: 3 }).notNull().defaultNow(),
}, table => [
  index("mcp_registration_event_issuer_created").on(table.issuer, table.createdAt),
  index("mcp_registration_event_created").on(table.createdAt),
])
