import { sql } from "drizzle-orm"
import { index, integer, pgTable, timestamp, uniqueIndex, varchar } from "drizzle-orm/pg-core"
import { denTypeIdColumn } from "../../columns"

/**
 * Feature intros (DESIGN.md I1–I10, packages/types/src/den/feature-intros.ts):
 * which intros one member has seen, dismissed or acted on in one organization.
 * Den web owns the intro registry; `intro_version` is the registry version the
 * timestamps belong to, and a newer version resets them.
 */
export const FeatureIntroStateTable = pgTable(
  "feature_intro_state",
  {
    id: denTypeIdColumn("featureIntroState", "id").notNull().primaryKey(),
    organizationId: denTypeIdColumn("organization", "organization_id").notNull(),
    memberId: denTypeIdColumn("member", "member_id").notNull(),
    introKey: varchar("intro_key", { length: 120 }).notNull(),
    introVersion: integer("intro_version").notNull(),
    firstSeenAt: timestamp("first_seen_at", { precision: 3 }),
    lastSeenAt: timestamp("last_seen_at", { precision: 3 }),
    dismissedAt: timestamp("dismissed_at", { precision: 3 }),
    ctaClickedAt: timestamp("cta_clicked_at", { precision: 3 }),
    completedAt: timestamp("completed_at", { precision: 3 }),
    createdAt: timestamp("created_at", { precision: 3 }).notNull().defaultNow(),
    updatedAt: timestamp("updated_at", { precision: 3 })
      .notNull()
      .defaultNow().$onUpdate(() => new Date()),
  },
  (table) => [
    uniqueIndex("feature_intro_state_member_key").on(table.organizationId, table.memberId, table.introKey),
    index("feature_intro_state_member").on(table.organizationId, table.memberId),
  ],
)

export const featureIntroState = FeatureIntroStateTable
