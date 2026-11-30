import { sql } from "drizzle-orm"
import { bigint, bigserial, boolean, date, index, integer, pgTable, primaryKey, text, timestamp, varchar } from "drizzle-orm/pg-core"
import { denTypeIdColumn } from "../../columns"

/**
 * Per-organization feature overrides. A row exists only when someone set an
 * override; no row means the registry default (packages/features/src/registry.ts).
 * Better Auth never writes this table, so organization creation cannot turn
 * features on.
 */
export const OrganizationFeatureTable = pgTable("organization_feature", {
  organization_id: denTypeIdColumn("organization", "organization_id").notNull(),
  feature_key: varchar("feature_key", { length: 64 }).notNull(),
  enabled: boolean("enabled").notNull(),
  source: varchar("source", { length: 16 }).notNull(),
  set_by_user_id: denTypeIdColumn("user", "set_by_user_id"),
  created_at: timestamp("created_at", { precision: 3 }).notNull().defaultNow(),
  updated_at: timestamp("updated_at", { precision: 3 }).notNull().defaultNow().$onUpdate(() => new Date()),
}, (table) => [primaryKey({ name: "organization_feature_pk", columns: [table.organization_id, table.feature_key] })])

/**
 * Deployment-wide state per feature, changed in /admin. No row means the
 * registry default and no kill switch.
 */
export const FeatureRolloutTable = pgTable("feature_rollout", {
  feature_key: varchar("feature_key", { length: 64 }).notNull().primaryKey(),
  enabled: boolean("enabled").notNull(),
  killed: boolean("killed").notNull().default(false),
  updated_by_user_id: denTypeIdColumn("user", "updated_by_user_id"),
  created_at: timestamp("created_at", { precision: 3 }).notNull().defaultNow(),
  updated_at: timestamp("updated_at", { precision: 3 }).notNull().defaultNow().$onUpdate(() => new Date()),
})

/**
 * Append-only history of every feature change made in /admin or by the admin
 * MCP tools: who turned what on or off, for everyone, one organization or one
 * member, and when. Override rows are deleted when cleared, so this is the only
 * record of a reset. Never updated or deleted by den-api.
 */
export const FeatureChangeTable = pgTable("feature_change", {
  id: bigserial("id", { mode: "number" }).primaryKey(),
  feature_key: varchar("feature_key", { length: 64 }).notNull(),
  scope: text("scope", { enum: ["everyone", "organization", "member"] }).notNull(),
  organization_id: denTypeIdColumn("organization", "organization_id"),
  member_id: denTypeIdColumn("member", "member_id"),
  action: text("action", { enum: ["on", "off", "reset", "killed", "restored"] }).notNull(),
  changed_by_user_id: denTypeIdColumn("user", "changed_by_user_id"),
  created_at: timestamp("created_at", { precision: 3 }).notNull().defaultNow(),
}, (table) => [
  index("feature_change_org_feature_time").on(table.organization_id, table.feature_key, table.created_at),
  index("feature_change_scope_feature_time").on(table.scope, table.feature_key, table.created_at),
])

/** Overrides belong to an organization membership, never to a user globally. */
export const MemberFeatureTable = pgTable("member_feature", {
  member_id: denTypeIdColumn("member", "member_id").notNull(),
  feature_key: varchar("feature_key", { length: 64 }).notNull(),
  enabled: boolean("enabled").notNull(),
  set_by_user_id: denTypeIdColumn("user", "set_by_user_id"),
  created_at: timestamp("created_at", { precision: 3 }).notNull().defaultNow(),
  updated_at: timestamp("updated_at", { precision: 3 }).notNull().defaultNow().$onUpdate(() => new Date()),
}, (table) => [primaryKey({ name: "member_feature_pk", columns: [table.member_id, table.feature_key] })])

/**
 * Who used which feature, for /admin: one row per member and feature, never
 * per use. A use is a request through a feature-gated route (requireFeature)
 * or a client report from the place the feature is exercised. den-api writes
 * at most once per member, feature and UTC day per replica, so `days_used`
 * counts distinct days. Stores ids and dates only, never content.
 */
export const FeatureUsageTable = pgTable("feature_usage", {
  member_id: denTypeIdColumn("member", "member_id").notNull(),
  feature_key: varchar("feature_key", { length: 64 }).notNull(),
  organization_id: denTypeIdColumn("organization", "organization_id").notNull(),
  first_used_at: timestamp("first_used_at", { precision: 3 }).notNull().defaultNow(),
  days_used: integer("days_used").notNull().default(1),
  last_used_at: timestamp("last_used_at", { precision: 3 }).notNull().defaultNow(),
  last_used_day: date("last_used_day", { mode: "string" }).notNull(),
}, (table) => [
  primaryKey({ name: "feature_usage_pk", columns: [table.member_id, table.feature_key] }),
  index("feature_usage_org_feature").on(table.organization_id, table.feature_key, table.last_used_at),
])
