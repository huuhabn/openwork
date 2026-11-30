import { sql } from "drizzle-orm"
import { index, pgTable, text, timestamp, uniqueIndex, varchar } from "drizzle-orm/pg-core"
import { denTypeIdColumn } from "../../columns"

export const remoteMcpAppStatusValues = ["active", "retired"] as const

/**
 * Mutable installation state for a portable MCP App. The actual app bytes and
 * manifest live in immutable ConfigObjectVersion rows; this table only points
 * at the explicitly selected revision and remembers the import source.
 */
export const RemoteMcpAppTable = pgTable(
  "remote_mcp_app",
  {
    configObjectId: denTypeIdColumn("configObject", "config_object_id").notNull().primaryKey(),
    organizationId: denTypeIdColumn("organization", "organization_id").notNull(),
    pluginId: denTypeIdColumn("plugin", "plugin_id").notNull(),
    activeVersionId: denTypeIdColumn("configObjectVersion", "active_version_id"),
    sourceUrl: varchar("source_url", { length: 2048 }).notNull(),
    resolvedSourceUrl: varchar("resolved_source_url", { length: 2048 }).notNull(),
    status: text("status", { enum: remoteMcpAppStatusValues }).notNull().default("active"),
    createdAt: timestamp("created_at", { precision: 3 }).notNull().defaultNow(),
    updatedAt: timestamp("updated_at", { precision: 3 }).notNull().defaultNow().$onUpdate(() => new Date()),
    retiredAt: timestamp("retired_at", { precision: 3 }),
  },
  (table) => [
    index("remote_mcp_app_organization_id").on(table.organizationId),
    uniqueIndex("remote_mcp_app_plugin_id").on(table.pluginId),
    index("remote_mcp_app_active_version_id").on(table.activeVersionId),
    index("remote_mcp_app_status").on(table.status),
  ],
)
