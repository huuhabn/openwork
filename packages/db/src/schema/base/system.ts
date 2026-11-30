import { bigint, integer, pgTable, timestamp, uniqueIndex, varchar } from "drizzle-orm/pg-core"
import { denTypeIdColumn, timestamps } from "../../columns"

export const RateLimitTable = pgTable(
  "rate_limit",
  {
    id: denTypeIdColumn("rateLimit", "id").notNull().primaryKey(),
    key: varchar("key", { length: 512 }).notNull(),
    count: integer("count").notNull().default(0),
    lastRequest: bigint("last_request", { mode: "number" }).notNull(),
  },
  (table) => [uniqueIndex("rate_limit_key").on(table.key)],
)

export const AdminAllowlistTable = pgTable(
  "admin_allowlist",
  {
    id: denTypeIdColumn("adminAllowlist", "id").notNull().primaryKey(),
    email: varchar("email", { length: 255 }).notNull(),
    note: varchar("note", { length: 255 }),
    ...timestamps,
  },
  (table) => [uniqueIndex("admin_allowlist_email").on(table.email)],
)

/**
 * This Den installation's stable identity (one row, `singleton = "den"`),
 * created on first use. Config blob exports carry it as `source.instanceId`
 * so imports can tell "same instance" from "another instance".
 */
export const DenInstanceTable = pgTable("den_instance", {
  singleton: varchar("singleton", { length: 16 }).notNull().primaryKey(),
  instanceId: denTypeIdColumn("denInstance", "instance_id").notNull(),
  createdAt: timestamp("created_at", { precision: 3 }).notNull().defaultNow(),
})

export const rateLimit = RateLimitTable
