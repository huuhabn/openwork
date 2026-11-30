CREATE TABLE "connected_account" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"organization_id" varchar(64) NOT NULL,
	"org_membership_id" varchar(64) NOT NULL,
	"provider_id" varchar(255) NOT NULL,
	"external_account_id" varchar(255),
	"scopes" json,
	"access_token" text,
	"refresh_token" text,
	"token_type" varchar(64),
	"expires_at" timestamp (3),
	"pending_code_verifier" text,
	"credential_health" json,
	"readiness_check" json,
	"readiness_credential_binding" varchar(64),
	"connected_at" timestamp (3) DEFAULT now() NOT NULL,
	"updated_at" timestamp (3) DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "external_mcp_connection_access_grant" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"organization_id" varchar(64) NOT NULL,
	"external_mcp_connection_id" varchar(64) NOT NULL,
	"plugin_mcp_requirement_binding_id" varchar(64),
	"source_key" varchar(64) DEFAULT 'direct' NOT NULL,
	"org_membership_id" varchar(64),
	"team_id" varchar(64),
	"org_wide" boolean DEFAULT false NOT NULL,
	"created_by_org_membership_id" varchar(64) NOT NULL,
	"created_at" timestamp (3) DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "external_mcp_connection" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"organization_id" varchar(64) NOT NULL,
	"name" varchar(255) NOT NULL,
	"external_key" varchar(128),
	"url" varchar(2048) NOT NULL,
	"auth_type" text NOT NULL,
	"kind" text DEFAULT 'external_mcp' NOT NULL,
	"native_provider_key" varchar(64),
	"oauth_configuration" json,
	"tool_policy" json,
	"expose_directly" boolean DEFAULT false NOT NULL,
	"credential_mode" text DEFAULT 'shared' NOT NULL,
	"api_key" text,
	"api_key_auth_scheme" text DEFAULT 'bearer' NOT NULL,
	"request_headers" text,
	"access_token" text,
	"refresh_token" text,
	"token_type" varchar(64),
	"scope" text,
	"expires_at" timestamp (3),
	"pending_code_verifier" text,
	"credential_health" json,
	"readiness_check" json,
	"readiness_credential_binding" varchar(64),
	"oauth_issuer_review_required_at" timestamp (3),
	"connected_at" timestamp (3),
	"created_by_org_membership_id" varchar(64) NOT NULL,
	"created_at" timestamp (3) DEFAULT now() NOT NULL,
	"updated_at" timestamp (3) DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "org_oauth_client" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"organization_id" varchar(64) NOT NULL,
	"provider_id" varchar(255) NOT NULL,
	"client_id" varchar(512) NOT NULL,
	"client_secret" text,
	"extra" json,
	"created_by_org_membership_id" varchar(64) NOT NULL,
	"created_at" timestamp (3) DEFAULT now() NOT NULL,
	"updated_at" timestamp (3) DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "plugin_mcp_requirement_binding" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"organization_id" varchar(64) NOT NULL,
	"plugin_id" varchar(64) NOT NULL,
	"config_object_id" varchar(64) NOT NULL,
	"server_name" varchar(255) NOT NULL,
	"external_mcp_connection_id" varchar(64) NOT NULL,
	"required_auth_type" text,
	"connection_owned_by_plugin" boolean DEFAULT false NOT NULL,
	"created_by_org_membership_id" varchar(64) NOT NULL,
	"created_at" timestamp (3) DEFAULT now() NOT NULL,
	"updated_at" timestamp (3) DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "llm_provider_access" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"llm_provider_id" varchar(64) NOT NULL,
	"org_membership_id" varchar(64),
	"team_id" varchar(64),
	"created_at" timestamp (3) DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "llm_provider_member_credential" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"organization_id" varchar(64) NOT NULL,
	"llm_provider_id" varchar(64) NOT NULL,
	"org_membership_id" varchar(64) NOT NULL,
	"secret" text NOT NULL,
	"external_principal_id" varchar(255),
	"external_credential_id" varchar(255),
	"state" text DEFAULT 'active' NOT NULL,
	"version" integer DEFAULT 1 NOT NULL,
	"created_by" text NOT NULL,
	"created_at" timestamp (3) DEFAULT now() NOT NULL,
	"updated_at" timestamp (3) DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "llm_provider_model" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"llm_provider_id" varchar(64) NOT NULL,
	"model_id" varchar(255) NOT NULL,
	"name" varchar(255) NOT NULL,
	"model_config" json NOT NULL,
	"created_at" timestamp (3) DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "llm_provider" (
	"external_key" varchar(128),
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"organization_id" varchar(64) NOT NULL,
	"created_by_org_membership_id" varchar(64) NOT NULL,
	"source" text NOT NULL,
	"provider_id" varchar(255) NOT NULL,
	"name" varchar(255) NOT NULL,
	"provider_config" json NOT NULL,
	"credential_mode" text DEFAULT 'shared' NOT NULL,
	"api_key" text,
	"created_at" timestamp (3) DEFAULT now() NOT NULL,
	"updated_at" timestamp (3) DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "config_object_access_grant" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"organization_id" varchar(64) NOT NULL,
	"config_object_id" varchar(64) NOT NULL,
	"org_membership_id" varchar(64),
	"team_id" varchar(64),
	"org_wide" boolean DEFAULT false NOT NULL,
	"role" text NOT NULL,
	"created_by_org_membership_id" varchar(64) NOT NULL,
	"created_at" timestamp (3) DEFAULT now() NOT NULL,
	"removed_at" timestamp (3)
);
--> statement-breakpoint
CREATE TABLE "config_object" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"organization_id" varchar(64) NOT NULL,
	"external_key" varchar(128),
	"object_type" text NOT NULL,
	"source_mode" text NOT NULL,
	"title" varchar(255) NOT NULL,
	"description" text,
	"search_text" text,
	"current_file_name" varchar(255),
	"current_file_extension" varchar(64),
	"current_relative_path" varchar(255),
	"status" text DEFAULT 'active' NOT NULL,
	"created_by_org_membership_id" varchar(64) NOT NULL,
	"connector_instance_id" varchar(64),
	"created_at" timestamp (3) DEFAULT now() NOT NULL,
	"updated_at" timestamp (3) DEFAULT now() NOT NULL,
	"deleted_at" timestamp (3)
);
--> statement-breakpoint
CREATE TABLE "config_object_version" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"organization_id" varchar(64) NOT NULL,
	"config_object_id" varchar(64) NOT NULL,
	"normalized_payload_json" text,
	"raw_source_text" text,
	"schema_version" varchar(100),
	"created_via" text NOT NULL,
	"created_by_org_membership_id" varchar(64),
	"connector_sync_event_id" varchar(64),
	"source_revision_ref" varchar(255),
	"is_deleted_version" boolean DEFAULT false NOT NULL,
	"created_at" timestamp (3) DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "connector_account" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"organization_id" varchar(64) NOT NULL,
	"connector_type" text NOT NULL,
	"remote_id" varchar(255) NOT NULL,
	"external_account_ref" varchar(255),
	"display_name" varchar(255) NOT NULL,
	"status" text DEFAULT 'active' NOT NULL,
	"created_by_org_membership_id" varchar(64) NOT NULL,
	"metadata_json" json,
	"created_at" timestamp (3) DEFAULT now() NOT NULL,
	"updated_at" timestamp (3) DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "connector_instance_access_grant" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"organization_id" varchar(64) NOT NULL,
	"connector_instance_id" varchar(64) NOT NULL,
	"org_membership_id" varchar(64),
	"team_id" varchar(64),
	"org_wide" boolean DEFAULT false NOT NULL,
	"role" text NOT NULL,
	"created_by_org_membership_id" varchar(64) NOT NULL,
	"created_at" timestamp (3) DEFAULT now() NOT NULL,
	"removed_at" timestamp (3)
);
--> statement-breakpoint
CREATE TABLE "connector_instance" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"organization_id" varchar(64) NOT NULL,
	"connector_account_id" varchar(64) NOT NULL,
	"connector_type" text NOT NULL,
	"remote_id" varchar(255),
	"name" varchar(255) NOT NULL,
	"status" text DEFAULT 'active' NOT NULL,
	"instance_config_json" json,
	"last_synced_at" timestamp (3),
	"last_sync_status" text,
	"last_sync_cursor" text,
	"created_by_org_membership_id" varchar(64) NOT NULL,
	"created_at" timestamp (3) DEFAULT now() NOT NULL,
	"updated_at" timestamp (3) DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "connector_mapping" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"organization_id" varchar(64) NOT NULL,
	"connector_instance_id" varchar(64) NOT NULL,
	"connector_target_id" varchar(64) NOT NULL,
	"connector_type" text NOT NULL,
	"remote_id" varchar(255),
	"mapping_kind" text NOT NULL,
	"selector" varchar(255) NOT NULL,
	"object_type" text NOT NULL,
	"plugin_id" varchar(64),
	"auto_add_to_plugin" boolean DEFAULT false NOT NULL,
	"mapping_config_json" json,
	"created_at" timestamp (3) DEFAULT now() NOT NULL,
	"updated_at" timestamp (3) DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "connector_source_binding" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"organization_id" varchar(64) NOT NULL,
	"config_object_id" varchar(64) NOT NULL,
	"connector_instance_id" varchar(64) NOT NULL,
	"connector_target_id" varchar(64) NOT NULL,
	"connector_mapping_id" varchar(64) NOT NULL,
	"connector_type" text NOT NULL,
	"remote_id" varchar(255),
	"external_locator" varchar(255) NOT NULL,
	"external_stable_ref" varchar(255),
	"last_seen_source_revision_ref" varchar(255),
	"status" text DEFAULT 'active' NOT NULL,
	"created_at" timestamp (3) DEFAULT now() NOT NULL,
	"updated_at" timestamp (3) DEFAULT now() NOT NULL,
	"deleted_at" timestamp (3)
);
--> statement-breakpoint
CREATE TABLE "connector_source_tombstone" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"organization_id" varchar(64) NOT NULL,
	"connector_instance_id" varchar(64) NOT NULL,
	"connector_target_id" varchar(64) NOT NULL,
	"connector_mapping_id" varchar(64) NOT NULL,
	"connector_type" text NOT NULL,
	"remote_id" varchar(255),
	"external_locator" varchar(255) NOT NULL,
	"former_config_object_id" varchar(64) NOT NULL,
	"deleted_in_sync_event_id" varchar(64) NOT NULL,
	"deleted_source_revision_ref" varchar(255),
	"created_at" timestamp (3) DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "connector_sync_event" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"organization_id" varchar(64) NOT NULL,
	"connector_instance_id" varchar(64) NOT NULL,
	"connector_target_id" varchar(64),
	"connector_type" text NOT NULL,
	"remote_id" varchar(255),
	"event_type" text NOT NULL,
	"external_event_ref" varchar(255),
	"source_revision_ref" varchar(255),
	"status" text DEFAULT 'pending' NOT NULL,
	"attempt_count" integer DEFAULT 0 NOT NULL,
	"next_attempt_at" timestamp (3),
	"summary_json" json,
	"started_at" timestamp (3) DEFAULT now() NOT NULL,
	"completed_at" timestamp (3)
);
--> statement-breakpoint
CREATE TABLE "connector_target_reconcile" (
	"connector_target_id" varchar(64) PRIMARY KEY NOT NULL,
	"organization_id" varchar(64) NOT NULL,
	"connector_type" text NOT NULL,
	"status" text DEFAULT 'ok' NOT NULL,
	"next_probe_at" timestamp (3),
	"last_probed_at" timestamp (3),
	"failure_count" integer DEFAULT 0 NOT NULL,
	"error" varchar(1024),
	"paused_revision_at" timestamp (3),
	"created_at" timestamp (3) DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "connector_target" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"organization_id" varchar(64) NOT NULL,
	"connector_instance_id" varchar(64) NOT NULL,
	"connector_type" text NOT NULL,
	"remote_id" varchar(255) NOT NULL,
	"target_kind" text NOT NULL,
	"external_target_ref" varchar(255),
	"target_config_json" json NOT NULL,
	"created_at" timestamp (3) DEFAULT now() NOT NULL,
	"updated_at" timestamp (3) DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "marketplace_access_grant" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"organization_id" varchar(64) NOT NULL,
	"marketplace_id" varchar(64) NOT NULL,
	"org_membership_id" varchar(64),
	"team_id" varchar(64),
	"org_wide" boolean DEFAULT false NOT NULL,
	"role" text NOT NULL,
	"created_by_org_membership_id" varchar(64) NOT NULL,
	"created_at" timestamp (3) DEFAULT now() NOT NULL,
	"removed_at" timestamp (3)
);
--> statement-breakpoint
CREATE TABLE "marketplace_plugin" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"organization_id" varchar(64) NOT NULL,
	"marketplace_id" varchar(64) NOT NULL,
	"plugin_id" varchar(64) NOT NULL,
	"membership_source" text DEFAULT 'manual' NOT NULL,
	"created_by_org_membership_id" varchar(64),
	"created_at" timestamp (3) DEFAULT now() NOT NULL,
	"removed_at" timestamp (3)
);
--> statement-breakpoint
CREATE TABLE "marketplace" (
	"external_key" varchar(128),
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"organization_id" varchar(64) NOT NULL,
	"name" varchar(255) NOT NULL,
	"description" text,
	"logo_url" varchar(1024),
	"status" text DEFAULT 'active' NOT NULL,
	"created_by_org_membership_id" varchar(64) NOT NULL,
	"created_at" timestamp (3) DEFAULT now() NOT NULL,
	"updated_at" timestamp (3) DEFAULT now() NOT NULL,
	"deleted_at" timestamp (3)
);
--> statement-breakpoint
CREATE TABLE "plugin_access_grant" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"organization_id" varchar(64) NOT NULL,
	"plugin_id" varchar(64) NOT NULL,
	"org_membership_id" varchar(64),
	"team_id" varchar(64),
	"org_wide" boolean DEFAULT false NOT NULL,
	"role" text NOT NULL,
	"created_by_org_membership_id" varchar(64) NOT NULL,
	"created_at" timestamp (3) DEFAULT now() NOT NULL,
	"removed_at" timestamp (3)
);
--> statement-breakpoint
CREATE TABLE "plugin_config_object" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"organization_id" varchar(64) NOT NULL,
	"plugin_id" varchar(64) NOT NULL,
	"config_object_id" varchar(64) NOT NULL,
	"membership_source" text DEFAULT 'manual' NOT NULL,
	"connector_mapping_id" varchar(64),
	"created_by_org_membership_id" varchar(64),
	"created_at" timestamp (3) DEFAULT now() NOT NULL,
	"removed_at" timestamp (3)
);
--> statement-breakpoint
CREATE TABLE "plugin" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"organization_id" varchar(64) NOT NULL,
	"external_key" varchar(128),
	"name" varchar(255) NOT NULL,
	"description" text,
	"source_repository_url" varchar(1024),
	"source_format" varchar(64),
	"source_schema_version" varchar(100),
	"status" text DEFAULT 'active' NOT NULL,
	"created_by_org_membership_id" varchar(64) NOT NULL,
	"created_at" timestamp (3) DEFAULT now() NOT NULL,
	"updated_at" timestamp (3) DEFAULT now() NOT NULL,
	"deleted_at" timestamp (3)
);
--> statement-breakpoint
CREATE TABLE "skill_file_blob" (
	"organization_id" varchar(64) NOT NULL,
	"sha256" char(64) NOT NULL,
	"size" integer NOT NULL,
	"bytes" "bytea" NOT NULL,
	"created_at" timestamp (3) DEFAULT now() NOT NULL,
	CONSTRAINT "skill_file_blob_pk" PRIMARY KEY("organization_id","sha256")
);
--> statement-breakpoint
CREATE TABLE "mcp_app_storage" (
	"config_object_id" varchar(64) PRIMARY KEY NOT NULL,
	"organization_id" varchar(64) NOT NULL,
	"backend" varchar(32) NOT NULL,
	"row_count" integer DEFAULT 0 NOT NULL,
	"size_bytes" bigint DEFAULT 0 NOT NULL,
	"deleted_at" timestamp (3),
	"created_at" timestamp (3) DEFAULT now() NOT NULL,
	"updated_at" timestamp (3) DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "mcp_registration_event" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"issuer" varchar(512) NOT NULL,
	"preset_id" varchar(64),
	"source" text NOT NULL,
	"outcome" text NOT NULL,
	"organization_id" varchar(64),
	"connection_id" varchar(64),
	"http_status" integer,
	"diagnostic_code" varchar(96),
	"reference" varchar(96),
	"created_at" timestamp (3) DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "mcp_registration_status" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"issuer" varchar(512) NOT NULL,
	"preset_id" varchar(64),
	"server_url" varchar(2048),
	"status" text DEFAULT 'unknown' NOT NULL,
	"client_metadata_supported" boolean,
	"dynamic_registration_supported" boolean,
	"registration_endpoint" varchar(2048),
	"last_source" text,
	"last_http_status" integer,
	"last_diagnostic_code" varchar(96),
	"last_reference" varchar(96),
	"accepted_count" integer DEFAULT 0 NOT NULL,
	"refused_count" integer DEFAULT 0 NOT NULL,
	"last_accepted_at" timestamp (3),
	"last_refused_at" timestamp (3),
	"last_observed_at" timestamp (3),
	"last_probed_at" timestamp (3),
	"probe_lease_until" timestamp (3),
	"created_at" timestamp (3) DEFAULT now() NOT NULL,
	"updated_at" timestamp (3) DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "mcp_event_receipt" (
	"id" varchar(80) PRIMARY KEY NOT NULL,
	"subscription_id" varchar(64) NOT NULL,
	"organization_id" varchar(64) NOT NULL,
	"payload" text,
	"status" varchar(16) DEFAULT 'pending' NOT NULL,
	"attempts" integer DEFAULT 0 NOT NULL,
	"available_at" timestamp (3) DEFAULT now() NOT NULL,
	"created_at" timestamp (3) DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "mcp_event_subscription" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"organization_id" varchar(64) NOT NULL,
	"user_id" varchar(64) NOT NULL,
	"member_id" varchar(64) NOT NULL,
	"session_id" varchar(128) NOT NULL,
	"connection_id" varchar(64),
	"source" varchar(16) DEFAULT 'connection' NOT NULL,
	"name" varchar(256) NOT NULL,
	"arguments" text NOT NULL,
	"instruction" text NOT NULL,
	"secret" text NOT NULL,
	"callback_url" varchar(2048) NOT NULL,
	"remote_id" varchar(512),
	"cursor" text,
	"incomplete" boolean DEFAULT false NOT NULL,
	"model" varchar(512) NOT NULL,
	"scopes" json NOT NULL,
	"status" varchar(16) NOT NULL,
	"expires_at" timestamp (3) NOT NULL,
	"created_at" timestamp (3) DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "mcp_event_turn" (
	"token_id" varchar(64) PRIMARY KEY NOT NULL,
	"resume_grant_id" varchar(64),
	"organization_id" varchar(64) NOT NULL,
	"user_id" varchar(64) NOT NULL,
	"member_id" varchar(64) NOT NULL,
	"session_id" varchar(128) NOT NULL,
	"model" varchar(512) NOT NULL,
	"expires_at" timestamp (3) NOT NULL
);
--> statement-breakpoint
CREATE TABLE "mcp_native_delivery" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"subscription_id" varchar(64) NOT NULL,
	"organization_id" varchar(64) NOT NULL,
	"payload" text,
	"status" varchar(16) DEFAULT 'pending' NOT NULL,
	"attempts" integer DEFAULT 0 NOT NULL,
	"available_at" timestamp (3) DEFAULT now() NOT NULL,
	"created_at" timestamp (3) DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "mcp_native_subscription" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"identity" varchar(64) NOT NULL,
	"organization_id" varchar(64) NOT NULL,
	"user_id" varchar(64) NOT NULL,
	"member_id" varchar(64) NOT NULL,
	"name" varchar(256) NOT NULL,
	"arguments" text NOT NULL,
	"callback_url" varchar(2048),
	"secret" text,
	"previous_secret" text,
	"rotate_until" timestamp (3),
	"verified_at" timestamp (3),
	"verification_token" varchar(48),
	"verification_until" timestamp (3),
	"thread_watch_id" varchar(64),
	"observation" varchar(64) NOT NULL,
	"sequence" integer DEFAULT 0 NOT NULL,
	"status" varchar(16) NOT NULL,
	"expires_at" timestamp (3) NOT NULL,
	"available_at" timestamp (3) DEFAULT now() NOT NULL,
	"created_at" timestamp (3) DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "public_mcp_app_name" (
	"name" varchar(64) PRIMARY KEY NOT NULL,
	"organization_id" varchar(64) NOT NULL,
	"config_object_id" varchar(64) NOT NULL,
	"created_at" timestamp (3) DEFAULT now() NOT NULL,
	"updated_at" timestamp (3) DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "remote_mcp_app" (
	"config_object_id" varchar(64) PRIMARY KEY NOT NULL,
	"organization_id" varchar(64) NOT NULL,
	"plugin_id" varchar(64) NOT NULL,
	"active_version_id" varchar(64),
	"source_url" varchar(2048) NOT NULL,
	"resolved_source_url" varchar(2048) NOT NULL,
	"status" text DEFAULT 'active' NOT NULL,
	"created_at" timestamp (3) DEFAULT now() NOT NULL,
	"updated_at" timestamp (3) DEFAULT now() NOT NULL,
	"retired_at" timestamp (3)
);
--> statement-breakpoint
CREATE TABLE "audit_event_resource" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"organization_id" varchar(64) NOT NULL,
	"event_id" varchar(64) NOT NULL,
	"operation_id" varchar(64) NOT NULL,
	"resource_type" varchar(64) NOT NULL,
	"resource_id" varchar(255) NOT NULL,
	"relationship" text NOT NULL,
	"label" varchar(255)
);
--> statement-breakpoint
CREATE TABLE "audit_operation_step" (
	"organization_id" varchar(64) NOT NULL,
	"operation_id" varchar(64) NOT NULL,
	"step_hash" char(64) NOT NULL,
	"workflow_step" varchar(128) NOT NULL,
	"step_scope" varchar(512) NOT NULL,
	"request_id" varchar(128) NOT NULL,
	CONSTRAINT "audit_operation_step_pk" PRIMARY KEY("organization_id","operation_id","step_hash")
);
--> statement-breakpoint
CREATE TABLE "audit_operation" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"organization_id" varchar(64) NOT NULL,
	"binding_key" char(64) NOT NULL,
	"kind" varchar(128) NOT NULL,
	"scope" varchar(512) NOT NULL,
	"principal_key" varchar(512) NOT NULL,
	"initiating_actor" json NOT NULL,
	"origin" text NOT NULL,
	"origin_trust" text NOT NULL,
	"first_recorded_at" timestamp (3) NOT NULL,
	"attachment_expires_at" timestamp (3) NOT NULL,
	"outcome" text DEFAULT 'unknown' NOT NULL,
	"retention_state" text DEFAULT 'retained' NOT NULL,
	"event_count" bigint DEFAULT 0 NOT NULL,
	"logical_bytes" bigint DEFAULT 0 NOT NULL
);
--> statement-breakpoint
CREATE TABLE "audit_policy" (
	"organization_id" varchar(64) PRIMARY KEY NOT NULL,
	"revision" integer NOT NULL,
	"source" text NOT NULL,
	"enabled" boolean DEFAULT false NOT NULL,
	"categories" json NOT NULL,
	"allowance" bigint NOT NULL,
	"excess_mode" text NOT NULL,
	"effective_at" timestamp (3) NOT NULL,
	"capture_started_at" timestamp (3),
	"attachment_window_seconds" integer NOT NULL
);
--> statement-breakpoint
CREATE TABLE "audit_state" (
	"organization_id" varchar(64) PRIMARY KEY NOT NULL,
	"last_sequence" bigint DEFAULT 0 NOT NULL,
	"retained_operations" bigint DEFAULT 0 NOT NULL,
	"event_count" bigint DEFAULT 0 NOT NULL,
	"logical_bytes" bigint DEFAULT 0 NOT NULL,
	"updated_at" timestamp (3) DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "audit_usage_fact" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"organization_id" varchar(64) NOT NULL,
	"operation_id" varchar(64) NOT NULL,
	"delta" integer NOT NULL,
	"effective_at" timestamp (3) NOT NULL,
	"policy_revision" integer NOT NULL,
	"allowance" bigint NOT NULL,
	"excess_mode" text NOT NULL
);
--> statement-breakpoint
CREATE TABLE "platform_audit_event" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"occurred_at" timestamp (3) NOT NULL,
	"request_id" varchar(128),
	"method" varchar(16) NOT NULL,
	"route" varchar(512) NOT NULL,
	"action" varchar(128) NOT NULL,
	"outcome" text NOT NULL,
	"status" smallint NOT NULL,
	"reason_code" varchar(128),
	"actor_type" text NOT NULL,
	"actor_id" varchar(255),
	"credential_id" varchar(255),
	"origin" text NOT NULL,
	"target_type" varchar(64),
	"target_id" varchar(255)
);
--> statement-breakpoint
CREATE TABLE "artifact_view_revision" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"organization_id" varchar(64) NOT NULL,
	"artifact_view_id" varchar(64) NOT NULL,
	"created_by_member_id" varchar(64) NOT NULL,
	"react_source" text NOT NULL,
	"css_source" text NOT NULL,
	"compiled_html" text,
	"build_diagnostics" text NOT NULL,
	"build_status" text NOT NULL,
	"source_digest" varchar(71) NOT NULL,
	"resource_digest" varchar(71),
	"output_schema_digest" varchar(71) NOT NULL,
	"output_schema" text NOT NULL,
	"csp" json NOT NULL,
	"compiler_name" varchar(80) NOT NULL,
	"compiler_version" varchar(40) NOT NULL,
	"react_version" varchar(40) NOT NULL,
	"compiled_html_bytes" integer,
	"retired_at" timestamp (3),
	"created_at" timestamp (3) DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "artifact_view" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"organization_id" varchar(64) NOT NULL,
	"config_object_id" varchar(64) NOT NULL,
	"owner_member_id" varchar(64) NOT NULL,
	"title" varchar(255) NOT NULL,
	"description" varchar(2000),
	"status" text DEFAULT 'active' NOT NULL,
	"active_revision_id" varchar(64),
	"data_mode" text DEFAULT 'snapshot' NOT NULL,
	"use_in_workflow" boolean DEFAULT true NOT NULL,
	"created_at" timestamp (3) DEFAULT now() NOT NULL,
	"updated_at" timestamp (3) DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "dashboard_app" (
	"organization_id" varchar(64) NOT NULL,
	"member_id" varchar(64) NOT NULL,
	"artifact_view_id" varchar(64) NOT NULL,
	"created_at" timestamp (3) DEFAULT now() NOT NULL,
	CONSTRAINT "dashboard_app_organization_id_member_id_artifact_view_id_pk" PRIMARY KEY("organization_id","member_id","artifact_view_id")
);
--> statement-breakpoint
CREATE TABLE "config_apply_run" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"organization_id" varchar(64) NOT NULL,
	"change_request_id" varchar(64) NOT NULL,
	"attempt" integer NOT NULL,
	"status" varchar(16) DEFAULT 'running' NOT NULL,
	"requested_by_member_id" varchar(64),
	"requested_by_api_key_id" varchar(64),
	"runs_as_member_id" varchar(64),
	"report" text NOT NULL,
	"failure_area" varchar(64),
	"failure_ref" varchar(200),
	"failure_code" varchar(100),
	"started_at" timestamp (3) NOT NULL,
	"finished_at" timestamp (3),
	"created_at" timestamp (3) DEFAULT now() NOT NULL,
	"updated_at" timestamp (3) DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "config_blob_alias" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"organization_id" varchar(64) NOT NULL,
	"area" varchar(64) NOT NULL,
	"source_instance_id" varchar(100) NOT NULL,
	"source_id" varchar(100) NOT NULL,
	"local_id" varchar(100) NOT NULL,
	"created_by_change_request_id" varchar(64),
	"created_at" timestamp (3) DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "config_blob_export" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"organization_id" varchar(64) NOT NULL,
	"base_hash" varchar(80) NOT NULL,
	"areas" json NOT NULL,
	"blob" text NOT NULL,
	"created_at" timestamp (3) DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "config_change_request" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"organization_id" varchar(64) NOT NULL,
	"status" varchar(24) DEFAULT 'uploaded' NOT NULL,
	"title" varchar(200),
	"mode" varchar(16) DEFAULT 'merge' NOT NULL,
	"source_kind" varchar(16) NOT NULL,
	"created_by_member_id" varchar(64),
	"api_key_id" varchar(64),
	"api_key_name" varchar(255),
	"blob" text NOT NULL,
	"source_instance_id" varchar(100),
	"source_org_id" varchar(100),
	"source_org_slug" varchar(255),
	"source_org_name" varchar(255),
	"source_deployment" varchar(16),
	"areas" json NOT NULL,
	"base_hash" varchar(80),
	"plan" text,
	"plan_hash" varchar(80),
	"decisions" json,
	"secret_inputs" text,
	"approvals" json NOT NULL,
	"approved_plan_hash" varchar(80),
	"apply_requested_by" json,
	"auto_apply" boolean DEFAULT false NOT NULL,
	"execution" text,
	"before_snapshot" text,
	"errors" json NOT NULL,
	"lease_owner" varchar(64),
	"lease_until" timestamp (3),
	"available_at" timestamp (3) DEFAULT now() NOT NULL,
	"attempts" integer DEFAULT 0 NOT NULL,
	"reverts_change_request_id" varchar(64),
	"reverted_by_change_request_id" varchar(64),
	"applied_at" timestamp (3),
	"created_at" timestamp (3) DEFAULT now() NOT NULL,
	"updated_at" timestamp (3) DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "managed_deployment_aws_sign_in" (
	"org_id" varchar(64) PRIMARY KEY NOT NULL,
	"portal_url" varchar(300) NOT NULL,
	"role_name" varchar(64) NOT NULL,
	"created_at" timestamp (3) DEFAULT now() NOT NULL,
	"updated_at" timestamp (3) DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "managed_deployment_event" (
	"id" varchar(36) PRIMARY KEY NOT NULL,
	"run_id" varchar(36) NOT NULL,
	"sequence" integer NOT NULL,
	"step" varchar(40) NOT NULL,
	"outcome" text NOT NULL,
	"error_code" varchar(64),
	"received_at" timestamp (3) NOT NULL
);
--> statement-breakpoint
CREATE TABLE "managed_deployment_health" (
	"deployment_id" varchar(36) PRIMARY KEY NOT NULL,
	"version" varchar(80),
	"checks" json NOT NULL,
	"reported_at" timestamp (3) NOT NULL,
	"signed_at" timestamp (3) NOT NULL
);
--> statement-breakpoint
CREATE TABLE "managed_deployment_run" (
	"id" varchar(36) PRIMARY KEY NOT NULL,
	"deployment_id" varchar(36) NOT NULL,
	"kind" text NOT NULL,
	"version" varchar(80) NOT NULL,
	"template_url" varchar(2048) NOT NULL,
	"bundle_url" varchar(2048) NOT NULL,
	"bundle_sha256" varchar(64) NOT NULL,
	"api_origin" varchar(512) NOT NULL,
	"challenge" varchar(64) NOT NULL,
	"state" text NOT NULL,
	"token_hash" varchar(64),
	"last_sequence" integer DEFAULT 0 NOT NULL,
	"last_seen_at" timestamp (3),
	"expires_at" timestamp (3) NOT NULL,
	"configuration_change" json,
	"created_at" timestamp (3) DEFAULT now() NOT NULL,
	"updated_at" timestamp (3) DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "managed_deployment" (
	"id" varchar(36) PRIMARY KEY NOT NULL,
	"org_id" varchar(64) NOT NULL,
	"provider" text NOT NULL,
	"name" varchar(80) NOT NULL,
	"target" json NOT NULL,
	"domain_name" varchar(253) NOT NULL,
	"owner_email" varchar(254) NOT NULL,
	"size" varchar(20) NOT NULL,
	"active_run_id" varchar(36),
	"installed_version" varchar(80),
	"created_at" timestamp (3) DEFAULT now() NOT NULL,
	"updated_at" timestamp (3) DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "managed_installer_change" (
	"id" varchar(36) PRIMARY KEY NOT NULL,
	"provider" text NOT NULL,
	"action" text NOT NULL,
	"actor" varchar(128) NOT NULL,
	"version" varchar(80),
	"manifest_sha256" varchar(64),
	"qualification" json,
	"before" json NOT NULL,
	"after" json NOT NULL,
	"created_at" timestamp (3) NOT NULL
);
--> statement-breakpoint
CREATE TABLE "managed_installer_config" (
	"provider" text PRIMARY KEY NOT NULL,
	"source_base_url" varchar(2048),
	"approval_mode" text DEFAULT 'independent_admin' NOT NULL,
	"release" json,
	"revision" varchar(36) NOT NULL,
	"updated_at" timestamp (3) NOT NULL
);
--> statement-breakpoint
CREATE TABLE "managed_installer_validation" (
	"id" varchar(36) PRIMARY KEY NOT NULL,
	"provider" text NOT NULL,
	"revision" varchar(64) NOT NULL,
	"validation" json NOT NULL,
	"manifest_url" varchar(2048) NOT NULL,
	"template_sha256" varchar(64) NOT NULL,
	"actor" varchar(128) NOT NULL,
	"expires_at" timestamp (3) NOT NULL
);
--> statement-breakpoint
CREATE TABLE "slack_assistant_desktop_handoff" (
	"command_id" varchar(64) PRIMARY KEY NOT NULL,
	"connection_id" varchar(64) NOT NULL,
	"organization_id" varchar(64) NOT NULL,
	"user_id" varchar(64) NOT NULL,
	"event_id" varchar(64) NOT NULL,
	"team_id" varchar(64) NOT NULL,
	"channel_id" varchar(64) NOT NULL,
	"thread_ts" varchar(64) NOT NULL,
	"recipient_user_id" varchar(64) NOT NULL,
	"posted_outcome" text,
	"waiting_posted" boolean DEFAULT false NOT NULL,
	"attempts" integer DEFAULT 0 NOT NULL,
	"available_at" timestamp (3) DEFAULT now() NOT NULL,
	"lease_until" timestamp (3),
	"lease_owner" varchar(64),
	"created_at" timestamp (3) DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "slack_assistant_event" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"connection_id" varchar(64) NOT NULL,
	"team_id" varchar(64) NOT NULL,
	"slack_user_id" varchar(64) NOT NULL,
	"channel_id" varchar(64) NOT NULL,
	"thread_ts" varchar(64) NOT NULL,
	"payload" text NOT NULL,
	"checkpoint" text,
	"status" varchar(24) DEFAULT 'pending' NOT NULL,
	"attempts" integer DEFAULT 0 NOT NULL,
	"available_at" timestamp (3) DEFAULT now() NOT NULL,
	"lease_until" timestamp (3),
	"lease_owner" varchar(64),
	"cancelled" boolean DEFAULT false NOT NULL,
	"created_at" timestamp (3) DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "slack_assistant_identity" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"connection_id" varchar(64) NOT NULL,
	"member_id" varchar(64) NOT NULL,
	"team_id" varchar(64) NOT NULL,
	"slack_user_id" varchar(64) NOT NULL,
	"created_at" timestamp (3) DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "slack_assistant_installation" (
	"connection_id" varchar(64) PRIMARY KEY NOT NULL,
	"organization_id" varchar(64) NOT NULL,
	"enabled" boolean DEFAULT false NOT NULL,
	"signing_secret" text NOT NULL,
	"team_id" varchar(64),
	"app_id" varchar(64),
	"bot_user_id" varchar(64),
	"bot_token" text,
	"channel_ids" json,
	"shadow_mode" boolean DEFAULT false NOT NULL,
	"daily_limit" integer DEFAULT 100 NOT NULL,
	"model" varchar(255),
	"progress_updates" boolean DEFAULT false NOT NULL,
	"created_at" timestamp (3) DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "slack_assistant_oauth_state" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"connection_id" varchar(64) NOT NULL,
	"member_id" varchar(64) NOT NULL,
	"expires_at" timestamp (3) NOT NULL
);
--> statement-breakpoint
CREATE TABLE "slack_assistant_run_token" (
	"token_id" varchar(64) PRIMARY KEY NOT NULL,
	"connection_id" varchar(64) NOT NULL,
	"event_id" varchar(64) NOT NULL,
	"user_id" varchar(64) NOT NULL,
	"expires_at" timestamp (3) NOT NULL
);
--> statement-breakpoint
CREATE TABLE "slack_assistant_thread" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"connection_id" varchar(64) NOT NULL,
	"member_id" varchar(64) NOT NULL,
	"channel_id" varchar(64) NOT NULL,
	"thread_ts" varchar(64) NOT NULL,
	"session_id" varchar(240),
	"workspace_id" varchar(240),
	"active_event_id" varchar(64)
);
--> statement-breakpoint
CREATE TABLE "harness_feedback_group" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"organization_id" varchar(64) NOT NULL,
	"fingerprint" varchar(128) NOT NULL,
	"title" varchar(255) NOT NULL,
	"category" varchar(64),
	"surface" varchar(24) NOT NULL,
	"tool" varchar(80),
	"report_count" integer DEFAULT 0 NOT NULL,
	"first_seen_at" timestamp (3) DEFAULT now() NOT NULL,
	"last_seen_at" timestamp (3) DEFAULT now() NOT NULL,
	"notify_state" varchar(16) DEFAULT 'pending' NOT NULL,
	"notify_attempts" integer DEFAULT 0 NOT NULL,
	"notify_lease_owner" varchar(64),
	"notify_lease_expires_at" timestamp (3),
	"notified_at" timestamp (3)
);
--> statement-breakpoint
CREATE TABLE "harness_feedback_organization" (
	"organization_id" varchar(64) PRIMARY KEY NOT NULL,
	"enabled_by" varchar(64) NOT NULL,
	"enabled_at" timestamp (3) DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "harness_feedback_report" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"organization_id" varchar(64) NOT NULL,
	"member_id" varchar(64) NOT NULL,
	"client_kind" varchar(16) NOT NULL,
	"surface" varchar(24) NOT NULL,
	"tool" varchar(80),
	"error_code" varchar(64),
	"symptom" text NOT NULL,
	"workaround" text,
	"state" varchar(16) DEFAULT 'pending' NOT NULL,
	"group_id" varchar(64),
	"category" varchar(64),
	"judgment_detail" text,
	"attempts" integer DEFAULT 0 NOT NULL,
	"next_attempt_at" timestamp (3) DEFAULT now() NOT NULL,
	"lease_owner" varchar(64),
	"lease_expires_at" timestamp (3),
	"created_at" timestamp (3) DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "harness_feedback_slack" (
	"id" varchar(16) PRIMARY KEY NOT NULL,
	"webhook_url" text NOT NULL,
	"updated_by" varchar(64) NOT NULL,
	"updated_at" timestamp (3) DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "support_triage_setting" (
	"id" varchar(16) PRIMARY KEY NOT NULL,
	"plain_api_key" text,
	"slack_webhook_url" text,
	"leads_slack_webhook_url" text,
	"enabled_at" timestamp (3),
	"polled_through" timestamp (3),
	"revision" varchar(36) NOT NULL,
	"updated_by" varchar(64) NOT NULL,
	"updated_at" timestamp (3) NOT NULL
);
--> statement-breakpoint
CREATE TABLE "support_triage_thread" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"plain_thread_id" varchar(128) NOT NULL,
	"workspace_id" varchar(128) NOT NULL,
	"created_at" timestamp (3) NOT NULL,
	"title" text NOT NULL,
	"preview" text,
	"status" varchar(16) DEFAULT 'pending' NOT NULL,
	"category" varchar(24),
	"judgment_detail" text,
	"label_applied" boolean DEFAULT false NOT NULL,
	"disposition_applied" boolean DEFAULT false NOT NULL,
	"slack_state" varchar(16) DEFAULT 'pending' NOT NULL,
	"attempts" integer DEFAULT 0 NOT NULL,
	"next_attempt_at" timestamp (3) DEFAULT now() NOT NULL,
	"lease_owner" varchar(36),
	"lease_expires_at" timestamp (3)
);
--> statement-breakpoint
CREATE TABLE "account_follow_up_action" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"organization_id" varchar(64) NOT NULL,
	"request_id" varchar(36) NOT NULL,
	"kind" text NOT NULL,
	"actor_user_id" varchar(64) NOT NULL,
	"contact_user_id" varchar(64),
	"note" varchar(500),
	"follow_up_due_at" timestamp (3),
	"occurred_at" timestamp (3) DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "account_follow_up" (
	"organization_id" varchar(64) PRIMARY KEY NOT NULL,
	"stage" text DEFAULT 'needs_review' NOT NULL,
	"owner_user_id" varchar(64),
	"next_action" varchar(240),
	"next_follow_up_at" timestamp (3),
	"last_contacted_at" timestamp (3),
	"confirmed_opportunity" text,
	"updated_by_user_id" varchar(64) NOT NULL,
	"updated_at" timestamp (3) DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "feature_intro_state" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"organization_id" varchar(64) NOT NULL,
	"member_id" varchar(64) NOT NULL,
	"intro_key" varchar(120) NOT NULL,
	"intro_version" integer NOT NULL,
	"first_seen_at" timestamp (3),
	"last_seen_at" timestamp (3),
	"dismissed_at" timestamp (3),
	"cta_clicked_at" timestamp (3),
	"completed_at" timestamp (3),
	"created_at" timestamp (3) DEFAULT now() NOT NULL,
	"updated_at" timestamp (3) DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "desktop_startup_report" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"organization_id" varchar(64) NOT NULL,
	"org_membership_id" varchar(64) NOT NULL,
	"attempt_id" varchar(36) NOT NULL,
	"app_version" varchar(64) NOT NULL,
	"platform" varchar(16) NOT NULL,
	"success" boolean NOT NULL,
	"failed_step" varchar(16),
	"failure_reason" varchar(32),
	"window_ms" integer,
	"engine_ms" integer,
	"signed_in_ms" integer,
	"org_tools_ms" integer,
	"observed_at" timestamp (3) NOT NULL,
	"created_at" timestamp (3) DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "lifecycle_email" (
	"kind" varchar(64) NOT NULL,
	"subject_key" varchar(255) NOT NULL,
	"recipient" varchar(255) NOT NULL,
	"status" varchar(32) DEFAULT 'sending' NOT NULL,
	"error" varchar(255),
	"created_at" timestamp (3) DEFAULT now() NOT NULL,
	"sent_at" timestamp (3),
	CONSTRAINT "lifecycle_email_kind_subject" PRIMARY KEY("kind","subject_key")
);
--> statement-breakpoint
CREATE INDEX "connected_account_organization_id" ON "connected_account" USING btree ("organization_id");--> statement-breakpoint
CREATE UNIQUE INDEX "connected_account_member_provider" ON "connected_account" USING btree ("org_membership_id","provider_id");--> statement-breakpoint
CREATE INDEX "emc_access_grant_organization_id" ON "external_mcp_connection_access_grant" USING btree ("organization_id");--> statement-breakpoint
CREATE INDEX "emc_access_grant_connection_id" ON "external_mcp_connection_access_grant" USING btree ("external_mcp_connection_id");--> statement-breakpoint
CREATE INDEX "emc_access_grant_plugin_mcp_binding_id" ON "external_mcp_connection_access_grant" USING btree ("plugin_mcp_requirement_binding_id");--> statement-breakpoint
CREATE INDEX "emc_access_grant_org_membership_id" ON "external_mcp_connection_access_grant" USING btree ("org_membership_id");--> statement-breakpoint
CREATE INDEX "emc_access_grant_team_id" ON "external_mcp_connection_access_grant" USING btree ("team_id");--> statement-breakpoint
CREATE UNIQUE INDEX "emc_access_grant_connection_member" ON "external_mcp_connection_access_grant" USING btree ("external_mcp_connection_id","org_membership_id","source_key");--> statement-breakpoint
CREATE UNIQUE INDEX "emc_access_grant_connection_team" ON "external_mcp_connection_access_grant" USING btree ("external_mcp_connection_id","team_id","source_key");--> statement-breakpoint
CREATE INDEX "external_mcp_connection_organization_id" ON "external_mcp_connection" USING btree ("organization_id");--> statement-breakpoint
CREATE UNIQUE INDEX "external_mcp_connection_org_external_key" ON "external_mcp_connection" USING btree ("organization_id","external_key");--> statement-breakpoint
CREATE UNIQUE INDEX "org_oauth_client_org_provider" ON "org_oauth_client" USING btree ("organization_id","provider_id");--> statement-breakpoint
CREATE INDEX "plugin_mcp_req_binding_plugin_id" ON "plugin_mcp_requirement_binding" USING btree ("plugin_id");--> statement-breakpoint
CREATE INDEX "plugin_mcp_req_binding_config_object_id" ON "plugin_mcp_requirement_binding" USING btree ("config_object_id");--> statement-breakpoint
CREATE INDEX "plugin_mcp_req_binding_connection_id" ON "plugin_mcp_requirement_binding" USING btree ("external_mcp_connection_id");--> statement-breakpoint
CREATE UNIQUE INDEX "plugin_mcp_req_binding_org_plugin_object_server" ON "plugin_mcp_requirement_binding" USING btree ("organization_id","plugin_id","config_object_id","server_name");--> statement-breakpoint
CREATE INDEX "llm_provider_access_org_membership_id" ON "llm_provider_access" USING btree ("org_membership_id");--> statement-breakpoint
CREATE INDEX "llm_provider_access_team_id" ON "llm_provider_access" USING btree ("team_id");--> statement-breakpoint
CREATE UNIQUE INDEX "llm_provider_access_provider_org_membership" ON "llm_provider_access" USING btree ("llm_provider_id","org_membership_id");--> statement-breakpoint
CREATE UNIQUE INDEX "llm_provider_access_provider_team" ON "llm_provider_access" USING btree ("llm_provider_id","team_id");--> statement-breakpoint
CREATE INDEX "llm_provider_member_credential_organization_id" ON "llm_provider_member_credential" USING btree ("organization_id");--> statement-breakpoint
CREATE UNIQUE INDEX "llm_provider_member_credential_member_provider" ON "llm_provider_member_credential" USING btree ("org_membership_id","llm_provider_id");--> statement-breakpoint
CREATE INDEX "llm_provider_model_model_id" ON "llm_provider_model" USING btree ("model_id");--> statement-breakpoint
CREATE UNIQUE INDEX "llm_provider_model_provider_model" ON "llm_provider_model" USING btree ("llm_provider_id","model_id");--> statement-breakpoint
CREATE UNIQUE INDEX "llm_provider_org_external_key" ON "llm_provider" USING btree ("organization_id","external_key");--> statement-breakpoint
CREATE INDEX "llm_provider_organization_id" ON "llm_provider" USING btree ("organization_id");--> statement-breakpoint
CREATE INDEX "llm_provider_created_by_org_membership_id" ON "llm_provider" USING btree ("created_by_org_membership_id");--> statement-breakpoint
CREATE INDEX "llm_provider_source" ON "llm_provider" USING btree ("source");--> statement-breakpoint
CREATE INDEX "llm_provider_provider_id" ON "llm_provider" USING btree ("provider_id");--> statement-breakpoint
CREATE INDEX "config_object_access_grant_organization_id" ON "config_object_access_grant" USING btree ("organization_id");--> statement-breakpoint
CREATE INDEX "config_object_access_grant_org_membership_id" ON "config_object_access_grant" USING btree ("org_membership_id");--> statement-breakpoint
CREATE INDEX "config_object_access_grant_team_id" ON "config_object_access_grant" USING btree ("team_id");--> statement-breakpoint
CREATE INDEX "config_object_access_grant_org_wide" ON "config_object_access_grant" USING btree ("org_wide");--> statement-breakpoint
CREATE UNIQUE INDEX "config_object_access_grant_object_org_membership" ON "config_object_access_grant" USING btree ("config_object_id","org_membership_id");--> statement-breakpoint
CREATE UNIQUE INDEX "config_object_access_grant_object_team" ON "config_object_access_grant" USING btree ("config_object_id","team_id");--> statement-breakpoint
CREATE INDEX "config_object_organization_id" ON "config_object" USING btree ("organization_id");--> statement-breakpoint
CREATE UNIQUE INDEX "config_object_org_external_key" ON "config_object" USING btree ("organization_id","external_key");--> statement-breakpoint
CREATE INDEX "config_object_type" ON "config_object" USING btree ("object_type");--> statement-breakpoint
CREATE INDEX "config_object_source_mode" ON "config_object" USING btree ("source_mode");--> statement-breakpoint
CREATE INDEX "config_object_status" ON "config_object" USING btree ("status");--> statement-breakpoint
CREATE INDEX "config_object_created_by_org_membership_id" ON "config_object" USING btree ("created_by_org_membership_id");--> statement-breakpoint
CREATE INDEX "config_object_connector_instance_id" ON "config_object" USING btree ("connector_instance_id");--> statement-breakpoint
CREATE INDEX "config_object_current_relative_path" ON "config_object" USING btree ("current_relative_path");--> statement-breakpoint
CREATE INDEX "config_object_version_organization_id" ON "config_object_version" USING btree ("organization_id");--> statement-breakpoint
CREATE INDEX "config_object_version_created_by_org_membership_id" ON "config_object_version" USING btree ("created_by_org_membership_id");--> statement-breakpoint
CREATE INDEX "config_object_version_connector_sync_event_id" ON "config_object_version" USING btree ("connector_sync_event_id");--> statement-breakpoint
CREATE INDEX "config_object_version_source_revision_ref" ON "config_object_version" USING btree ("source_revision_ref");--> statement-breakpoint
CREATE INDEX "config_object_version_lookup_latest" ON "config_object_version" USING btree ("config_object_id","created_at","id");--> statement-breakpoint
CREATE INDEX "connector_account_created_by_org_membership_id" ON "connector_account" USING btree ("created_by_org_membership_id");--> statement-breakpoint
CREATE INDEX "connector_account_connector_type" ON "connector_account" USING btree ("connector_type");--> statement-breakpoint
CREATE INDEX "idx_connector_account_on_remote_id" ON "connector_account" USING btree ("remote_id");--> statement-breakpoint
CREATE INDEX "connector_account_status" ON "connector_account" USING btree ("status");--> statement-breakpoint
CREATE UNIQUE INDEX "connector_account_org_type_remote_id" ON "connector_account" USING btree ("organization_id","connector_type","remote_id");--> statement-breakpoint
CREATE INDEX "connector_instance_access_grant_organization_id" ON "connector_instance_access_grant" USING btree ("organization_id");--> statement-breakpoint
CREATE INDEX "connector_instance_access_grant_org_membership_id" ON "connector_instance_access_grant" USING btree ("org_membership_id");--> statement-breakpoint
CREATE INDEX "connector_instance_access_grant_team_id" ON "connector_instance_access_grant" USING btree ("team_id");--> statement-breakpoint
CREATE INDEX "connector_instance_access_grant_org_wide" ON "connector_instance_access_grant" USING btree ("org_wide");--> statement-breakpoint
CREATE UNIQUE INDEX "connector_instance_access_grant_instance_org_membership" ON "connector_instance_access_grant" USING btree ("connector_instance_id","org_membership_id");--> statement-breakpoint
CREATE UNIQUE INDEX "connector_instance_access_grant_instance_team" ON "connector_instance_access_grant" USING btree ("connector_instance_id","team_id");--> statement-breakpoint
CREATE INDEX "connector_instance_connector_account_id" ON "connector_instance" USING btree ("connector_account_id");--> statement-breakpoint
CREATE INDEX "connector_instance_created_by_org_membership_id" ON "connector_instance" USING btree ("created_by_org_membership_id");--> statement-breakpoint
CREATE INDEX "connector_instance_connector_type" ON "connector_instance" USING btree ("connector_type");--> statement-breakpoint
CREATE INDEX "connector_instance_status" ON "connector_instance" USING btree ("status");--> statement-breakpoint
CREATE UNIQUE INDEX "connector_instance_org_name" ON "connector_instance" USING btree ("organization_id","name");--> statement-breakpoint
CREATE INDEX "connector_mapping_organization_id" ON "connector_mapping" USING btree ("organization_id");--> statement-breakpoint
CREATE INDEX "connector_mapping_connector_instance_id" ON "connector_mapping" USING btree ("connector_instance_id");--> statement-breakpoint
CREATE INDEX "connector_mapping_object_type" ON "connector_mapping" USING btree ("object_type");--> statement-breakpoint
CREATE INDEX "connector_mapping_plugin_id" ON "connector_mapping" USING btree ("plugin_id");--> statement-breakpoint
CREATE UNIQUE INDEX "connector_mapping_target_selector_object_type" ON "connector_mapping" USING btree ("connector_target_id","selector","object_type");--> statement-breakpoint
CREATE INDEX "connector_source_binding_organization_id" ON "connector_source_binding" USING btree ("organization_id");--> statement-breakpoint
CREATE INDEX "connector_source_binding_connector_instance_id" ON "connector_source_binding" USING btree ("connector_instance_id");--> statement-breakpoint
CREATE INDEX "connector_source_binding_connector_target_id" ON "connector_source_binding" USING btree ("connector_target_id");--> statement-breakpoint
CREATE INDEX "connector_source_binding_connector_mapping_id" ON "connector_source_binding" USING btree ("connector_mapping_id");--> statement-breakpoint
CREATE INDEX "connector_source_binding_external_locator" ON "connector_source_binding" USING btree ("external_locator");--> statement-breakpoint
CREATE UNIQUE INDEX "connector_source_binding_config_object" ON "connector_source_binding" USING btree ("config_object_id");--> statement-breakpoint
CREATE INDEX "connector_source_tombstone_organization_id" ON "connector_source_tombstone" USING btree ("organization_id");--> statement-breakpoint
CREATE INDEX "connector_source_tombstone_connector_instance_id" ON "connector_source_tombstone" USING btree ("connector_instance_id");--> statement-breakpoint
CREATE INDEX "connector_source_tombstone_connector_target_id" ON "connector_source_tombstone" USING btree ("connector_target_id");--> statement-breakpoint
CREATE INDEX "connector_source_tombstone_connector_mapping_id" ON "connector_source_tombstone" USING btree ("connector_mapping_id");--> statement-breakpoint
CREATE INDEX "connector_source_tombstone_external_locator" ON "connector_source_tombstone" USING btree ("external_locator");--> statement-breakpoint
CREATE INDEX "connector_source_tombstone_former_config_object_id" ON "connector_source_tombstone" USING btree ("former_config_object_id");--> statement-breakpoint
CREATE INDEX "connector_sync_event_organization_id" ON "connector_sync_event" USING btree ("organization_id");--> statement-breakpoint
CREATE INDEX "connector_sync_event_connector_instance_id" ON "connector_sync_event" USING btree ("connector_instance_id");--> statement-breakpoint
CREATE INDEX "connector_sync_event_connector_target_id" ON "connector_sync_event" USING btree ("connector_target_id");--> statement-breakpoint
CREATE INDEX "connector_sync_event_target_status" ON "connector_sync_event" USING btree ("connector_target_id","status");--> statement-breakpoint
CREATE INDEX "connector_sync_event_event_type" ON "connector_sync_event" USING btree ("event_type");--> statement-breakpoint
CREATE INDEX "connector_sync_event_status" ON "connector_sync_event" USING btree ("status");--> statement-breakpoint
CREATE INDEX "connector_sync_event_status_next_attempt_at" ON "connector_sync_event" USING btree ("status","next_attempt_at");--> statement-breakpoint
CREATE INDEX "connector_sync_event_source_revision_ref" ON "connector_sync_event" USING btree ("source_revision_ref");--> statement-breakpoint
CREATE INDEX "connector_sync_event_external_event_ref" ON "connector_sync_event" USING btree ("external_event_ref");--> statement-breakpoint
CREATE INDEX "connector_target_reconcile_type_next_probe" ON "connector_target_reconcile" USING btree ("connector_type","next_probe_at","connector_target_id");--> statement-breakpoint
CREATE INDEX "connector_target_reconcile_type_status" ON "connector_target_reconcile" USING btree ("connector_type","status");--> statement-breakpoint
CREATE INDEX "connector_target_reconcile_organization_id" ON "connector_target_reconcile" USING btree ("organization_id");--> statement-breakpoint
CREATE INDEX "connector_target_organization_id" ON "connector_target" USING btree ("organization_id");--> statement-breakpoint
CREATE INDEX "connector_target_connector_type" ON "connector_target" USING btree ("connector_type");--> statement-breakpoint
CREATE INDEX "connector_target_type_created_id" ON "connector_target" USING btree ("connector_type","created_at","id");--> statement-breakpoint
CREATE INDEX "connector_target_target_kind" ON "connector_target" USING btree ("target_kind");--> statement-breakpoint
CREATE UNIQUE INDEX "connector_target_instance_remote_id" ON "connector_target" USING btree ("connector_instance_id","remote_id");--> statement-breakpoint
CREATE INDEX "marketplace_access_grant_organization_id" ON "marketplace_access_grant" USING btree ("organization_id");--> statement-breakpoint
CREATE INDEX "marketplace_access_grant_org_membership_id" ON "marketplace_access_grant" USING btree ("org_membership_id");--> statement-breakpoint
CREATE INDEX "marketplace_access_grant_team_id" ON "marketplace_access_grant" USING btree ("team_id");--> statement-breakpoint
CREATE INDEX "marketplace_access_grant_org_wide" ON "marketplace_access_grant" USING btree ("org_wide");--> statement-breakpoint
CREATE UNIQUE INDEX "marketplace_access_grant_marketplace_org_membership" ON "marketplace_access_grant" USING btree ("marketplace_id","org_membership_id");--> statement-breakpoint
CREATE UNIQUE INDEX "marketplace_access_grant_marketplace_team" ON "marketplace_access_grant" USING btree ("marketplace_id","team_id");--> statement-breakpoint
CREATE INDEX "marketplace_plugin_organization_id" ON "marketplace_plugin" USING btree ("organization_id");--> statement-breakpoint
CREATE INDEX "marketplace_plugin_plugin_id" ON "marketplace_plugin" USING btree ("plugin_id");--> statement-breakpoint
CREATE UNIQUE INDEX "marketplace_plugin_marketplace_plugin" ON "marketplace_plugin" USING btree ("marketplace_id","plugin_id");--> statement-breakpoint
CREATE UNIQUE INDEX "marketplace_org_external_key" ON "marketplace" USING btree ("organization_id","external_key");--> statement-breakpoint
CREATE INDEX "marketplace_organization_id" ON "marketplace" USING btree ("organization_id");--> statement-breakpoint
CREATE INDEX "marketplace_created_by_org_membership_id" ON "marketplace" USING btree ("created_by_org_membership_id");--> statement-breakpoint
CREATE INDEX "marketplace_status" ON "marketplace" USING btree ("status");--> statement-breakpoint
CREATE INDEX "marketplace_status_created_at" ON "marketplace" USING btree ("status","created_at","name");--> statement-breakpoint
CREATE INDEX "marketplace_name" ON "marketplace" USING btree ("name");--> statement-breakpoint
CREATE INDEX "plugin_access_grant_organization_id" ON "plugin_access_grant" USING btree ("organization_id");--> statement-breakpoint
CREATE INDEX "plugin_access_grant_org_membership_id" ON "plugin_access_grant" USING btree ("org_membership_id");--> statement-breakpoint
CREATE INDEX "plugin_access_grant_team_id" ON "plugin_access_grant" USING btree ("team_id");--> statement-breakpoint
CREATE INDEX "plugin_access_grant_org_wide" ON "plugin_access_grant" USING btree ("org_wide");--> statement-breakpoint
CREATE UNIQUE INDEX "plugin_access_grant_plugin_org_membership" ON "plugin_access_grant" USING btree ("plugin_id","org_membership_id");--> statement-breakpoint
CREATE UNIQUE INDEX "plugin_access_grant_plugin_team" ON "plugin_access_grant" USING btree ("plugin_id","team_id");--> statement-breakpoint
CREATE INDEX "plugin_config_object_organization_id" ON "plugin_config_object" USING btree ("organization_id");--> statement-breakpoint
CREATE INDEX "plugin_config_object_config_object_id" ON "plugin_config_object" USING btree ("config_object_id");--> statement-breakpoint
CREATE INDEX "plugin_config_object_connector_mapping_id" ON "plugin_config_object" USING btree ("connector_mapping_id");--> statement-breakpoint
CREATE UNIQUE INDEX "plugin_config_object_plugin_config_object" ON "plugin_config_object" USING btree ("plugin_id","config_object_id");--> statement-breakpoint
CREATE INDEX "plugin_organization_id" ON "plugin" USING btree ("organization_id");--> statement-breakpoint
CREATE UNIQUE INDEX "plugin_org_external_key" ON "plugin" USING btree ("organization_id","external_key");--> statement-breakpoint
CREATE INDEX "plugin_created_by_org_membership_id" ON "plugin" USING btree ("created_by_org_membership_id");--> statement-breakpoint
CREATE INDEX "plugin_status" ON "plugin" USING btree ("status");--> statement-breakpoint
CREATE INDEX "plugin_status_created_at" ON "plugin" USING btree ("status","created_at");--> statement-breakpoint
CREATE INDEX "plugin_name" ON "plugin" USING btree ("name");--> statement-breakpoint
CREATE INDEX "plugin_directory_page" ON "plugin" USING btree ("organization_id","status","updated_at","id");--> statement-breakpoint
CREATE INDEX "mcp_app_storage_organization_id" ON "mcp_app_storage" USING btree ("organization_id");--> statement-breakpoint
CREATE INDEX "mcp_registration_event_issuer_created" ON "mcp_registration_event" USING btree ("issuer","created_at");--> statement-breakpoint
CREATE INDEX "mcp_registration_event_created" ON "mcp_registration_event" USING btree ("created_at");--> statement-breakpoint
CREATE UNIQUE INDEX "mcp_registration_status_issuer" ON "mcp_registration_status" USING btree ("issuer");--> statement-breakpoint
CREATE INDEX "mcp_registration_status_status" ON "mcp_registration_status" USING btree ("status");--> statement-breakpoint
CREATE INDEX "mcp_event_receipt_subscription" ON "mcp_event_receipt" USING btree ("subscription_id");--> statement-breakpoint
CREATE INDEX "mcp_event_receipt_queue" ON "mcp_event_receipt" USING btree ("status","available_at");--> statement-breakpoint
CREATE INDEX "mcp_event_receipt_outcomes" ON "mcp_event_receipt" USING btree ("created_at","organization_id");--> statement-breakpoint
CREATE INDEX "mcp_event_subscription_thread" ON "mcp_event_subscription" USING btree ("organization_id","member_id","session_id");--> statement-breakpoint
CREATE INDEX "mcp_event_subscription_expiry" ON "mcp_event_subscription" USING btree ("status","expires_at");--> statement-breakpoint
CREATE INDEX "mcp_event_turn_expiry" ON "mcp_event_turn" USING btree ("expires_at");--> statement-breakpoint
CREATE INDEX "mcp_event_turn_resume_grant" ON "mcp_event_turn" USING btree ("resume_grant_id");--> statement-breakpoint
CREATE INDEX "mcp_native_delivery_queue" ON "mcp_native_delivery" USING btree ("status","available_at");--> statement-breakpoint
CREATE INDEX "mcp_native_delivery_subscription" ON "mcp_native_delivery" USING btree ("subscription_id");--> statement-breakpoint
CREATE INDEX "mcp_native_delivery_outcomes" ON "mcp_native_delivery" USING btree ("created_at","organization_id");--> statement-breakpoint
CREATE UNIQUE INDEX "mcp_native_subscription_identity" ON "mcp_native_subscription" USING btree ("identity");--> statement-breakpoint
CREATE INDEX "mcp_native_subscription_queue" ON "mcp_native_subscription" USING btree ("status","available_at");--> statement-breakpoint
CREATE UNIQUE INDEX "public_mcp_app_name_config_object_id" ON "public_mcp_app_name" USING btree ("config_object_id");--> statement-breakpoint
CREATE INDEX "public_mcp_app_name_organization_id" ON "public_mcp_app_name" USING btree ("organization_id");--> statement-breakpoint
CREATE INDEX "remote_mcp_app_organization_id" ON "remote_mcp_app" USING btree ("organization_id");--> statement-breakpoint
CREATE UNIQUE INDEX "remote_mcp_app_plugin_id" ON "remote_mcp_app" USING btree ("plugin_id");--> statement-breakpoint
CREATE INDEX "remote_mcp_app_active_version_id" ON "remote_mcp_app" USING btree ("active_version_id");--> statement-breakpoint
CREATE INDEX "remote_mcp_app_status" ON "remote_mcp_app" USING btree ("status");--> statement-breakpoint
CREATE INDEX "audit_resource_lookup" ON "audit_event_resource" USING btree ("organization_id","resource_type","resource_id","operation_id");--> statement-breakpoint
CREATE INDEX "audit_resource_event" ON "audit_event_resource" USING btree ("organization_id","event_id");--> statement-breakpoint
CREATE INDEX "audit_resource_operation" ON "audit_event_resource" USING btree ("organization_id","operation_id");--> statement-breakpoint
CREATE UNIQUE INDEX "audit_operation_binding" ON "audit_operation" USING btree ("organization_id","binding_key");--> statement-breakpoint
CREATE INDEX "audit_operation_org_time" ON "audit_operation" USING btree ("organization_id","first_recorded_at","id");--> statement-breakpoint
CREATE INDEX "audit_operation_retention" ON "audit_operation" USING btree ("organization_id","retention_state","first_recorded_at","id");--> statement-breakpoint
CREATE INDEX "audit_operation_usage" ON "audit_operation" USING btree ("organization_id","retention_state","event_count","logical_bytes");--> statement-breakpoint
CREATE UNIQUE INDEX "audit_usage_operation_transition" ON "audit_usage_fact" USING btree ("organization_id","operation_id","delta");--> statement-breakpoint
CREATE INDEX "audit_usage_org_time" ON "audit_usage_fact" USING btree ("organization_id","effective_at","id");--> statement-breakpoint
CREATE INDEX "platform_audit_event_time" ON "platform_audit_event" USING btree ("occurred_at","id");--> statement-breakpoint
CREATE INDEX "platform_audit_event_actor_time" ON "platform_audit_event" USING btree ("actor_id","occurred_at");--> statement-breakpoint
CREATE INDEX "artifact_view_revision_view_created" ON "artifact_view_revision" USING btree ("artifact_view_id","created_at");--> statement-breakpoint
CREATE INDEX "artifact_view_revision_org_status" ON "artifact_view_revision" USING btree ("organization_id","build_status");--> statement-breakpoint
CREATE INDEX "artifact_view_org_script" ON "artifact_view" USING btree ("organization_id","config_object_id");--> statement-breakpoint
CREATE INDEX "artifact_view_org_owner" ON "artifact_view" USING btree ("organization_id","owner_member_id");--> statement-breakpoint
CREATE INDEX "artifact_view_active_revision" ON "artifact_view" USING btree ("active_revision_id");--> statement-breakpoint
CREATE UNIQUE INDEX "config_apply_run_attempt" ON "config_apply_run" USING btree ("change_request_id","attempt");--> statement-breakpoint
CREATE INDEX "config_apply_run_org_request" ON "config_apply_run" USING btree ("organization_id","change_request_id");--> statement-breakpoint
CREATE UNIQUE INDEX "config_blob_alias_source" ON "config_blob_alias" USING btree ("organization_id","area","source_instance_id","source_id");--> statement-breakpoint
CREATE INDEX "config_blob_export_org_base" ON "config_blob_export" USING btree ("organization_id","base_hash");--> statement-breakpoint
CREATE INDEX "config_change_request_org_status" ON "config_change_request" USING btree ("organization_id","status");--> statement-breakpoint
CREATE INDEX "config_change_request_queue" ON "config_change_request" USING btree ("status","available_at");--> statement-breakpoint
CREATE UNIQUE INDEX "managed_deployment_event_run_sequence" ON "managed_deployment_event" USING btree ("run_id","sequence");--> statement-breakpoint
CREATE INDEX "managed_deployment_run_deployment" ON "managed_deployment_run" USING btree ("deployment_id");--> statement-breakpoint
CREATE INDEX "managed_deployment_org" ON "managed_deployment" USING btree ("org_id");--> statement-breakpoint
CREATE INDEX "managed_installer_change_created" ON "managed_installer_change" USING btree ("created_at");--> statement-breakpoint
CREATE INDEX "managed_installer_validation_expiry" ON "managed_installer_validation" USING btree ("expires_at");--> statement-breakpoint
CREATE INDEX "slack_assistant_desktop_handoff_queue" ON "slack_assistant_desktop_handoff" USING btree ("posted_outcome","available_at");--> statement-breakpoint
CREATE INDEX "slack_assistant_event_queue" ON "slack_assistant_event" USING btree ("status","available_at");--> statement-breakpoint
CREATE INDEX "slack_assistant_event_actor" ON "slack_assistant_event" USING btree ("connection_id","slack_user_id","created_at");--> statement-breakpoint
CREATE UNIQUE INDEX "slack_assistant_identity_actor" ON "slack_assistant_identity" USING btree ("connection_id","team_id","slack_user_id");--> statement-breakpoint
CREATE UNIQUE INDEX "slack_assistant_identity_member" ON "slack_assistant_identity" USING btree ("connection_id","member_id");--> statement-breakpoint
CREATE UNIQUE INDEX "slack_assistant_team" ON "slack_assistant_installation" USING btree ("team_id");--> statement-breakpoint
CREATE INDEX "slack_assistant_oauth_expiry" ON "slack_assistant_oauth_state" USING btree ("expires_at");--> statement-breakpoint
CREATE INDEX "slack_assistant_run_token_expiry" ON "slack_assistant_run_token" USING btree ("expires_at");--> statement-breakpoint
CREATE INDEX "slack_assistant_thread_member" ON "slack_assistant_thread" USING btree ("connection_id","member_id");--> statement-breakpoint
CREATE UNIQUE INDEX "harness_feedback_group_org_fingerprint" ON "harness_feedback_group" USING btree ("organization_id","fingerprint");--> statement-breakpoint
CREATE INDEX "harness_feedback_group_org_seen" ON "harness_feedback_group" USING btree ("organization_id","last_seen_at");--> statement-breakpoint
CREATE INDEX "harness_feedback_group_notify_due" ON "harness_feedback_group" USING btree ("notify_state","notify_lease_expires_at");--> statement-breakpoint
CREATE INDEX "harness_feedback_report_due" ON "harness_feedback_report" USING btree ("state","next_attempt_at","lease_expires_at");--> statement-breakpoint
CREATE INDEX "harness_feedback_report_org_created" ON "harness_feedback_report" USING btree ("organization_id","group_id","created_at");--> statement-breakpoint
CREATE INDEX "harness_feedback_report_member_created" ON "harness_feedback_report" USING btree ("organization_id","member_id","created_at");--> statement-breakpoint
CREATE UNIQUE INDEX "support_triage_plain_thread" ON "support_triage_thread" USING btree ("plain_thread_id");--> statement-breakpoint
CREATE INDEX "support_triage_due" ON "support_triage_thread" USING btree ("workspace_id","status","next_attempt_at","lease_expires_at");--> statement-breakpoint
CREATE INDEX "support_triage_created" ON "support_triage_thread" USING btree ("created_at","id");--> statement-breakpoint
CREATE INDEX "support_triage_category_created" ON "support_triage_thread" USING btree ("category","created_at","id");--> statement-breakpoint
CREATE UNIQUE INDEX "account_follow_up_action_request" ON "account_follow_up_action" USING btree ("organization_id","request_id");--> statement-breakpoint
CREATE INDEX "account_follow_up_action_org_time" ON "account_follow_up_action" USING btree ("organization_id","occurred_at");--> statement-breakpoint
CREATE INDEX "account_follow_up_action_time" ON "account_follow_up_action" USING btree ("occurred_at");--> statement-breakpoint
CREATE INDEX "account_follow_up_due" ON "account_follow_up" USING btree ("stage","next_follow_up_at");--> statement-breakpoint
CREATE UNIQUE INDEX "feature_intro_state_member_key" ON "feature_intro_state" USING btree ("organization_id","member_id","intro_key");--> statement-breakpoint
CREATE INDEX "feature_intro_state_member" ON "feature_intro_state" USING btree ("organization_id","member_id");--> statement-breakpoint
CREATE UNIQUE INDEX "desktop_startup_report_org_attempt" ON "desktop_startup_report" USING btree ("organization_id","attempt_id");--> statement-breakpoint
CREATE INDEX "desktop_startup_report_org_observed" ON "desktop_startup_report" USING btree ("organization_id","observed_at");--> statement-breakpoint
CREATE INDEX "lifecycle_email_recipient" ON "lifecycle_email" USING btree ("recipient");