import { relations, sql } from "drizzle-orm"
import { bigint, boolean, index, integer, json, pgTable, primaryKey, smallint, text, timestamp, uniqueIndex, varchar } from "drizzle-orm/pg-core"
import {
  INFERENCE_RESET_STRATEGIES,
  INFERENCE_WINDOW_TYPES,
} from "@saas/shared/types/den/inference"
import {
  GATEWAY_REQUEST_OUTCOMES,
  GATEWAY_REQUEST_PROTOCOLS,
  GATEWAY_REQUEST_ROUTES,
  GATEWAY_ROLLUP_GRANULARITIES,
  GATEWAY_USAGE_SOURCES,
} from "@saas/shared/types/den/gateway"
import { compatJsonColumn, denTypeIdColumn, encryptedTextColumn, timestamps } from "../columns"
import {
  GatewayCredentialSetTable,
  GatewayKeyTable,
  GatewayModelGroupTable,
  GatewayProviderAccessTable,
  GatewayProviderCredentialTable,
  GatewayProviderTable,
} from "./inference-providers"
import { MemberTable, OrganizationTable } from "./org"

export const InferenceKeyStatus = ["active", "revoked"] as const
export const InferenceOrgUpstreamProviderKeyStatus = ["active", "revoked"] as const

export const InferenceKeyTable = pgTable(
  "inference_keys",
  {
    id: denTypeIdColumn("inferenceKey", "id").notNull().primaryKey(),
    organization_id: denTypeIdColumn("organization", "organization_id").notNull(),
    org_membership_id: denTypeIdColumn("member", "org_membership_id").notNull(),
    name: varchar("name", { length: 255 }),
    key_hash: varchar("key_hash", { length: 255 }).notNull(),
    key_prefix: varchar("key_prefix", { length: 32 }),
    encrypted_key: encryptedTextColumn("encrypted_key"),
    status: text("status", { enum: InferenceKeyStatus }).notNull().default("active"),
    revoked_at: timestamp("revoked_at", { precision: 3 }),
    ...timestamps,
  },
  (table) => [
    uniqueIndex("inference_keys_key_hash").on(table.key_hash),
    index("inference_keys_organization_id").on(table.organization_id),
    index("inference_keys_org_membership_id").on(table.org_membership_id),
    index("inference_keys_status").on(table.status),
  ],
)

export const InferenceOrgLimitPolicyTable = pgTable(
  "inference_org_limit_policies",
  {
    id: denTypeIdColumn("inferenceOrgLimitPolicy", "id").notNull().primaryKey(),
    organization_id: denTypeIdColumn("organization", "organization_id").notNull(),
    window_type: text("window_type", { enum: INFERENCE_WINDOW_TYPES }).notNull(),
    reset_strategy: text("reset_strategy", { enum: INFERENCE_RESET_STRATEGIES }).notNull(),
    anchor_at: timestamp("anchor_at", { precision: 3 }),
    current_bucket_id: denTypeIdColumn("inferenceOrgUsageBucket", "current_bucket_id"),
    ...timestamps,
  },
  (table) => [
    uniqueIndex("inference_org_limit_policies_org_window_type").on(
      table.organization_id,
      table.window_type,
    ),
    index("inference_org_limit_policies_current_bucket_id").on(table.current_bucket_id),
  ],
)

export const InferenceOrgUsageBucketTable = pgTable(
  "inference_org_usage_buckets",
  {
    id: denTypeIdColumn("inferenceOrgUsageBucket", "id").notNull().primaryKey(),
    organization_id: denTypeIdColumn("organization", "organization_id").notNull(),
    policy_id: denTypeIdColumn("inferenceOrgLimitPolicy", "policy_id").notNull(),
    window_start_at: timestamp("window_start_at", { precision: 3 }).notNull(),
    window_end_at: timestamp("window_end_at", { precision: 3 }).notNull(),
    limit_amount: bigint("limit_amount", { mode: "number" }).notNull(),
    used_amount: bigint("used_amount", { mode: "number" }).notNull().default(0),
    ...timestamps,
  },
  (table) => [
    index("inference_org_usage_buckets_org_window").on(
      table.organization_id,
      table.window_start_at,
      table.window_end_at,
    ),
    index("inference_org_usage_buckets_policy_window").on(
      table.policy_id,
      table.window_start_at,
      table.window_end_at,
    ),
  ],
)

export const InferenceOrgUpstreamProviderKeyTable = pgTable(
  "inference_org_upstream_provider_keys",
  {
    id: denTypeIdColumn("inferenceOrgProviderKey", "id").notNull().primaryKey(),
    organization_id: denTypeIdColumn("organization", "organization_id").notNull(),
    provider: varchar("provider", { length: 64 }).notNull().default("openrouter"),
    external_key_hash: varchar("external_key_hash", { length: 255 }),
    external_workspace_id: varchar("external_workspace_id", { length: 255 }),
    encrypted_api_key: encryptedTextColumn("encrypted_api_key").notNull(),
    key_prefix: varchar("key_prefix", { length: 32 }),
    status: text("status", { enum: InferenceOrgUpstreamProviderKeyStatus }).notNull().default("active"),
    revoked_at: timestamp("revoked_at", { precision: 3 }),
    ...timestamps,
  },
  (table) => [
    index("inference_org_upstream_provider_keys_external_key_hash").on(table.external_key_hash),
    uniqueIndex("inference_org_upstream_provider_keys_org_provider").on(
      table.organization_id,
      table.provider,
    ),
    index("inference_org_upstream_provider_keys_status").on(table.status),
  ],
)

export const InferenceUsageLedgerEntryTable = pgTable(
  "inference_usage_ledger_entries",
  {
    id: denTypeIdColumn("inferenceUsageLedgerEntry", "id").notNull().primaryKey(),
    organization_id: denTypeIdColumn("organization", "organization_id").notNull(),
    org_membership_id: denTypeIdColumn("member", "org_membership_id").notNull(),
    inference_key_id: denTypeIdColumn("inferenceKey", "inference_key_id"),
    external_job_id: varchar("external_job_id", { length: 255 }).notNull(),
    external_event_id: varchar("external_event_id", { length: 255 }),
    cost_amount: bigint("cost_amount", { mode: "number" }).notNull(),
    model_id: varchar("model_id", { length: 255 }),
    provider_id: varchar("provider_id", { length: 255 }),
    input_tokens: integer("input_tokens"),
    output_tokens: integer("output_tokens"),
    total_tokens: integer("total_tokens"),
    event_type: varchar("event_type", { length: 64 }).notNull(),
    provider_usage: json("provider_usage").$type<{
      source: "openrouter_otlp"
      status: "priced" | "unpriced"
      requestModel: string | null
      responseModel: string | null
      inputCost: number | null
      outputCost: number | null
      currency: string | null
    }>(),
    occurred_at: timestamp("occurred_at", { precision: 3 }).notNull(),
    created_at: timestamps.created_at,
  },
  (table) => [
    index("inference_usage_ledger_entries_organization_id").on(table.organization_id),
    index("inference_usage_ledger_entries_org_membership_id").on(table.org_membership_id),
    index("inference_usage_ledger_entries_inference_key_id").on(table.inference_key_id),
    uniqueIndex("inference_usage_ledger_entries_external_event_id").on(table.external_event_id),
    uniqueIndex("inference_usage_ledger_entries_job_event_type").on(
      table.external_job_id,
      table.event_type,
    ),
  ],
)

export const InferenceUsageLedgerBucketChargeTable = pgTable(
  "inference_usage_ledger_bucket_charges",
  {
    id: denTypeIdColumn("inferenceUsageLedgerBucketCharge", "id").notNull().primaryKey(),
    ledger_entry_id: denTypeIdColumn("inferenceUsageLedgerEntry", "ledger_entry_id").notNull(),
    bucket_id: denTypeIdColumn("inferenceOrgUsageBucket", "bucket_id").notNull(),
    amount: bigint("amount", { mode: "number" }).notNull(),
    created_at: timestamps.created_at,
  },
  (table) => [
    index("inference_usage_ledger_bucket_charges_bucket_id").on(table.bucket_id),
    uniqueIndex("inference_usage_ledger_bucket_charges_entry_bucket").on(
      table.ledger_entry_id,
      table.bucket_id,
    ),
  ],
)

export const GatewayRequestLogTable = pgTable(
  "gateway_request_logs",
  {
    id: denTypeIdColumn("inferenceRequestLog", "id").notNull().primaryKey(),
    organization_id: denTypeIdColumn("organization", "organization_id").notNull(),
    org_membership_id: denTypeIdColumn("member", "org_membership_id").notNull(),
    inference_key_id: denTypeIdColumn("inferenceKey", "inference_key_id"),
    gateway_key_id: denTypeIdColumn("gatewayKey", "gateway_key_id"),
    gateway_api_key_id: denTypeIdColumn("gatewayApiKey", "gateway_api_key_id"),
    gateway_provider_id: denTypeIdColumn("inferenceProvider", "gateway_provider_id"),
    gateway_provider_credential_id: denTypeIdColumn(
      "inferenceProviderCredential",
      "gateway_provider_credential_id",
    ),
    model_group_id: denTypeIdColumn("gatewayModelGroup", "model_group_id"),
    credential_set_id: denTypeIdColumn("gatewayCredentialSet", "credential_set_id"),
    access_grant_id: denTypeIdColumn("inferenceProviderAccess", "access_grant_id"),
    route: text("route", { enum: GATEWAY_REQUEST_ROUTES }).notNull(),
    protocol: text("protocol", { enum: GATEWAY_REQUEST_PROTOCOLS }).notNull(),
    upstream_provider_id: varchar("upstream_provider_id", { length: 64 }).notNull(),
    upstream_host: varchar("upstream_host", { length: 255 }).notNull(),
    upstream_path: varchar("upstream_path", { length: 512 }).notNull(),
    method: varchar("method", { length: 8 }).notNull(),
    requested_model: varchar("requested_model", { length: 255 }),
    upstream_model: varchar("upstream_model", { length: 255 }),
    stream: boolean("stream").notNull(),
    status: smallint("status"),
    outcome: text("outcome", { enum: GATEWAY_REQUEST_OUTCOMES }).notNull(),
    error_code: varchar("error_code", { length: 64 }),
    input_tokens: integer("input_tokens"),
    output_tokens: integer("output_tokens"),
    total_tokens: integer("total_tokens"),
    cache_read_tokens: integer("cache_read_tokens"),
    cache_write_tokens: integer("cache_write_tokens"),
    reasoning_tokens: integer("reasoning_tokens"),
    usage_source: text("usage_source", { enum: GATEWAY_USAGE_SOURCES }).notNull(),
    cost_micro_usd: bigint("cost_micro_usd", { mode: "number" }),
    upstream_request_id: varchar("upstream_request_id", { length: 255 }),
    openwork_request_id: varchar("openwork_request_id", { length: 32 }).notNull(),
    started_at: timestamp("started_at", { precision: 3 }).notNull(),
    first_byte_at: timestamp("first_byte_at", { precision: 3 }),
    completed_at: timestamp("completed_at", { precision: 3 }),
    request_bytes: bigint("request_bytes", { mode: "number" }),
    response_bytes: bigint("response_bytes", { mode: "number" }),
    metadata: compatJsonColumn<Record<string, unknown>>("metadata"),
    created_at: timestamps.created_at,
  },
  (table) => [
    uniqueIndex("gateway_request_logs_openwork_request_id").on(table.openwork_request_id),
    index("gateway_request_logs_org_route_started").on(table.organization_id, table.route, table.started_at),
    index("gateway_request_logs_member_started").on(table.org_membership_id, table.started_at),
    index("gateway_request_logs_provider_started").on(
      table.gateway_provider_id,
      table.started_at,
    ),
    index("gateway_request_logs_started_at").on(table.started_at),
  ],
)

export const GatewayRollupLockTable = pgTable("gateway_rollup_lock", {
  id: integer("id").notNull().primaryKey(),
})

export const GatewayUsageRollupTable = pgTable(
  "gateway_usage_rollups",
  {
    id: denTypeIdColumn("inferenceUsageRollup", "id").notNull().primaryKey(),
    granularity: text("granularity", { enum: GATEWAY_ROLLUP_GRANULARITIES }).notNull(),
    bucket_start: timestamp("bucket_start", { precision: 3 }).notNull(),
    dimension_key: varchar("dimension_key", { length: 64 }).notNull(),
    organization_id: denTypeIdColumn("organization", "organization_id").notNull(),
    org_membership_id: denTypeIdColumn("member", "org_membership_id").notNull(),
    gateway_provider_id: denTypeIdColumn("inferenceProvider", "gateway_provider_id"),
    model_group_id: denTypeIdColumn("gatewayModelGroup", "model_group_id"),
    credential_set_id: denTypeIdColumn("gatewayCredentialSet", "credential_set_id"),
    access_grant_id: denTypeIdColumn("inferenceProviderAccess", "access_grant_id"),
    route: text("route", { enum: GATEWAY_REQUEST_ROUTES }).notNull(),
    protocol: text("protocol", { enum: GATEWAY_REQUEST_PROTOCOLS }).notNull(),
    upstream_provider_id: varchar("upstream_provider_id", { length: 64 }).notNull(),
    upstream_model: varchar("upstream_model", { length: 255 }),
    request_count: integer("request_count").notNull().default(0),
    ok_count: integer("ok_count").notNull().default(0),
    error_count: integer("error_count").notNull().default(0),
    aborted_count: integer("aborted_count").notNull().default(0),
    stream_count: integer("stream_count").notNull().default(0),
    usage_missing_count: integer("usage_missing_count").notNull().default(0),
    input_tokens: bigint("input_tokens", { mode: "number" }).notNull().default(0),
    output_tokens: bigint("output_tokens", { mode: "number" }).notNull().default(0),
    total_tokens: bigint("total_tokens", { mode: "number" }).notNull().default(0),
    cache_read_tokens: bigint("cache_read_tokens", { mode: "number" }).notNull().default(0),
    cache_write_tokens: bigint("cache_write_tokens", { mode: "number" }).notNull().default(0),
    reasoning_tokens: bigint("reasoning_tokens", { mode: "number" }).notNull().default(0),
    cost_micro_usd: bigint("cost_micro_usd", { mode: "number" }).notNull().default(0),
    latency_ms_sum: bigint("latency_ms_sum", { mode: "number" }).notNull().default(0),
    ttfb_ms_sum: bigint("ttfb_ms_sum", { mode: "number" }).notNull().default(0),
    request_bytes: bigint("request_bytes", { mode: "number" }).notNull().default(0),
    response_bytes: bigint("response_bytes", { mode: "number" }).notNull().default(0),
    source_row_count: integer("source_row_count").notNull().default(0),
    input_tokens_count: bigint("input_tokens_count", { mode: "number" }),
    output_tokens_count: bigint("output_tokens_count", { mode: "number" }),
    total_tokens_count: bigint("total_tokens_count", { mode: "number" }),
    uncountable_ok_count: bigint("uncountable_ok_count", { mode: "number" }),
    uncountable_upstream_error_count: bigint("uncountable_upstream_error_count", { mode: "number" }),
    uncountable_upstream_unreachable_count: bigint("uncountable_upstream_unreachable_count", { mode: "number" }),
    uncountable_client_aborted_count: bigint("uncountable_client_aborted_count", { mode: "number" }),
    uncountable_rejected_count: bigint("uncountable_rejected_count", { mode: "number" }),
    cache_read_tokens_count: bigint("cache_read_tokens_count", { mode: "number" }),
    cache_write_tokens_count: bigint("cache_write_tokens_count", { mode: "number" }),
    reasoning_tokens_count: bigint("reasoning_tokens_count", { mode: "number" }),
    cost_count: bigint("cost_count", { mode: "number" }),
    latency_count: bigint("latency_count", { mode: "number" }),
    ttfb_count: bigint("ttfb_count", { mode: "number" }),
    request_bytes_count: bigint("request_bytes_count", { mode: "number" }),
    response_bytes_count: bigint("response_bytes_count", { mode: "number" }),
    ...timestamps,
  },
  (table) => [
    uniqueIndex("gateway_usage_rollups_bucket_dimension").on(
      table.granularity,
      table.bucket_start,
      table.dimension_key,
    ),
    index("gateway_usage_rollups_org_route_granularity_bucket").on(
      table.organization_id,
      table.route,
      table.granularity,
      table.bucket_start,
    ),
  ],
)

export const inferenceKeyRelations = relations(InferenceKeyTable, ({ many, one }) => ({
  organization: one(OrganizationTable, {
    fields: [InferenceKeyTable.organization_id],
    references: [OrganizationTable.id],
  }),
  orgMembership: one(MemberTable, {
    fields: [InferenceKeyTable.org_membership_id],
    references: [MemberTable.id],
  }),
  ledgerEntries: many(InferenceUsageLedgerEntryTable),
}))

export const inferenceOrgLimitPolicyRelations = relations(
  InferenceOrgLimitPolicyTable,
  ({ many, one }) => ({
    organization: one(OrganizationTable, {
      fields: [InferenceOrgLimitPolicyTable.organization_id],
      references: [OrganizationTable.id],
    }),
    buckets: many(InferenceOrgUsageBucketTable),
  }),
)

export const inferenceOrgUsageBucketRelations = relations(
  InferenceOrgUsageBucketTable,
  ({ many, one }) => ({
    organization: one(OrganizationTable, {
      fields: [InferenceOrgUsageBucketTable.organization_id],
      references: [OrganizationTable.id],
    }),
    policy: one(InferenceOrgLimitPolicyTable, {
      fields: [InferenceOrgUsageBucketTable.policy_id],
      references: [InferenceOrgLimitPolicyTable.id],
    }),
    charges: many(InferenceUsageLedgerBucketChargeTable),
  }),
)

export const inferenceOrgUpstreamProviderKeyRelations = relations(
  InferenceOrgUpstreamProviderKeyTable,
  ({ one }) => ({
    organization: one(OrganizationTable, {
      fields: [InferenceOrgUpstreamProviderKeyTable.organization_id],
      references: [OrganizationTable.id],
    }),
  }),
)

export const inferenceUsageLedgerEntryRelations = relations(
  InferenceUsageLedgerEntryTable,
  ({ many, one }) => ({
    organization: one(OrganizationTable, {
      fields: [InferenceUsageLedgerEntryTable.organization_id],
      references: [OrganizationTable.id],
    }),
    orgMembership: one(MemberTable, {
      fields: [InferenceUsageLedgerEntryTable.org_membership_id],
      references: [MemberTable.id],
    }),
    inferenceKey: one(InferenceKeyTable, {
      fields: [InferenceUsageLedgerEntryTable.inference_key_id],
      references: [InferenceKeyTable.id],
    }),
    bucketCharges: many(InferenceUsageLedgerBucketChargeTable),
  }),
)

export const inferenceUsageLedgerBucketChargeRelations = relations(
  InferenceUsageLedgerBucketChargeTable,
  ({ one }) => ({
    ledgerEntry: one(InferenceUsageLedgerEntryTable, {
      fields: [InferenceUsageLedgerBucketChargeTable.ledger_entry_id],
      references: [InferenceUsageLedgerEntryTable.id],
    }),
    bucket: one(InferenceOrgUsageBucketTable, {
      fields: [InferenceUsageLedgerBucketChargeTable.bucket_id],
      references: [InferenceOrgUsageBucketTable.id],
    }),
  }),
)

export const gatewayRequestLogRelations = relations(GatewayRequestLogTable, ({ one }) => ({
  organization: one(OrganizationTable, {
    fields: [GatewayRequestLogTable.organization_id],
    references: [OrganizationTable.id],
  }),
  orgMembership: one(MemberTable, {
    fields: [GatewayRequestLogTable.org_membership_id],
    references: [MemberTable.id],
  }),
  inferenceKey: one(InferenceKeyTable, {
    fields: [GatewayRequestLogTable.inference_key_id],
    references: [InferenceKeyTable.id],
  }),
  gatewayKey: one(GatewayKeyTable, {
    fields: [GatewayRequestLogTable.gateway_key_id],
    references: [GatewayKeyTable.id],
  }),
  gatewayProvider: one(GatewayProviderTable, {
    fields: [GatewayRequestLogTable.gateway_provider_id],
    references: [GatewayProviderTable.id],
  }),
  gatewayProviderCredential: one(GatewayProviderCredentialTable, {
    fields: [GatewayRequestLogTable.gateway_provider_credential_id],
    references: [GatewayProviderCredentialTable.id],
  }),
  modelGroup: one(GatewayModelGroupTable, {
    fields: [GatewayRequestLogTable.model_group_id],
    references: [GatewayModelGroupTable.id],
  }),
  credentialSet: one(GatewayCredentialSetTable, {
    fields: [GatewayRequestLogTable.credential_set_id],
    references: [GatewayCredentialSetTable.id],
  }),
  accessGrant: one(GatewayProviderAccessTable, {
    fields: [GatewayRequestLogTable.access_grant_id],
    references: [GatewayProviderAccessTable.id],
  }),
}))

export const gatewayUsageRollupRelations = relations(GatewayUsageRollupTable, ({ one }) => ({
  organization: one(OrganizationTable, {
    fields: [GatewayUsageRollupTable.organization_id],
    references: [OrganizationTable.id],
  }),
  orgMembership: one(MemberTable, {
    fields: [GatewayUsageRollupTable.org_membership_id],
    references: [MemberTable.id],
  }),
  gatewayProvider: one(GatewayProviderTable, {
    fields: [GatewayUsageRollupTable.gateway_provider_id],
    references: [GatewayProviderTable.id],
  }),
  modelGroup: one(GatewayModelGroupTable, {
    fields: [GatewayUsageRollupTable.model_group_id],
    references: [GatewayModelGroupTable.id],
  }),
  credentialSet: one(GatewayCredentialSetTable, {
    fields: [GatewayUsageRollupTable.credential_set_id],
    references: [GatewayCredentialSetTable.id],
  }),
  accessGrant: one(GatewayProviderAccessTable, {
    fields: [GatewayUsageRollupTable.access_grant_id],
    references: [GatewayProviderAccessTable.id],
  }),
}))

const freeAccountingWindows = ["weekly", "daily", "monthly"] as const

export const AnonymousInferenceUsageBucketTable = pgTable("anonymous_inference_usage_buckets", {
  id: varchar("id", { length: 64 }).notNull().primaryKey(),
  scope: text("scope", { enum: ["installation", "global"] }).notNull(),
  identity_hash: varchar("identity_hash", { length: 64 }).notNull(),
  window_type: text("window_type", { enum: freeAccountingWindows }).notNull(),
  window_start_at: timestamp("window_start_at", { precision: 3 }).notNull(),
  window_end_at: timestamp("window_end_at", { precision: 3 }).notNull(),
  limit_amount: bigint("limit_amount", { mode: "number" }).notNull(),
  used_amount: bigint("used_amount", { mode: "number" }).notNull().default(0),
}, (table) => [uniqueIndex("anonymous_inference_usage_identity_window").on(table.scope, table.identity_hash, table.window_type, table.window_start_at)])

/** One row per charged request, like the paid usage ledger. The completion id makes the charge happen once. */
export const AnonymousInferenceUsageTable = pgTable("anonymous_inference_usage", {
  request_id: varchar("request_id", { length: 64 }).notNull().primaryKey(),
  completion_id: varchar("completion_id", { length: 255 }),
  principal_hash: varchar("principal_hash", { length: 64 }).notNull(),
  model_id: varchar("model_id", { length: 255 }).notNull(),
  amount: bigint("amount", { mode: "number" }).notNull(),
  input_tokens: integer("input_tokens"),
  cached_input_tokens: integer("cached_input_tokens"),
  output_tokens: integer("output_tokens"),
  estimated: boolean("estimated").notNull().default(false),
  created_at: timestamps.created_at,
}, (table) => [uniqueIndex("anonymous_inference_usage_completion").on(table.completion_id),
  index("anonymous_inference_usage_principal_created").on(table.principal_hash, table.created_at)])

/** Daily count of new machines per IP. */
export const AnonymousInferenceRateBucketTable = pgTable("anonymous_inference_rate_buckets", {
  id: varchar("id", { length: 64 }).notNull().primaryKey(),
  used_amount: integer("used_amount").notNull().default(0),
  expires_at: timestamp("expires_at", { precision: 3 }).notNull(),
}, (table) => [index("anonymous_inference_rate_expiry").on(table.expires_at)])

/** Each guest machine's time with the app open, credited from signed heartbeats; the guest allowance grows with it. */
export const AnonymousInferenceIdentityTable = pgTable("anonymous_inference_identities", {
  id: varchar("id", { length: 64 }).notNull().primaryKey(),
  first_seen_at: timestamp("first_seen_at", { precision: 3 }).notNull(),
  last_seen_at: timestamp("last_seen_at", { precision: 3 }).notNull(),
  active_ms: bigint("active_ms", { mode: "number" }).notNull().default(0),
})

/** Desktop proof signatures already seen, so a signed proof cannot be replayed. */
export const DesktopFreeProofNonceTable = pgTable("desktop_free_proof_nonces", {
  id: varchar("id", { length: 64 }).notNull().primaryKey(),
  expires_at: timestamp("expires_at", { precision: 3 }).notNull(),
}, (table) => [index("desktop_free_proof_nonce_expiry").on(table.expires_at)])

export const FundedModelSuspensionTable = pgTable("funded_model_suspension", {
  reference_hash: varchar("reference_hash", { length: 64 }).notNull().primaryKey(),
  provider_reference: varchar("provider_reference", { length: 128 }).notNull(),
  user_id: denTypeIdColumn("user", "user_id").notNull(),
  suspended_by: denTypeIdColumn("user", "suspended_by").notNull(),
  suspended_at: timestamp("suspended_at", { precision: 3 }).notNull().defaultNow(),
  released_at: timestamp("released_at", { precision: 3 }),
  released_by: denTypeIdColumn("user", "released_by"),
  release_reference: varchar("release_reference", { length: 128 }),
}, t => [index("funded_model_suspension_user").on(t.user_id, t.released_at)])

export const FreeAutoSafetyCaseTable = pgTable("free_auto_safety_case", {
  case_key: varchar("case_key", { length: 64 }).notNull().primaryKey(),
  case_id: varchar("case_id", { length: 128 }).notNull(),
  identifier: varchar("identifier", { length: 64 }),
  notice: text("notice", { enum: ["warning", "deactivation", "local_review"] }).notNull(),
  reason: varchar("reason", { length: 100 }),
  state: text("state", { enum: ["review", "blocked", "closed"] }).notNull(),
  issued_at: timestamp("issued_at", { precision: 3 }).notNull(),
  reviewer_id: denTypeIdColumn("user", "reviewer_id"),
  decision: varchar("decision", { length: 40 }),
  review_history: json("review_history").$type<{ decision: string; reviewerId: string; at: string }[]>(),
  ...timestamps,
}, t => [index("free_auto_safety_case_enforce").on(t.identifier, t.state), index("free_auto_safety_case_queue").on(t.state, t.issued_at)])

export const FreeAutoSafetyMemberTable = pgTable("free_auto_safety_member", {
  identifier: varchar("identifier", { length: 64 }).notNull().primaryKey(),
  user_id: denTypeIdColumn("user", "user_id").notNull(),
})

export const FreeAutoSafetyPauseTable = pgTable("free_auto_safety_pause", {
  identifier: varchar("identifier", { length: 64 }).notNull().primaryKey(),
  expires_at: timestamp("expires_at", { precision: 3 }).notNull(),
  actor_id: denTypeIdColumn("user", "actor_id").notNull(),
  reason: varchar("reason", { length: 32 }).notNull(),
  updated_at: timestamps.updated_at,
})

export const InferenceFreeUsageBucketTable = pgTable("inference_free_usage_buckets", {
  id: varchar("id", { length: 64 }).notNull().primaryKey(),
  identity_hash: varchar("identity_hash", { length: 64 }).notNull(),
  window_start_at: timestamp("window_start_at", { precision: 3 }).notNull(),
  window_end_at: timestamp("window_end_at", { precision: 3 }).notNull(),
  limit_amount: bigint("limit_amount", { mode: "number" }).notNull(),
  used_amount: bigint("used_amount", { mode: "number" }).notNull().default(0),
}, (table) => [uniqueIndex("inference_free_usage_identity_window").on(table.identity_hash, table.window_start_at)])

export const FreeAutoOrgFounderTable = pgTable("free_auto_org_founder", {
  organization_id: denTypeIdColumn("organization", "organization_id").notNull().primaryKey(),
  founder_user_id: denTypeIdColumn("user", "founder_user_id").notNull(),
}, (table) => [index("free_auto_org_founder_user").on(table.founder_user_id)])

export const WorkspaceCreateLimitRuleTable = pgTable("workspace_create_limit_rule", {
  scope: text("scope", { enum: ["email", "domain"] }).notNull(),
  value: varchar("value", { length: 320 }).notNull(),
  workspace_limit: integer("workspace_limit"),
  set_by_user_id: denTypeIdColumn("user", "set_by_user_id").notNull(),
  updated_at: timestamp("updated_at", { precision: 3 }).notNull().defaultNow().$onUpdate(() => new Date()),
}, (table) => [primaryKey({ columns: [table.scope, table.value] })])

export const WorkspaceCreateIdentityTable = pgTable("workspace_create_identity", {
  identity: varchar("identity", { length: 320 }).notNull().primaryKey(),
})

export const InferenceFreeUsageTable = pgTable("inference_free_usage", {
  desktop_hash: varchar("desktop_hash", { length: 64 }),
  request_id: varchar("request_id", { length: 64 }).notNull().primaryKey(),
  completion_id: varchar("completion_id", { length: 255 }),
  principal_hash: varchar("principal_hash", { length: 64 }).notNull(),
  organization_id: denTypeIdColumn("organization", "organization_id").notNull(),
  org_membership_id: denTypeIdColumn("member", "org_membership_id").notNull(),
  inference_key_id: denTypeIdColumn("inferenceKey", "inference_key_id").notNull(),
  model_id: varchar("model_id", { length: 255 }).notNull(),
  amount: bigint("amount", { mode: "number" }).notNull(),
  input_tokens: integer("input_tokens"),
  cached_input_tokens: integer("cached_input_tokens"),
  output_tokens: integer("output_tokens"),
  estimated: boolean("estimated").notNull().default(false),
  created_at: timestamps.created_at,
}, (table) => [uniqueIndex("inference_free_usage_completion").on(table.completion_id),
  index("inference_free_usage_principal_created").on(table.principal_hash, table.created_at),
  index("inference_free_usage_created_amount").on(table.created_at, table.amount),
  index("inference_free_usage_desktop_created").on(table.desktop_hash, table.created_at),
  index("inference_free_usage_org_created").on(table.organization_id, table.created_at)])

export const inferenceKey = InferenceKeyTable
export const inferenceOrgLimitPolicy = InferenceOrgLimitPolicyTable
export const inferenceOrgUsageBucket = InferenceOrgUsageBucketTable
export const inferenceOrgUpstreamProviderKey = InferenceOrgUpstreamProviderKeyTable
export const inferenceUsageLedgerEntry = InferenceUsageLedgerEntryTable
export const inferenceUsageLedgerBucketCharge = InferenceUsageLedgerBucketChargeTable
export const gatewayRequestLog = GatewayRequestLogTable
export const gatewayUsageRollup = GatewayUsageRollupTable
export const gatewayRollupLock = GatewayRollupLockTable

export {
  GatewayRequestLogTable as InferenceRequestLogTable,
  GatewayUsageRollupTable as InferenceUsageRollupTable,
  GatewayRollupLockTable as InferenceRollupLockTable,
  gatewayRequestLog as inferenceRequestLog,
  gatewayUsageRollup as inferenceUsageRollup,
}
