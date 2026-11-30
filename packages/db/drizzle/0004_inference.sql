CREATE TABLE "gateway_api_key" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"organization_id" varchar(64) NOT NULL,
	"org_membership_id" varchar(64) NOT NULL,
	"name" varchar(64) NOT NULL,
	"key_hash" varchar(64) NOT NULL,
	"key_prefix" varchar(32) NOT NULL,
	"status" text DEFAULT 'active' NOT NULL,
	"last_used_at" timestamp (3),
	"expires_at" timestamp (3),
	"revoked_at" timestamp (3),
	"revoked_by_org_membership_id" varchar(64),
	"created_at" timestamp (3) DEFAULT now() NOT NULL,
	"updated_at" timestamp (3) DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "gateway_credential_set" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"gateway_provider_id" varchar(64) NOT NULL,
	"created_by_org_membership_id" varchar(64),
	"name" varchar(255) NOT NULL,
	"credential_mode" text NOT NULL,
	"oauth_client_id" varchar(255),
	"oauth_client_secret" text,
	"oauth_tenant_id" varchar(64),
	"aws_sso" json,
	"status" text DEFAULT 'active' NOT NULL,
	"created_at" timestamp (3) DEFAULT now() NOT NULL,
	"updated_at" timestamp (3) DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "gateway_key" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"organization_id" varchar(64) NOT NULL,
	"org_membership_id" varchar(64) NOT NULL,
	"encrypted_key" text NOT NULL,
	"key_hash" varchar(64) NOT NULL,
	"key_prefix" varchar(32) NOT NULL,
	"status" text DEFAULT 'active' NOT NULL,
	"revoked_at" timestamp (3),
	"created_at" timestamp (3) DEFAULT now() NOT NULL,
	"updated_at" timestamp (3) DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "gateway_litellm_issued_key" (
	"gateway_provider_id" varchar(64) NOT NULL,
	"org_membership_id" varchar(64) NOT NULL,
	"slot" varchar(191) NOT NULL,
	"status" varchar(32) NOT NULL,
	"message" text,
	"litellm_user_id" varchar(255),
	"litellm_team_id" varchar(255),
	"litellm_token_id" varchar(128),
	"mirrored_from_token_id" varchar(128),
	"source_fingerprint" varchar(64),
	"credential_set_id" varchar(64),
	"credential_id" varchar(64),
	"model_group_id" varchar(64),
	"access_grant_id" varchar(64),
	"checked_at" timestamp (3) NOT NULL,
	"created_at" timestamp (3) DEFAULT now() NOT NULL,
	"updated_at" timestamp (3) DEFAULT now() NOT NULL,
	CONSTRAINT "gateway_litellm_issued_keys_pk" PRIMARY KEY("gateway_provider_id","org_membership_id","slot")
);
--> statement-breakpoint
CREATE TABLE "gateway_model_group_model" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"model_group_id" varchar(64) NOT NULL,
	"gateway_provider_model_id" varchar(64) NOT NULL,
	"created_at" timestamp (3) DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "gateway_model_group" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"gateway_provider_id" varchar(64) NOT NULL,
	"name" varchar(255) NOT NULL,
	"description" text,
	"status" text DEFAULT 'active' NOT NULL,
	"created_at" timestamp (3) DEFAULT now() NOT NULL,
	"updated_at" timestamp (3) DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "gateway_provider_access" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"gateway_provider_id" varchar(64) NOT NULL,
	"model_group_id" varchar(64) NOT NULL,
	"credential_set_id" varchar(64) NOT NULL,
	"audience_key" varchar(80) NOT NULL,
	"org_membership_id" varchar(64),
	"team_id" varchar(64),
	"created_at" timestamp (3) DEFAULT now() NOT NULL,
	CONSTRAINT "gateway_provider_access_audience" CHECK (
      ("gateway_provider_access"."org_membership_id" IS NULL OR "gateway_provider_access"."team_id" IS NULL)
      AND "gateway_provider_access"."audience_key" = CASE
        WHEN "gateway_provider_access"."org_membership_id" IS NOT NULL THEN CONCAT('member:', "gateway_provider_access"."org_membership_id")
        WHEN "gateway_provider_access"."team_id" IS NOT NULL THEN CONCAT('team:', "gateway_provider_access"."team_id")
        ELSE 'organization' END
    )
);
--> statement-breakpoint
CREATE TABLE "gateway_provider_credential" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"gateway_provider_id" varchar(64) NOT NULL,
	"credential_set_id" varchar(64) NOT NULL,
	"organization_id" varchar(64) NOT NULL,
	"subject" varchar(64) NOT NULL,
	"org_membership_id" varchar(64),
	"kind" text NOT NULL,
	"secret" text NOT NULL,
	"expires_at" timestamp (3),
	"refreshing_until" timestamp (3),
	"last_refreshed_at" timestamp (3),
	"scopes" varchar(1024),
	"last_error" text,
	"status" text DEFAULT 'active' NOT NULL,
	"created_at" timestamp (3) DEFAULT now() NOT NULL,
	"updated_at" timestamp (3) DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "gateway_provider_model" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"gateway_provider_id" varchar(64) NOT NULL,
	"model_id" varchar(255) NOT NULL,
	"name" varchar(255) NOT NULL,
	"model_config" json NOT NULL,
	"created_at" timestamp (3) DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "gateway_provider_oauth_state" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"gateway_provider_id" varchar(64) NOT NULL,
	"credential_set_id" varchar(64) NOT NULL,
	"org_membership_id" varchar(64) NOT NULL,
	"state" varchar(255) NOT NULL,
	"code_verifier" text NOT NULL,
	"redirect_to" varchar(2048),
	"expires_at" timestamp (3) NOT NULL,
	"used_at" timestamp (3),
	"created_at" timestamp (3) DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "gateway_provider" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"organization_id" varchar(64) NOT NULL,
	"created_by_org_membership_id" varchar(64) NOT NULL,
	"provider_id" varchar(255) NOT NULL,
	"name" varchar(255) NOT NULL,
	"model_ids" json DEFAULT (JSON_ARRAY()) NOT NULL,
	"pinned_model_ids" json DEFAULT (JSON_ARRAY()) NOT NULL,
	"provider_config" json NOT NULL,
	"settings" json NOT NULL,
	"credential_mode" text DEFAULT 'org' NOT NULL,
	"oauth_client_id" varchar(255),
	"oauth_client_secret" text,
	"status" text DEFAULT 'active' NOT NULL,
	"created_at" timestamp (3) DEFAULT now() NOT NULL,
	"updated_at" timestamp (3) DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "gateway_truefoundry_user" (
	"gateway_provider_id" varchar(64) NOT NULL,
	"org_membership_id" varchar(64) NOT NULL,
	"status" varchar(32) NOT NULL,
	"message" text,
	"truefoundry_user_id" varchar(255),
	"truefoundry_user_created" timestamp (3),
	"token_id" varchar(128),
	"token_name" varchar(64),
	"credential_id" varchar(64),
	"model_group_id" varchar(64),
	"access_grant_id" varchar(64),
	"checked_at" timestamp (3) NOT NULL,
	"created_at" timestamp (3) DEFAULT now() NOT NULL,
	"updated_at" timestamp (3) DEFAULT now() NOT NULL,
	CONSTRAINT "gateway_truefoundry_users_pk" PRIMARY KEY("gateway_provider_id","org_membership_id")
);
--> statement-breakpoint
CREATE TABLE "anonymous_inference_identity" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"first_seen_at" timestamp (3) NOT NULL,
	"last_seen_at" timestamp (3) NOT NULL,
	"active_ms" bigint DEFAULT 0 NOT NULL
);
--> statement-breakpoint
CREATE TABLE "anonymous_inference_rate_bucket" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"used_amount" integer DEFAULT 0 NOT NULL,
	"expires_at" timestamp (3) NOT NULL
);
--> statement-breakpoint
CREATE TABLE "anonymous_inference_usage_bucket" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"scope" text NOT NULL,
	"identity_hash" varchar(64) NOT NULL,
	"window_type" text NOT NULL,
	"window_start_at" timestamp (3) NOT NULL,
	"window_end_at" timestamp (3) NOT NULL,
	"limit_amount" bigint NOT NULL,
	"used_amount" bigint DEFAULT 0 NOT NULL
);
--> statement-breakpoint
CREATE TABLE "anonymous_inference_usage" (
	"request_id" varchar(64) PRIMARY KEY NOT NULL,
	"completion_id" varchar(255),
	"principal_hash" varchar(64) NOT NULL,
	"model_id" varchar(255) NOT NULL,
	"amount" bigint NOT NULL,
	"input_tokens" integer,
	"cached_input_tokens" integer,
	"output_tokens" integer,
	"estimated" boolean DEFAULT false NOT NULL,
	"created_at" timestamp (3) DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "desktop_free_proof_nonce" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"expires_at" timestamp (3) NOT NULL
);
--> statement-breakpoint
CREATE TABLE "free_auto_org_founder" (
	"organization_id" varchar(64) PRIMARY KEY NOT NULL,
	"founder_user_id" varchar(64) NOT NULL
);
--> statement-breakpoint
CREATE TABLE "free_auto_safety_case" (
	"case_key" varchar(64) PRIMARY KEY NOT NULL,
	"case_id" varchar(128) NOT NULL,
	"identifier" varchar(64),
	"notice" text NOT NULL,
	"reason" varchar(100),
	"state" text NOT NULL,
	"issued_at" timestamp (3) NOT NULL,
	"reviewer_id" varchar(64),
	"decision" varchar(40),
	"review_history" json,
	"created_at" timestamp (3) DEFAULT now() NOT NULL,
	"updated_at" timestamp (3) DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "free_auto_safety_member" (
	"identifier" varchar(64) PRIMARY KEY NOT NULL,
	"user_id" varchar(64) NOT NULL
);
--> statement-breakpoint
CREATE TABLE "free_auto_safety_pause" (
	"identifier" varchar(64) PRIMARY KEY NOT NULL,
	"expires_at" timestamp (3) NOT NULL,
	"actor_id" varchar(64) NOT NULL,
	"reason" varchar(32) NOT NULL,
	"updated_at" timestamp (3) DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "funded_model_suspension" (
	"reference_hash" varchar(64) PRIMARY KEY NOT NULL,
	"provider_reference" varchar(128) NOT NULL,
	"user_id" varchar(64) NOT NULL,
	"suspended_by" varchar(64) NOT NULL,
	"suspended_at" timestamp (3) DEFAULT now() NOT NULL,
	"released_at" timestamp (3),
	"released_by" varchar(64),
	"release_reference" varchar(128)
);
--> statement-breakpoint
CREATE TABLE "gateway_request_log" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"organization_id" varchar(64) NOT NULL,
	"org_membership_id" varchar(64) NOT NULL,
	"inference_key_id" varchar(64),
	"gateway_key_id" varchar(64),
	"gateway_api_key_id" varchar(64),
	"gateway_provider_id" varchar(64),
	"gateway_provider_credential_id" varchar(64),
	"model_group_id" varchar(64),
	"credential_set_id" varchar(64),
	"access_grant_id" varchar(64),
	"route" text NOT NULL,
	"protocol" text NOT NULL,
	"upstream_provider_id" varchar(64) NOT NULL,
	"upstream_host" varchar(255) NOT NULL,
	"upstream_path" varchar(512) NOT NULL,
	"method" varchar(8) NOT NULL,
	"requested_model" varchar(255),
	"upstream_model" varchar(255),
	"stream" boolean NOT NULL,
	"status" smallint,
	"outcome" text NOT NULL,
	"error_code" varchar(64),
	"input_tokens" integer,
	"output_tokens" integer,
	"total_tokens" integer,
	"cache_read_tokens" integer,
	"cache_write_tokens" integer,
	"reasoning_tokens" integer,
	"usage_source" text NOT NULL,
	"cost_micro_usd" bigint,
	"upstream_request_id" varchar(255),
	"openwork_request_id" varchar(32) NOT NULL,
	"started_at" timestamp (3) NOT NULL,
	"first_byte_at" timestamp (3),
	"completed_at" timestamp (3),
	"request_bytes" bigint,
	"response_bytes" bigint,
	"metadata" json,
	"created_at" timestamp (3) DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "gateway_rollup_lock" (
	"id" integer PRIMARY KEY NOT NULL
);
--> statement-breakpoint
CREATE TABLE "gateway_usage_rollup" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"granularity" text NOT NULL,
	"bucket_start" timestamp (3) NOT NULL,
	"dimension_key" varchar(64) NOT NULL,
	"organization_id" varchar(64) NOT NULL,
	"org_membership_id" varchar(64) NOT NULL,
	"gateway_provider_id" varchar(64),
	"model_group_id" varchar(64),
	"credential_set_id" varchar(64),
	"access_grant_id" varchar(64),
	"route" text NOT NULL,
	"protocol" text NOT NULL,
	"upstream_provider_id" varchar(64) NOT NULL,
	"upstream_model" varchar(255),
	"request_count" integer DEFAULT 0 NOT NULL,
	"ok_count" integer DEFAULT 0 NOT NULL,
	"error_count" integer DEFAULT 0 NOT NULL,
	"aborted_count" integer DEFAULT 0 NOT NULL,
	"stream_count" integer DEFAULT 0 NOT NULL,
	"usage_missing_count" integer DEFAULT 0 NOT NULL,
	"input_tokens" bigint DEFAULT 0 NOT NULL,
	"output_tokens" bigint DEFAULT 0 NOT NULL,
	"total_tokens" bigint DEFAULT 0 NOT NULL,
	"cache_read_tokens" bigint DEFAULT 0 NOT NULL,
	"cache_write_tokens" bigint DEFAULT 0 NOT NULL,
	"reasoning_tokens" bigint DEFAULT 0 NOT NULL,
	"cost_micro_usd" bigint DEFAULT 0 NOT NULL,
	"latency_ms_sum" bigint DEFAULT 0 NOT NULL,
	"ttfb_ms_sum" bigint DEFAULT 0 NOT NULL,
	"request_bytes" bigint DEFAULT 0 NOT NULL,
	"response_bytes" bigint DEFAULT 0 NOT NULL,
	"source_row_count" integer DEFAULT 0 NOT NULL,
	"input_tokens_count" bigint,
	"output_tokens_count" bigint,
	"total_tokens_count" bigint,
	"uncountable_ok_count" bigint,
	"uncountable_upstream_error_count" bigint,
	"uncountable_upstream_unreachable_count" bigint,
	"uncountable_client_aborted_count" bigint,
	"uncountable_rejected_count" bigint,
	"cache_read_tokens_count" bigint,
	"cache_write_tokens_count" bigint,
	"reasoning_tokens_count" bigint,
	"cost_count" bigint,
	"latency_count" bigint,
	"ttfb_count" bigint,
	"request_bytes_count" bigint,
	"response_bytes_count" bigint,
	"created_at" timestamp (3) DEFAULT now() NOT NULL,
	"updated_at" timestamp (3) DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "inference_free_usage_bucket" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"identity_hash" varchar(64) NOT NULL,
	"window_start_at" timestamp (3) NOT NULL,
	"window_end_at" timestamp (3) NOT NULL,
	"limit_amount" bigint NOT NULL,
	"used_amount" bigint DEFAULT 0 NOT NULL
);
--> statement-breakpoint
CREATE TABLE "inference_free_usage" (
	"desktop_hash" varchar(64),
	"request_id" varchar(64) PRIMARY KEY NOT NULL,
	"completion_id" varchar(255),
	"principal_hash" varchar(64) NOT NULL,
	"organization_id" varchar(64) NOT NULL,
	"org_membership_id" varchar(64) NOT NULL,
	"inference_key_id" varchar(64) NOT NULL,
	"model_id" varchar(255) NOT NULL,
	"amount" bigint NOT NULL,
	"input_tokens" integer,
	"cached_input_tokens" integer,
	"output_tokens" integer,
	"estimated" boolean DEFAULT false NOT NULL,
	"created_at" timestamp (3) DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "inference_key" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"organization_id" varchar(64) NOT NULL,
	"org_membership_id" varchar(64) NOT NULL,
	"name" varchar(255),
	"key_hash" varchar(255) NOT NULL,
	"key_prefix" varchar(32),
	"encrypted_key" text,
	"status" text DEFAULT 'active' NOT NULL,
	"revoked_at" timestamp (3),
	"created_at" timestamp (3) DEFAULT now() NOT NULL,
	"updated_at" timestamp (3) DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "inference_org_limit_policy" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"organization_id" varchar(64) NOT NULL,
	"window_type" text NOT NULL,
	"reset_strategy" text NOT NULL,
	"anchor_at" timestamp (3),
	"current_bucket_id" varchar(64),
	"created_at" timestamp (3) DEFAULT now() NOT NULL,
	"updated_at" timestamp (3) DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "inference_org_upstream_provider_key" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"organization_id" varchar(64) NOT NULL,
	"provider" varchar(64) DEFAULT 'openrouter' NOT NULL,
	"external_key_hash" varchar(255),
	"external_workspace_id" varchar(255),
	"encrypted_api_key" text NOT NULL,
	"key_prefix" varchar(32),
	"status" text DEFAULT 'active' NOT NULL,
	"revoked_at" timestamp (3),
	"created_at" timestamp (3) DEFAULT now() NOT NULL,
	"updated_at" timestamp (3) DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "inference_org_usage_bucket" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"organization_id" varchar(64) NOT NULL,
	"policy_id" varchar(64) NOT NULL,
	"window_start_at" timestamp (3) NOT NULL,
	"window_end_at" timestamp (3) NOT NULL,
	"limit_amount" bigint NOT NULL,
	"used_amount" bigint DEFAULT 0 NOT NULL,
	"created_at" timestamp (3) DEFAULT now() NOT NULL,
	"updated_at" timestamp (3) DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "inference_usage_ledger_bucket_charge" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"ledger_entry_id" varchar(64) NOT NULL,
	"bucket_id" varchar(64) NOT NULL,
	"amount" bigint NOT NULL,
	"created_at" timestamp (3) DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "inference_usage_ledger_entry" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"organization_id" varchar(64) NOT NULL,
	"org_membership_id" varchar(64) NOT NULL,
	"inference_key_id" varchar(64),
	"external_job_id" varchar(255) NOT NULL,
	"external_event_id" varchar(255),
	"cost_amount" bigint NOT NULL,
	"model_id" varchar(255),
	"provider_id" varchar(255),
	"input_tokens" integer,
	"output_tokens" integer,
	"total_tokens" integer,
	"event_type" varchar(64) NOT NULL,
	"provider_usage" json,
	"occurred_at" timestamp (3) NOT NULL,
	"created_at" timestamp (3) DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "workspace_create_identity" (
	"identity" varchar(320) PRIMARY KEY NOT NULL
);
--> statement-breakpoint
CREATE TABLE "workspace_create_limit_rule" (
	"scope" text NOT NULL,
	"value" varchar(320) NOT NULL,
	"workspace_limit" integer,
	"set_by_user_id" varchar(64) NOT NULL,
	"updated_at" timestamp (3) DEFAULT now() NOT NULL,
	CONSTRAINT "workspace_create_limit_rule_scope_value_pk" PRIMARY KEY("scope","value")
);
--> statement-breakpoint
CREATE TABLE "gateway_usage_limit_assignment" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"policy_id" varchar(64) NOT NULL,
	"organization_id" varchar(64) NOT NULL,
	"member_id" varchar(64),
	"team_id" varchar(64),
	"organization" boolean,
	"created_at" timestamp (3) NOT NULL,
	CONSTRAINT "gateway_usage_assignment_target" CHECK (("gateway_usage_limit_assignment"."organization" is null and (("gateway_usage_limit_assignment"."member_id" is null) <> ("gateway_usage_limit_assignment"."team_id" is null))) or ("gateway_usage_limit_assignment"."organization" is not null and "gateway_usage_limit_assignment"."organization" = true and "gateway_usage_limit_assignment"."member_id" is null and "gateway_usage_limit_assignment"."team_id" is null))
);
--> statement-breakpoint
CREATE TABLE "gateway_usage_audit" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"organization_id" varchar(64) NOT NULL,
	"actor_id" varchar(64),
	"subject_id" varchar(64) NOT NULL,
	"action" varchar(64) NOT NULL,
	"details" json NOT NULL,
	"created_at" timestamp (3) NOT NULL
);
--> statement-breakpoint
CREATE TABLE "gateway_usage_bucket" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"organization_id" varchar(64) NOT NULL,
	"member_id" varchar(64) NOT NULL,
	"provider_scope" varchar(64) DEFAULT '' NOT NULL,
	"timeframe" text NOT NULL,
	"start_at" timestamp (3) NOT NULL,
	"reset_at" timestamp (3) NOT NULL,
	"policy_id" varchar(64) NOT NULL,
	"policy_name" varchar(120) NOT NULL,
	"policy_revision" integer NOT NULL,
	"base_allowance_micro_usd" bigint DEFAULT 0 NOT NULL,
	"extension_micro_usd" bigint DEFAULT 0 NOT NULL,
	"used_micro_usd" bigint DEFAULT 0 NOT NULL,
	"unpriced_requests" bigint DEFAULT 0 NOT NULL,
	"incomplete_requests" bigint DEFAULT 0 NOT NULL,
	"history_unknown" boolean DEFAULT true NOT NULL,
	"extension_used" boolean DEFAULT false NOT NULL,
	"hard_limit" boolean NOT NULL,
	"allow_request_reset" boolean NOT NULL,
	CONSTRAINT "gateway_usage_bucket_money_safe" CHECK ("gateway_usage_bucket"."used_micro_usd" between 0 and 9007199254740991 and "gateway_usage_bucket"."base_allowance_micro_usd" + "gateway_usage_bucket"."extension_micro_usd" between 0 and 9007199254740991)
);
--> statement-breakpoint
CREATE TABLE "gateway_usage_bucket_charge" (
	"event_id" varchar(64) NOT NULL,
	"bucket_id" varchar(64) NOT NULL,
	"amount" bigint DEFAULT 0 NOT NULL,
	"unpriced_requests" bigint DEFAULT 0 NOT NULL,
	"incomplete_requests" bigint DEFAULT 0 NOT NULL,
	"policy_id" varchar(64) NOT NULL,
	"policy_revision" integer NOT NULL,
	CONSTRAINT "gateway_usage_bucket_charge_event_id_bucket_id_pk" PRIMARY KEY("event_id","bucket_id")
);
--> statement-breakpoint
CREATE TABLE "gateway_usage_consumption_event" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"organization_id" varchar(64) NOT NULL,
	"member_id" varchar(64) NOT NULL,
	"admitted_at" timestamp (3) NOT NULL,
	"request_started_at" timestamp (3),
	"admission_snapshot" json,
	"pending_counted" boolean DEFAULT false NOT NULL,
	"tracking_version" integer,
	"cost_micro_usd" bigint,
	"unpriced_requests" integer DEFAULT 1 NOT NULL,
	"complete" boolean DEFAULT false NOT NULL,
	"finalized" boolean DEFAULT false NOT NULL,
	"source" varchar(32) NOT NULL,
	"settled_at" timestamp (3),
	CONSTRAINT "gateway_usage_event_money_safe" CHECK ("gateway_usage_consumption_event"."cost_micro_usd" is null or "gateway_usage_consumption_event"."cost_micro_usd" between 0 and 9007199254740991)
);
--> statement-breakpoint
CREATE TABLE "gateway_usage_limit_entry" (
	"policy_id" varchar(64) NOT NULL,
	"timeframe" text NOT NULL,
	"cost_limit_micro_usd" bigint DEFAULT 0 NOT NULL,
	CONSTRAINT "gateway_usage_limit_entry_policy_id_timeframe_pk" PRIMARY KEY("policy_id","timeframe"),
	CONSTRAINT "gateway_usage_allowance_safe" CHECK ("gateway_usage_limit_entry"."cost_limit_micro_usd" >= 0 and "gateway_usage_limit_entry"."cost_limit_micro_usd" <= 7205759403792792)
);
--> statement-breakpoint
CREATE TABLE "gateway_usage_limit_policy" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"organization_id" varchar(64) NOT NULL,
	"name" varchar(120) NOT NULL,
	"hard_limit" boolean DEFAULT true NOT NULL,
	"allow_request_reset" boolean DEFAULT true NOT NULL,
	"revision" integer DEFAULT 1 NOT NULL,
	"inference_provider_id" varchar(64),
	"archived_at" timestamp (3),
	"created_at" timestamp (3) NOT NULL,
	"updated_at" timestamp (3) NOT NULL,
	"member_id" varchar(64) NOT NULL
);
--> statement-breakpoint
CREATE TABLE "gateway_usage_quarantine" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"organization_id" varchar(64) NOT NULL,
	"member_id" varchar(64) NOT NULL,
	"admitted_at" timestamp (3) NOT NULL,
	"received_at" timestamp (3) NOT NULL,
	"cost_micro_usd" bigint,
	"reason" varchar(64) NOT NULL
);
--> statement-breakpoint
CREATE TABLE "gateway_usage_reset_request" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"organization_id" varchar(64) NOT NULL,
	"member_id" varchar(64) NOT NULL,
	"bucket_id" varchar(64) NOT NULL,
	"policy_id" varchar(64) NOT NULL,
	"policy_revision" integer NOT NULL,
	"provider_scope" varchar(64) DEFAULT '' NOT NULL,
	"timeframe" text NOT NULL,
	"policy_name" varchar(120) NOT NULL,
	"reason" text NOT NULL,
	"status" text NOT NULL,
	"pending_bucket_id" varchar(64),
	"base_allowance_micro_usd" bigint DEFAULT 0 NOT NULL,
	"allowance_micro_usd" bigint DEFAULT 0 NOT NULL,
	"used_micro_usd" bigint DEFAULT 0 NOT NULL,
	"reset_at" timestamp (3) NOT NULL,
	"created_at" timestamp (3) NOT NULL,
	"reviewed_at" timestamp (3),
	"reviewed_by" varchar(64),
	"denial_note" text
);
--> statement-breakpoint
CREATE TABLE "gateway_usage_subject" (
	"member_id" varchar(64) PRIMARY KEY NOT NULL,
	"organization_id" varchar(64) NOT NULL,
	"tracking_since" timestamp (3) NOT NULL,
	"initialized_at" timestamp (3) NOT NULL
);
--> statement-breakpoint
CREATE TABLE "gateway_usage_tracking" (
	"member_id" varchar(64) PRIMARY KEY NOT NULL,
	"organization_id" varchar(64) NOT NULL,
	"tracking_started_at" timestamp (3) NOT NULL,
	"epoch_version" integer DEFAULT 1 NOT NULL,
	"capture_enabled" boolean DEFAULT false NOT NULL,
	"pending_requests" bigint DEFAULT 0 NOT NULL,
	"last_settlement_at" timestamp (3),
	"last_settlement_request_id" varchar(64),
	CONSTRAINT "gateway_usage_tracking_pending_safe" CHECK ("gateway_usage_tracking"."pending_requests" between 0 and 9007199254740991)
);
--> statement-breakpoint
CREATE TABLE "free_auto_limit_event" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"audience" text NOT NULL,
	"subject_hash" varchar(64) NOT NULL,
	"user_id" varchar(64),
	"organization_id" varchar(64),
	"window_start_at" timestamp (3) NOT NULL,
	"exhausted_at" timestamp (3) NOT NULL,
	"authenticated_at" timestamp (3)
);
--> statement-breakpoint
CREATE TABLE "free_auto_purchase" (
	"subscription_id" varchar(255) PRIMARY KEY NOT NULL,
	"user_id" varchar(64) NOT NULL,
	"organization_id" varchar(64) NOT NULL,
	"type" text NOT NULL,
	"started_at" timestamp (3) NOT NULL,
	"paid_at" timestamp (3) NOT NULL
);
--> statement-breakpoint
CREATE TABLE "capability_usage_event" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"organization_id" varchar(64) NOT NULL,
	"org_membership_id" varchar(64) NOT NULL,
	"kind" varchar(32) NOT NULL,
	"plugin_id" varchar(64),
	"config_object_id" varchar(64),
	"connection_id" varchar(64),
	"source" varchar(32) DEFAULT 'agent' NOT NULL,
	"outcome" varchar(32),
	"created_at" timestamp (3) DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "capability_usage_rollup_lock" (
	"id" integer PRIMARY KEY NOT NULL
);
--> statement-breakpoint
CREATE TABLE "capability_usage_rollup" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"bucket_start" timestamp (3) NOT NULL,
	"dimension_key" varchar(64) NOT NULL,
	"organization_id" varchar(64) NOT NULL,
	"org_membership_id" varchar(64) NOT NULL,
	"kind" varchar(32) NOT NULL,
	"plugin_id" varchar(64),
	"config_object_id" varchar(64),
	"connection_id" varchar(64),
	"use_count" integer DEFAULT 0 NOT NULL,
	"ok_count" integer DEFAULT 0 NOT NULL,
	"error_count" integer DEFAULT 0 NOT NULL,
	"source_row_count" integer DEFAULT 0 NOT NULL,
	"source_counts" json NOT NULL,
	"last_used_at" timestamp (3) NOT NULL,
	"created_at" timestamp (3) DEFAULT now() NOT NULL,
	"updated_at" timestamp (3) DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "org_default_model" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"organization_id" varchar(64) NOT NULL,
	"team_id" varchar(64),
	"scope_key" varchar(64) NOT NULL,
	"provider_id" varchar(128) NOT NULL,
	"model_id" varchar(255) NOT NULL,
	"updated_by_org_member_id" varchar(64),
	"created_at" timestamp (3) DEFAULT now() NOT NULL,
	"updated_at" timestamp (3) DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "auto_router_access" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"organization_id" varchar(64) NOT NULL,
	"auto_router_id" varchar(64) NOT NULL,
	"org_wide" boolean DEFAULT false NOT NULL,
	"org_membership_id" varchar(64),
	"team_id" varchar(64),
	"created_at" timestamp (3) DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "auto_router_model" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"auto_router_id" varchar(64) NOT NULL,
	"organization_id" varchar(64) NOT NULL,
	"gateway_provider_id" varchar(64) NOT NULL,
	"model_id" varchar(255) NOT NULL,
	"position" integer NOT NULL,
	"created_at" timestamp (3) DEFAULT now() NOT NULL,
	"updated_at" timestamp (3) DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "auto_router_model_task" (
	"auto_router_model_id" varchar(64) NOT NULL,
	"task_id" varchar(64) NOT NULL,
	"organization_id" varchar(64) NOT NULL,
	"position" integer NOT NULL,
	CONSTRAINT "auto_router_model_task_pk" PRIMARY KEY("auto_router_model_id","task_id")
);
--> statement-breakpoint
CREATE TABLE "auto_router_reasoning" (
	"organization_id" varchar(64) NOT NULL,
	"tool_call_id" varchar(191) NOT NULL,
	"payload" text NOT NULL,
	"expires_at" timestamp (3) NOT NULL,
	"created_at" timestamp (3) DEFAULT now() NOT NULL,
	CONSTRAINT "auto_router_reasoning_call" PRIMARY KEY("organization_id","tool_call_id")
);
--> statement-breakpoint
CREATE TABLE "auto_router" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"organization_id" varchar(64) NOT NULL,
	"name" varchar(255) NOT NULL,
	"created_by_org_member_id" varchar(64),
	"updated_by_org_member_id" varchar(64),
	"created_at" timestamp (3) DEFAULT now() NOT NULL,
	"updated_at" timestamp (3) DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "auto_router_task" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"organization_id" varchar(64) NOT NULL,
	"name" varchar(255) NOT NULL,
	"name_key" varchar(255) NOT NULL,
	"created_at" timestamp (3) DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "org_prompt_access" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"organization_id" varchar(64) NOT NULL,
	"prompt_id" varchar(64) NOT NULL,
	"org_wide" boolean DEFAULT false NOT NULL,
	"org_membership_id" varchar(64),
	"team_id" varchar(64),
	"created_at" timestamp (3) DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "org_prompt" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"organization_id" varchar(64) NOT NULL,
	"name" varchar(255) NOT NULL,
	"content" text NOT NULL,
	"created_by_org_member_id" varchar(64),
	"updated_by_org_member_id" varchar(64),
	"created_at" timestamp (3) DEFAULT now() NOT NULL,
	"updated_at" timestamp (3) DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "models_analytics_event" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"event_id" varchar(128) NOT NULL,
	"org_id" varchar(64) NOT NULL,
	"member_id" varchar(64) NOT NULL,
	"source" varchar(16) NOT NULL,
	"type" varchar(32) NOT NULL,
	"timestamp" timestamp (3) NOT NULL,
	"session_id" varchar(128) NOT NULL,
	"task_id" varchar(128) NOT NULL,
	"model" varchar(255),
	"provider" varchar(255),
	"input_tokens" double precision,
	"output_tokens" double precision,
	"cache_read_tokens" double precision,
	"cost_usd" double precision,
	"usage_complete" boolean,
	"payload" json NOT NULL,
	"exported_at" timestamp (3),
	"created_at" timestamp (3) DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "models_analytics_setting" (
	"org_id" varchar(64) PRIMARY KEY NOT NULL,
	"enabled" boolean DEFAULT false NOT NULL,
	"consented_at" timestamp (3),
	"consented_by" varchar(64),
	"consent_version" integer,
	"export_enabled" boolean DEFAULT false NOT NULL,
	"export_enabled_at" timestamp (3),
	"langfuse_host" varchar(512),
	"langfuse_public_key" text,
	"langfuse_secret_key" text
);
--> statement-breakpoint
CREATE UNIQUE INDEX "gateway_api_keys_key_hash" ON "gateway_api_key" USING btree ("key_hash");--> statement-breakpoint
CREATE INDEX "gateway_api_keys_org_status" ON "gateway_api_key" USING btree ("organization_id","status");--> statement-breakpoint
CREATE INDEX "gateway_api_keys_member_status" ON "gateway_api_key" USING btree ("org_membership_id","status");--> statement-breakpoint
CREATE INDEX "gateway_credential_sets_provider_id" ON "gateway_credential_set" USING btree ("gateway_provider_id");--> statement-breakpoint
CREATE UNIQUE INDEX "gateway_keys_org_member" ON "gateway_key" USING btree ("organization_id","org_membership_id");--> statement-breakpoint
CREATE UNIQUE INDEX "gateway_keys_key_hash" ON "gateway_key" USING btree ("key_hash");--> statement-breakpoint
CREATE INDEX "gateway_keys_org_membership_id" ON "gateway_key" USING btree ("org_membership_id");--> statement-breakpoint
CREATE INDEX "gateway_keys_status" ON "gateway_key" USING btree ("status");--> statement-breakpoint
CREATE INDEX "gateway_litellm_issued_keys_member" ON "gateway_litellm_issued_key" USING btree ("org_membership_id");--> statement-breakpoint
CREATE UNIQUE INDEX "gateway_model_group_models_group_model" ON "gateway_model_group_model" USING btree ("model_group_id","gateway_provider_model_id");--> statement-breakpoint
CREATE INDEX "gateway_model_group_models_model_id" ON "gateway_model_group_model" USING btree ("gateway_provider_model_id");--> statement-breakpoint
CREATE INDEX "gateway_model_groups_provider_id" ON "gateway_model_group" USING btree ("gateway_provider_id");--> statement-breakpoint
CREATE INDEX "gateway_provider_access_org_membership_id" ON "gateway_provider_access" USING btree ("org_membership_id");--> statement-breakpoint
CREATE INDEX "gateway_provider_access_team_id" ON "gateway_provider_access" USING btree ("team_id");--> statement-breakpoint
CREATE INDEX "gateway_provider_access_credential_set_id" ON "gateway_provider_access" USING btree ("credential_set_id");--> statement-breakpoint
CREATE INDEX "gateway_provider_access_model_group_id" ON "gateway_provider_access" USING btree ("model_group_id");--> statement-breakpoint
CREATE UNIQUE INDEX "gateway_provider_access_audience_group_set" ON "gateway_provider_access" USING btree ("gateway_provider_id","audience_key","model_group_id","credential_set_id");--> statement-breakpoint
CREATE UNIQUE INDEX "gateway_provider_credentials_set_subject" ON "gateway_provider_credential" USING btree ("credential_set_id","subject");--> statement-breakpoint
CREATE INDEX "gateway_provider_credentials_provider_id" ON "gateway_provider_credential" USING btree ("gateway_provider_id");--> statement-breakpoint
CREATE INDEX "gateway_provider_credentials_org_membership_id" ON "gateway_provider_credential" USING btree ("org_membership_id");--> statement-breakpoint
CREATE INDEX "gateway_provider_credentials_organization_id" ON "gateway_provider_credential" USING btree ("organization_id");--> statement-breakpoint
CREATE INDEX "gateway_provider_models_model_id" ON "gateway_provider_model" USING btree ("model_id");--> statement-breakpoint
CREATE UNIQUE INDEX "gateway_provider_models_provider_model" ON "gateway_provider_model" USING btree ("gateway_provider_id","model_id");--> statement-breakpoint
CREATE UNIQUE INDEX "gateway_provider_oauth_states_state" ON "gateway_provider_oauth_state" USING btree ("state");--> statement-breakpoint
CREATE INDEX "gateway_provider_oauth_states_expires_at" ON "gateway_provider_oauth_state" USING btree ("expires_at");--> statement-breakpoint
CREATE INDEX "gateway_provider_oauth_states_set_member" ON "gateway_provider_oauth_state" USING btree ("credential_set_id","org_membership_id");--> statement-breakpoint
CREATE INDEX "gateway_providers_organization_id" ON "gateway_provider" USING btree ("organization_id");--> statement-breakpoint
CREATE INDEX "gateway_providers_org_provider_id" ON "gateway_provider" USING btree ("organization_id","provider_id");--> statement-breakpoint
CREATE INDEX "gateway_truefoundry_users_member" ON "gateway_truefoundry_user" USING btree ("org_membership_id");--> statement-breakpoint
CREATE INDEX "anonymous_inference_rate_expiry" ON "anonymous_inference_rate_bucket" USING btree ("expires_at");--> statement-breakpoint
CREATE UNIQUE INDEX "anonymous_inference_usage_identity_window" ON "anonymous_inference_usage_bucket" USING btree ("scope","identity_hash","window_type","window_start_at");--> statement-breakpoint
CREATE UNIQUE INDEX "anonymous_inference_usage_completion" ON "anonymous_inference_usage" USING btree ("completion_id");--> statement-breakpoint
CREATE INDEX "anonymous_inference_usage_principal_created" ON "anonymous_inference_usage" USING btree ("principal_hash","created_at");--> statement-breakpoint
CREATE INDEX "desktop_free_proof_nonce_expiry" ON "desktop_free_proof_nonce" USING btree ("expires_at");--> statement-breakpoint
CREATE INDEX "free_auto_org_founder_user" ON "free_auto_org_founder" USING btree ("founder_user_id");--> statement-breakpoint
CREATE INDEX "free_auto_safety_case_enforce" ON "free_auto_safety_case" USING btree ("identifier","state");--> statement-breakpoint
CREATE INDEX "free_auto_safety_case_queue" ON "free_auto_safety_case" USING btree ("state","issued_at");--> statement-breakpoint
CREATE INDEX "funded_model_suspension_user" ON "funded_model_suspension" USING btree ("user_id","released_at");--> statement-breakpoint
CREATE UNIQUE INDEX "gateway_request_logs_openwork_request_id" ON "gateway_request_log" USING btree ("openwork_request_id");--> statement-breakpoint
CREATE INDEX "gateway_request_logs_org_route_started" ON "gateway_request_log" USING btree ("organization_id","route","started_at");--> statement-breakpoint
CREATE INDEX "gateway_request_logs_member_started" ON "gateway_request_log" USING btree ("org_membership_id","started_at");--> statement-breakpoint
CREATE INDEX "gateway_request_logs_provider_started" ON "gateway_request_log" USING btree ("gateway_provider_id","started_at");--> statement-breakpoint
CREATE INDEX "gateway_request_logs_started_at" ON "gateway_request_log" USING btree ("started_at");--> statement-breakpoint
CREATE UNIQUE INDEX "gateway_usage_rollups_bucket_dimension" ON "gateway_usage_rollup" USING btree ("granularity","bucket_start","dimension_key");--> statement-breakpoint
CREATE INDEX "gateway_usage_rollups_org_route_granularity_bucket" ON "gateway_usage_rollup" USING btree ("organization_id","route","granularity","bucket_start");--> statement-breakpoint
CREATE UNIQUE INDEX "inference_free_usage_identity_window" ON "inference_free_usage_bucket" USING btree ("identity_hash","window_start_at");--> statement-breakpoint
CREATE UNIQUE INDEX "inference_free_usage_completion" ON "inference_free_usage" USING btree ("completion_id");--> statement-breakpoint
CREATE INDEX "inference_free_usage_principal_created" ON "inference_free_usage" USING btree ("principal_hash","created_at");--> statement-breakpoint
CREATE INDEX "inference_free_usage_created_amount" ON "inference_free_usage" USING btree ("created_at","amount");--> statement-breakpoint
CREATE INDEX "inference_free_usage_desktop_created" ON "inference_free_usage" USING btree ("desktop_hash","created_at");--> statement-breakpoint
CREATE INDEX "inference_free_usage_org_created" ON "inference_free_usage" USING btree ("organization_id","created_at");--> statement-breakpoint
CREATE UNIQUE INDEX "inference_keys_key_hash" ON "inference_key" USING btree ("key_hash");--> statement-breakpoint
CREATE INDEX "inference_keys_organization_id" ON "inference_key" USING btree ("organization_id");--> statement-breakpoint
CREATE INDEX "inference_keys_org_membership_id" ON "inference_key" USING btree ("org_membership_id");--> statement-breakpoint
CREATE INDEX "inference_keys_status" ON "inference_key" USING btree ("status");--> statement-breakpoint
CREATE UNIQUE INDEX "inference_org_limit_policies_org_window_type" ON "inference_org_limit_policy" USING btree ("organization_id","window_type");--> statement-breakpoint
CREATE INDEX "inference_org_limit_policies_current_bucket_id" ON "inference_org_limit_policy" USING btree ("current_bucket_id");--> statement-breakpoint
CREATE INDEX "inference_org_upstream_provider_keys_external_key_hash" ON "inference_org_upstream_provider_key" USING btree ("external_key_hash");--> statement-breakpoint
CREATE UNIQUE INDEX "inference_org_upstream_provider_keys_org_provider" ON "inference_org_upstream_provider_key" USING btree ("organization_id","provider");--> statement-breakpoint
CREATE INDEX "inference_org_upstream_provider_keys_status" ON "inference_org_upstream_provider_key" USING btree ("status");--> statement-breakpoint
CREATE INDEX "inference_org_usage_buckets_org_window" ON "inference_org_usage_bucket" USING btree ("organization_id","window_start_at","window_end_at");--> statement-breakpoint
CREATE INDEX "inference_org_usage_buckets_policy_window" ON "inference_org_usage_bucket" USING btree ("policy_id","window_start_at","window_end_at");--> statement-breakpoint
CREATE INDEX "inference_usage_ledger_bucket_charges_bucket_id" ON "inference_usage_ledger_bucket_charge" USING btree ("bucket_id");--> statement-breakpoint
CREATE UNIQUE INDEX "inference_usage_ledger_bucket_charges_entry_bucket" ON "inference_usage_ledger_bucket_charge" USING btree ("ledger_entry_id","bucket_id");--> statement-breakpoint
CREATE INDEX "inference_usage_ledger_entries_organization_id" ON "inference_usage_ledger_entry" USING btree ("organization_id");--> statement-breakpoint
CREATE INDEX "inference_usage_ledger_entries_org_membership_id" ON "inference_usage_ledger_entry" USING btree ("org_membership_id");--> statement-breakpoint
CREATE INDEX "inference_usage_ledger_entries_inference_key_id" ON "inference_usage_ledger_entry" USING btree ("inference_key_id");--> statement-breakpoint
CREATE UNIQUE INDEX "inference_usage_ledger_entries_external_event_id" ON "inference_usage_ledger_entry" USING btree ("external_event_id");--> statement-breakpoint
CREATE UNIQUE INDEX "inference_usage_ledger_entries_job_event_type" ON "inference_usage_ledger_entry" USING btree ("external_job_id","event_type");--> statement-breakpoint
CREATE UNIQUE INDEX "gateway_usage_assignment_member" ON "gateway_usage_limit_assignment" USING btree ("policy_id","member_id");--> statement-breakpoint
CREATE UNIQUE INDEX "gateway_usage_assignment_team" ON "gateway_usage_limit_assignment" USING btree ("policy_id","team_id");--> statement-breakpoint
CREATE UNIQUE INDEX "gateway_usage_assignment_organization" ON "gateway_usage_limit_assignment" USING btree ("organization_id","policy_id","organization");--> statement-breakpoint
CREATE INDEX "gateway_usage_assignment_org" ON "gateway_usage_limit_assignment" USING btree ("organization_id");--> statement-breakpoint
CREATE INDEX "gateway_usage_assignment_member_lookup" ON "gateway_usage_limit_assignment" USING btree ("organization_id","member_id");--> statement-breakpoint
CREATE INDEX "gateway_usage_assignment_team_lookup" ON "gateway_usage_limit_assignment" USING btree ("organization_id","team_id");--> statement-breakpoint
CREATE INDEX "gateway_usage_audit_org" ON "gateway_usage_audit" USING btree ("organization_id","created_at");--> statement-breakpoint
CREATE UNIQUE INDEX "gateway_usage_bucket_scope_window" ON "gateway_usage_bucket" USING btree ("organization_id","member_id","provider_scope","timeframe","start_at");--> statement-breakpoint
CREATE INDEX "gateway_usage_bucket_member" ON "gateway_usage_bucket" USING btree ("member_id","reset_at");--> statement-breakpoint
CREATE INDEX "gateway_usage_charge_bucket" ON "gateway_usage_bucket_charge" USING btree ("bucket_id");--> statement-breakpoint
CREATE INDEX "gateway_usage_event_member_time" ON "gateway_usage_consumption_event" USING btree ("member_id","admitted_at");--> statement-breakpoint
CREATE INDEX "gateway_usage_pending_member" ON "gateway_usage_consumption_event" USING btree ("member_id","pending_counted","admitted_at","id");--> statement-breakpoint
CREATE INDEX "gateway_usage_policy_org" ON "gateway_usage_limit_policy" USING btree ("organization_id");--> statement-breakpoint
CREATE INDEX "gateway_usage_policy_provider" ON "gateway_usage_limit_policy" USING btree ("organization_id","inference_provider_id");--> statement-breakpoint
CREATE INDEX "gateway_usage_quarantine_member_time" ON "gateway_usage_quarantine" USING btree ("member_id","admitted_at");--> statement-breakpoint
CREATE UNIQUE INDEX "gateway_usage_reset_pending" ON "gateway_usage_reset_request" USING btree ("pending_bucket_id");--> statement-breakpoint
CREATE INDEX "gateway_usage_reset_bucket_history" ON "gateway_usage_reset_request" USING btree ("bucket_id","created_at","id");--> statement-breakpoint
CREATE INDEX "gateway_usage_reset_org" ON "gateway_usage_reset_request" USING btree ("organization_id","created_at");--> statement-breakpoint
CREATE INDEX "gateway_usage_reset_queue" ON "gateway_usage_reset_request" USING btree ("organization_id","status","reset_at","created_at","id");--> statement-breakpoint
CREATE INDEX "gateway_usage_reset_own_queue" ON "gateway_usage_reset_request" USING btree ("organization_id","member_id","status","reset_at","created_at","id");--> statement-breakpoint
CREATE INDEX "gateway_usage_reset_own_history" ON "gateway_usage_reset_request" USING btree ("organization_id","member_id","created_at","id");--> statement-breakpoint
CREATE INDEX "gateway_usage_tracking_org" ON "gateway_usage_tracking" USING btree ("organization_id");--> statement-breakpoint
CREATE INDEX "free_auto_limit_time" ON "free_auto_limit_event" USING btree ("exhausted_at","id");--> statement-breakpoint
CREATE INDEX "free_auto_limit_subject" ON "free_auto_limit_event" USING btree ("audience","subject_hash","exhausted_at");--> statement-breakpoint
CREATE INDEX "free_auto_limit_user" ON "free_auto_limit_event" USING btree ("user_id","exhausted_at");--> statement-breakpoint
CREATE INDEX "free_auto_limit_org" ON "free_auto_limit_event" USING btree ("organization_id");--> statement-breakpoint
CREATE INDEX "free_auto_purchase_user_start" ON "free_auto_purchase" USING btree ("user_id","started_at");--> statement-breakpoint
CREATE INDEX "free_auto_purchase_org" ON "free_auto_purchase" USING btree ("organization_id");--> statement-breakpoint
CREATE INDEX "capability_usage_created" ON "capability_usage_event" USING btree ("created_at");--> statement-breakpoint
CREATE INDEX "capability_usage_object" ON "capability_usage_event" USING btree ("organization_id","kind","config_object_id","created_at");--> statement-breakpoint
CREATE INDEX "capability_usage_recent" ON "capability_usage_event" USING btree ("organization_id","created_at");--> statement-breakpoint
CREATE INDEX "capability_usage_member" ON "capability_usage_event" USING btree ("organization_id","org_membership_id","created_at");--> statement-breakpoint
CREATE INDEX "capability_usage_connection" ON "capability_usage_event" USING btree ("organization_id","kind","connection_id","created_at");--> statement-breakpoint
CREATE INDEX "capability_usage_plugin" ON "capability_usage_event" USING btree ("organization_id","plugin_id","created_at");--> statement-breakpoint
CREATE UNIQUE INDEX "capability_usage_rollups_bucket_dimension" ON "capability_usage_rollup" USING btree ("bucket_start","dimension_key");--> statement-breakpoint
CREATE INDEX "capability_usage_rollups_org_bucket" ON "capability_usage_rollup" USING btree ("organization_id","bucket_start");--> statement-breakpoint
CREATE INDEX "capability_usage_rollups_member" ON "capability_usage_rollup" USING btree ("organization_id","org_membership_id","bucket_start");--> statement-breakpoint
CREATE INDEX "capability_usage_rollups_object" ON "capability_usage_rollup" USING btree ("organization_id","kind","config_object_id","bucket_start");--> statement-breakpoint
CREATE INDEX "capability_usage_rollups_connection" ON "capability_usage_rollup" USING btree ("organization_id","kind","connection_id","bucket_start");--> statement-breakpoint
CREATE INDEX "capability_usage_rollups_plugin" ON "capability_usage_rollup" USING btree ("organization_id","plugin_id","bucket_start");--> statement-breakpoint
CREATE UNIQUE INDEX "org_default_model_scope" ON "org_default_model" USING btree ("organization_id","scope_key");--> statement-breakpoint
CREATE INDEX "org_default_model_team_id" ON "org_default_model" USING btree ("team_id");--> statement-breakpoint
CREATE INDEX "auto_router_access_organization" ON "auto_router_access" USING btree ("organization_id");--> statement-breakpoint
CREATE INDEX "auto_router_access_router" ON "auto_router_access" USING btree ("auto_router_id");--> statement-breakpoint
CREATE INDEX "auto_router_access_member" ON "auto_router_access" USING btree ("org_membership_id");--> statement-breakpoint
CREATE INDEX "auto_router_access_team" ON "auto_router_access" USING btree ("team_id");--> statement-breakpoint
CREATE INDEX "auto_router_model_router" ON "auto_router_model" USING btree ("auto_router_id","position");--> statement-breakpoint
CREATE INDEX "auto_router_model_organization" ON "auto_router_model" USING btree ("organization_id");--> statement-breakpoint
CREATE INDEX "auto_router_model_task_task" ON "auto_router_model_task" USING btree ("task_id");--> statement-breakpoint
CREATE INDEX "auto_router_model_task_organization" ON "auto_router_model_task" USING btree ("organization_id");--> statement-breakpoint
CREATE INDEX "auto_router_reasoning_expires" ON "auto_router_reasoning" USING btree ("expires_at");--> statement-breakpoint
CREATE INDEX "auto_router_organization" ON "auto_router" USING btree ("organization_id");--> statement-breakpoint
CREATE UNIQUE INDEX "auto_router_task_organization_name" ON "auto_router_task" USING btree ("organization_id","name_key");--> statement-breakpoint
CREATE INDEX "org_prompt_access_organization_id" ON "org_prompt_access" USING btree ("organization_id");--> statement-breakpoint
CREATE INDEX "org_prompt_access_org_membership_id" ON "org_prompt_access" USING btree ("org_membership_id");--> statement-breakpoint
CREATE INDEX "org_prompt_access_team_id" ON "org_prompt_access" USING btree ("team_id");--> statement-breakpoint
CREATE UNIQUE INDEX "org_prompt_access_prompt_member" ON "org_prompt_access" USING btree ("prompt_id","org_membership_id");--> statement-breakpoint
CREATE UNIQUE INDEX "org_prompt_access_prompt_team" ON "org_prompt_access" USING btree ("prompt_id","team_id");--> statement-breakpoint
CREATE INDEX "org_prompt_organization_id" ON "org_prompt" USING btree ("organization_id");--> statement-breakpoint
CREATE UNIQUE INDEX "models_analytics_dedup" ON "models_analytics_event" USING btree ("org_id","member_id","source","event_id");--> statement-breakpoint
CREATE INDEX "models_analytics_activity" ON "models_analytics_event" USING btree ("org_id","timestamp","id");--> statement-breakpoint
CREATE INDEX "models_analytics_task" ON "models_analytics_event" USING btree ("org_id","member_id","session_id","task_id");--> statement-breakpoint
CREATE INDEX "models_analytics_consumption" ON "models_analytics_event" USING btree ("org_id","type","timestamp");--> statement-breakpoint
CREATE INDEX "models_analytics_export" ON "models_analytics_event" USING btree ("org_id","exported_at","created_at");