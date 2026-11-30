import { sql } from "drizzle-orm"
import { pgTable, timestamp } from "drizzle-orm/pg-core"
import { denTypeIdColumn, encryptedTextColumn } from "../columns"

/**
 * One encrypted, organization-owned credential for the fixed egress
 * diagnostic. The bearer value is deliberately kept out of organization
 * metadata so ordinary organization reads can never expose it.
 */
export const OrganizationDiagnosticCredentialTable = pgTable(
  "organization_diagnostic_credential",
  {
    organizationId: denTypeIdColumn("organization", "organization_id").notNull().primaryKey(),
    bearerToken: encryptedTextColumn("bearer_token").notNull(),
    updatedAt: timestamp("updated_at", { precision: 3 })
      .notNull()
      .defaultNow().$onUpdate(() => new Date()),
  },
)
