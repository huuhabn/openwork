CREATE TABLE "admin_metric_refresh_lease" (
	"metric_key" varchar(64) PRIMARY KEY NOT NULL,
	"owner" varchar(64),
	"lease_until" timestamp (3),
	"requested_at" timestamp (3)
);
--> statement-breakpoint
CREATE TABLE "admin_metric_snapshot" (
	"metric_key" varchar(64) NOT NULL,
	"range_key" varchar(16) NOT NULL,
	"payload" json,
	"computed_at" timestamp (3),
	"duration_ms" integer,
	"error" varchar(500),
	"attempted_at" timestamp (3) DEFAULT now() NOT NULL,
	CONSTRAINT "admin_metric_snapshot_metric_range" PRIMARY KEY("metric_key","range_key")
);
--> statement-breakpoint
CREATE TABLE "agent_permission_policy" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"organization_id" varchar(64) NOT NULL,
	"team_id" varchar(64),
	"scope_key" varchar(64) NOT NULL,
	"updated_by_org_member_id" varchar(64),
	"created_at" timestamp (3) DEFAULT now() NOT NULL,
	"updated_at" timestamp (3) DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "agent_permission_setting" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"organization_id" varchar(64) NOT NULL,
	"policy_id" varchar(64) NOT NULL,
	"permission_key" varchar(64) NOT NULL,
	"decision" text,
	"allow_patterns" json DEFAULT (json_array()) NOT NULL,
	"block_patterns" json DEFAULT (json_array()) NOT NULL,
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
CREATE TABLE "workbot_team_setting" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"organization_id" varchar(64) NOT NULL,
	"team_id" varchar(64) NOT NULL,
	"settings" json NOT NULL,
	"updated_by_org_member_id" varchar(64),
	"created_at" timestamp (3) DEFAULT now() NOT NULL,
	"updated_at" timestamp (3) DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "workbot_usage_day" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"organization_id" varchar(64) NOT NULL,
	"day_start" timestamp (3) NOT NULL,
	"org_membership_id" varchar(64) NOT NULL,
	"surface" varchar(32) NOT NULL,
	"model" varchar(255) DEFAULT '' NOT NULL,
	"request_count" integer DEFAULT 0 NOT NULL,
	"unpriced_request_count" integer DEFAULT 0 NOT NULL,
	"input_tokens" bigint DEFAULT 0 NOT NULL,
	"output_tokens" bigint DEFAULT 0 NOT NULL,
	"cache_read_tokens" bigint DEFAULT 0 NOT NULL,
	"cost_micro_usd" bigint DEFAULT 0 NOT NULL,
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
CREATE TABLE "account" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"user_id" varchar(64) NOT NULL,
	"account_id" text NOT NULL,
	"provider_id" text NOT NULL,
	"access_token" text,
	"refresh_token" text,
	"access_token_expires_at" timestamp (3),
	"refresh_token_expires_at" timestamp (3),
	"scope" text,
	"id_token" text,
	"password" text,
	"created_at" timestamp (3) DEFAULT now() NOT NULL,
	"updated_at" timestamp (3) DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "apikey" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"config_id" varchar(255) DEFAULT 'default' NOT NULL,
	"name" varchar(255),
	"start" varchar(32),
	"prefix" varchar(255),
	"key" varchar(255) NOT NULL,
	"reference_id" varchar(64) NOT NULL,
	"refill_interval" bigint,
	"refill_amount" integer,
	"last_refill_at" timestamp (3),
	"enabled" boolean DEFAULT true NOT NULL,
	"rate_limit_enabled" boolean DEFAULT true NOT NULL,
	"rate_limit_time_window" bigint,
	"rate_limit_max" integer,
	"request_count" integer DEFAULT 0,
	"remaining" integer,
	"last_request" timestamp (3),
	"expires_at" timestamp (3),
	"created_at" timestamp (3) DEFAULT now() NOT NULL,
	"updated_at" timestamp (3) DEFAULT now() NOT NULL,
	"permissions" text,
	"metadata" text
);
--> statement-breakpoint
CREATE TABLE "jwks" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"public_key" text NOT NULL,
	"private_key" text NOT NULL,
	"created_at" timestamp (3) DEFAULT now() NOT NULL,
	"expires_at" timestamp (3),
	"alg" varchar(32),
	"crv" varchar(32)
);
--> statement-breakpoint
CREATE TABLE "session" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"user_id" varchar(64) NOT NULL,
	"active_organization_id" varchar(64),
	"active_team_id" varchar(64),
	"token" varchar(255) NOT NULL,
	"expires_at" timestamp (3) NOT NULL,
	"ip_address" text,
	"user_agent" text,
	"created_at" timestamp (3) DEFAULT now() NOT NULL,
	"updated_at" timestamp (3) DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "user" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"name" varchar(255) NOT NULL,
	"email" varchar(255) NOT NULL,
	"email_verified" boolean DEFAULT false NOT NULL,
	"image" text,
	"created_at" timestamp (3) DEFAULT now() NOT NULL,
	"updated_at" timestamp (3) DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "verification" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"identifier" varchar(255) NOT NULL,
	"value" text NOT NULL,
	"expires_at" timestamp (3) NOT NULL,
	"created_at" timestamp (3) DEFAULT now() NOT NULL,
	"updated_at" timestamp (3) DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "deviceCode" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"device_code" varchar(128) NOT NULL,
	"sso_provider_id" varchar(255),
	"sso_authenticated_at" timestamp (3),
	"user_code" varchar(32) NOT NULL,
	"user_id" varchar(64),
	"organization_id" varchar(64),
	"expires_at" timestamp (3) NOT NULL,
	"status" varchar(32) NOT NULL,
	"last_polled_at" timestamp (3),
	"polling_interval" integer,
	"client_id" varchar(255),
	"scope" text,
	"created_at" timestamp (3) DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "external_identity" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"organization_id" varchar(64) NOT NULL,
	"user_id" varchar(64) NOT NULL,
	"source" varchar(32) NOT NULL,
	"scim_provider_id" varchar(255),
	"sso_provider_id" varchar(255),
	"remote_id" varchar(191),
	"external_id" varchar(191),
	"user_name" varchar(191),
	"email" varchar(191),
	"display_name" varchar(191),
	"name_json" json,
	"emails_json" json,
	"attributes_json" json,
	"active" boolean DEFAULT true NOT NULL,
	"last_scim_sync_at" timestamp (3),
	"last_sso_login_at" timestamp (3),
	"created_at" timestamp (3) DEFAULT now() NOT NULL,
	"updated_at" timestamp (3) DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "oauthAccessToken" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"token" text NOT NULL,
	"client_id" varchar(255) NOT NULL,
	"session_id" varchar(64),
	"user_id" varchar(64),
	"reference_id" varchar(64),
	"refresh_id" varchar(64),
	"expires_at" timestamp (3) NOT NULL,
	"created_at" timestamp (3) DEFAULT now() NOT NULL,
	"scopes" text NOT NULL,
	"authorization_code_id" varchar(64),
	"resources" text,
	"requested_user_info_claims" text,
	"revoked" timestamp (3),
	"confirmation" text
);
--> statement-breakpoint
CREATE TABLE "oauthClientAssertion" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"expires_at" timestamp (3) NOT NULL
);
--> statement-breakpoint
CREATE TABLE "oauthClientResource" (
	"id" varchar(512) PRIMARY KEY NOT NULL,
	"client_id" varchar(255) NOT NULL,
	"resource_id" varchar(255) NOT NULL,
	"metadata" text,
	"created_at" timestamp (3) DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "oauthClient" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"client_id" varchar(255) NOT NULL,
	"client_secret" text,
	"client_discovery_id" varchar(64),
	"disabled" boolean DEFAULT false,
	"skip_consent" boolean,
	"enable_end_session" boolean,
	"subject_type" varchar(64),
	"scopes" text,
	"client_credentials_scopes" text,
	"user_id" varchar(64),
	"created_at" timestamp (3) DEFAULT now() NOT NULL,
	"updated_at" timestamp (3) DEFAULT now() NOT NULL,
	"name" varchar(255),
	"uri" text,
	"icon" text,
	"contacts" text,
	"tos" text,
	"policy" text,
	"software_id" varchar(255),
	"software_version" varchar(255),
	"software_statement" text,
	"redirect_uris" text NOT NULL,
	"post_logout_redirect_uris" text,
	"token_endpoint_auth_method" varchar(128),
	"grant_types" text,
	"response_types" text,
	"application_type" varchar(32),
	"public" boolean,
	"type" varchar(64),
	"require_pkce" boolean,
	"reference_id" varchar(64),
	"metadata" text,
	"backchannel_logout_uri" text,
	"backchannel_logout_session_required" boolean,
	"jwks" text,
	"jwks_uri" text,
	"dpop_bound_access_tokens" boolean
);
--> statement-breakpoint
CREATE TABLE "oauthConsent" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"client_id" varchar(255) NOT NULL,
	"user_id" varchar(64),
	"reference_id" varchar(64),
	"scopes" text NOT NULL,
	"resources" text,
	"requested_user_info_claims" text,
	"created_at" timestamp (3) DEFAULT now() NOT NULL,
	"updated_at" timestamp (3) DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "oauthRefreshToken" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"token" text NOT NULL,
	"client_id" varchar(255) NOT NULL,
	"session_id" varchar(64),
	"user_id" varchar(64) NOT NULL,
	"reference_id" varchar(64),
	"expires_at" timestamp (3) NOT NULL,
	"created_at" timestamp (3) DEFAULT now() NOT NULL,
	"revoked" timestamp (3),
	"auth_time" timestamp (3),
	"scopes" text NOT NULL,
	"authorization_code_id" varchar(64),
	"resources" text,
	"requested_user_info_claims" text,
	"rotated_at" timestamp (3),
	"rotation_replay_response" text,
	"rotation_replay_expires_at" timestamp (3),
	"confirmation" text
);
--> statement-breakpoint
CREATE TABLE "oauthResource" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"identifier" varchar(255) NOT NULL,
	"name" varchar(255) NOT NULL,
	"access_token_ttl" integer,
	"refresh_token_ttl" integer,
	"signing_algorithm" varchar(64),
	"signing_key_id" varchar(255),
	"allowed_scopes" text,
	"custom_claims" text,
	"dpop_bound_access_tokens_required" boolean,
	"disabled" boolean,
	"policy_version" integer,
	"metadata" text,
	"created_at" timestamp (3) DEFAULT now() NOT NULL,
	"updated_at" timestamp (3) DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "scim_provider" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"provider_id" varchar(255) NOT NULL,
	"scim_token" text NOT NULL,
	"organization_id" varchar(64) NOT NULL,
	"user_id" varchar(64),
	"group_mapping_mode" varchar(32) DEFAULT 'metadata_only' NOT NULL,
	"created_at" timestamp (3) DEFAULT now() NOT NULL,
	"updated_at" timestamp (3) DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "scim_sync_event" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"organization_id" varchar(64) NOT NULL,
	"provider_id" varchar(255) NOT NULL,
	"user_id" varchar(64),
	"action" varchar(64) NOT NULL,
	"status" varchar(32) DEFAULT 'pending' NOT NULL,
	"attempts" integer DEFAULT 0 NOT NULL,
	"last_error" text,
	"payload_json" json,
	"next_retry_at" timestamp (3),
	"resolved_at" timestamp (3),
	"created_at" timestamp (3) DEFAULT now() NOT NULL,
	"updated_at" timestamp (3) DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "session_sso_authentication" (
	"session_id" varchar(64) PRIMARY KEY NOT NULL,
	"user_id" varchar(64) NOT NULL,
	"organization_id" varchar(64) NOT NULL,
	"sso_provider_id" varchar(255) NOT NULL,
	"created_at" timestamp (3) DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "session_sso_proof" (
	"session_id" varchar(64) NOT NULL,
	"organization_id" varchar(64) NOT NULL,
	"user_id" varchar(64) NOT NULL,
	"sso_provider_id" varchar(255) NOT NULL,
	"authenticated_at" timestamp (3) NOT NULL,
	"created_at" timestamp (3) DEFAULT now() NOT NULL,
	CONSTRAINT "session_sso_proof_pk" PRIMARY KEY("session_id","organization_id")
);
--> statement-breakpoint
CREATE TABLE "sso_connection" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"organization_id" varchar(64) NOT NULL,
	"provider_id" varchar(255) NOT NULL,
	"name" varchar(120),
	"kind" varchar(16) NOT NULL,
	"issuer" varchar(2048) NOT NULL,
	"domain" varchar(255) NOT NULL,
	"status" varchar(32) DEFAULT 'disabled' NOT NULL,
	"sign_in_path" varchar(2048) NOT NULL,
	"config_revision" varchar(64) DEFAULT '' NOT NULL,
	"test_status" varchar(32) DEFAULT 'untested' NOT NULL,
	"last_tested_at" timestamp (3),
	"last_tested_revision" varchar(64),
	"last_error" text,
	"domain_verification_token" varchar(255),
	"active_test_intent_id" varchar(64),
	"active_test_user_id" varchar(64),
	"active_test_provider_id" varchar(255),
	"active_test_config_revision" varchar(64),
	"active_test_expires_at" timestamp (3),
	"active_test_started_at" timestamp (3),
	"created_at" timestamp (3) DEFAULT now() NOT NULL,
	"updated_at" timestamp (3) DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "sso_provider" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"issuer" varchar(2048) NOT NULL,
	"domain" varchar(255) NOT NULL,
	"oidc_config" text,
	"saml_config" text,
	"user_id" varchar(64) NOT NULL,
	"provider_id" varchar(255) NOT NULL,
	"organization_id" varchar(64) NOT NULL,
	"domain_verified" boolean DEFAULT false NOT NULL,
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
CREATE TABLE "capability_usage_rollups" (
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
CREATE TABLE "desktop_policy_member" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"organization_id" varchar(64) NOT NULL,
	"desktop_policy_id" varchar(64) NOT NULL,
	"org_member_id" varchar(64),
	"team_id" varchar(64),
	"role" varchar(64),
	"created_at" timestamp (3) DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "desktop_policy" (
	"external_key" varchar(128),
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"organization_id" varchar(64) NOT NULL,
	"policy_name" varchar(255) NOT NULL,
	"is_default" boolean,
	"is_enabled" boolean DEFAULT true NOT NULL,
	"priority" integer DEFAULT 0 NOT NULL,
	"policy" json DEFAULT (json_object()) NOT NULL,
	"created_by_org_member_id" varchar(64) NOT NULL,
	"created_at" timestamp (3) DEFAULT now() NOT NULL,
	"updated_at" timestamp (3) DEFAULT now() NOT NULL,
	"deleted_at" timestamp (3)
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
CREATE TABLE "organization_diagnostic_credential" (
	"organization_id" varchar(64) PRIMARY KEY NOT NULL,
	"bearer_token" text NOT NULL,
	"updated_at" timestamp (3) DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "anonymous_inference_identities" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"first_seen_at" timestamp (3) NOT NULL,
	"last_seen_at" timestamp (3) NOT NULL,
	"active_ms" bigint DEFAULT 0 NOT NULL
);
--> statement-breakpoint
CREATE TABLE "anonymous_inference_rate_buckets" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"used_amount" integer DEFAULT 0 NOT NULL,
	"expires_at" timestamp (3) NOT NULL
);
--> statement-breakpoint
CREATE TABLE "anonymous_inference_usage_buckets" (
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
CREATE TABLE "desktop_free_proof_nonces" (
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
CREATE TABLE "gateway_request_logs" (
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
CREATE TABLE "gateway_usage_rollups" (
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
CREATE TABLE "inference_free_usage_buckets" (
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
CREATE TABLE "inference_keys" (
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
CREATE TABLE "inference_org_limit_policies" (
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
CREATE TABLE "inference_org_upstream_provider_keys" (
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
CREATE TABLE "inference_org_usage_buckets" (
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
CREATE TABLE "inference_usage_ledger_bucket_charges" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"ledger_entry_id" varchar(64) NOT NULL,
	"bucket_id" varchar(64) NOT NULL,
	"amount" bigint NOT NULL,
	"created_at" timestamp (3) DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "inference_usage_ledger_entries" (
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
CREATE TABLE "free_auto_limit_events" (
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
CREATE TABLE "free_auto_purchases" (
	"subscription_id" varchar(255) PRIMARY KEY NOT NULL,
	"user_id" varchar(64) NOT NULL,
	"organization_id" varchar(64) NOT NULL,
	"type" text NOT NULL,
	"started_at" timestamp (3) NOT NULL,
	"paid_at" timestamp (3) NOT NULL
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
CREATE TABLE "gateway_api_keys" (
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
CREATE TABLE "gateway_credential_sets" (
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
CREATE TABLE "gateway_keys" (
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
CREATE TABLE "gateway_litellm_issued_keys" (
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
CREATE TABLE "gateway_model_group_models" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"model_group_id" varchar(64) NOT NULL,
	"gateway_provider_model_id" varchar(64) NOT NULL,
	"created_at" timestamp (3) DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "gateway_model_groups" (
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
CREATE TABLE "gateway_provider_credentials" (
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
CREATE TABLE "gateway_provider_models" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"gateway_provider_id" varchar(64) NOT NULL,
	"model_id" varchar(255) NOT NULL,
	"name" varchar(255) NOT NULL,
	"model_config" json NOT NULL,
	"created_at" timestamp (3) DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "gateway_provider_oauth_states" (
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
CREATE TABLE "gateway_providers" (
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
CREATE TABLE "gateway_truefoundry_users" (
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
CREATE TABLE "desktop_connect_grant" (
	"code_hash" varchar(64) PRIMARY KEY NOT NULL,
	"install_link_id" varchar(64) NOT NULL,
	"claims" json NOT NULL,
	"expires_at" timestamp (3) NOT NULL,
	"consumed_at" timestamp (3),
	"consumed_nonce" varchar(64),
	"created_at" timestamp (3) DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "desktop_handoff_grant" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"user_id" varchar(64) NOT NULL,
	"session_id" varchar(64),
	"organization_id" varchar(64),
	"session_token" text,
	"expires_at" timestamp (3) NOT NULL,
	"consumed_at" timestamp (3),
	"created_at" timestamp (3) DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "install_link" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"organization_id" varchar(64) NOT NULL,
	"token_hash" varchar(128) NOT NULL,
	"created_by_user_id" varchar(64) NOT NULL,
	"created_at" timestamp (3) DEFAULT now() NOT NULL,
	"revoked_at" timestamp (3),
	"expires_at" timestamp (3)
);
--> statement-breakpoint
CREATE TABLE "invitation" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"organization_id" varchar(64) NOT NULL,
	"email" varchar(255) NOT NULL,
	"role" varchar(255) NOT NULL,
	"status" varchar(32) DEFAULT 'pending' NOT NULL,
	"team_id" varchar(64),
	"inviter_id" varchar(64) NOT NULL,
	"org_member_id" varchar(64),
	"invite_token" varchar(64),
	"expires_at" timestamp (3) NOT NULL,
	"created_at" timestamp (3) DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "member" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"organization_id" varchar(64) NOT NULL,
	"user_id" varchar(64),
	"invite_id" varchar(64),
	"invited_by_org_member" varchar(64),
	"role" varchar(255) DEFAULT 'member' NOT NULL,
	"joined_at" timestamp (3) DEFAULT now(),
	"removed_at" timestamp (3),
	"removed_by_org_member" varchar(64),
	"is_setup_agent" boolean DEFAULT false NOT NULL,
	"openwork_web" boolean DEFAULT true NOT NULL,
	"created_at" timestamp (3) DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "organization_brand_asset" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"organization_id" varchar(64) NOT NULL,
	"kind" varchar(16) NOT NULL,
	"version" varchar(64) NOT NULL,
	"extension" varchar(3) NOT NULL,
	"bytes" "bytea" NOT NULL,
	"created_at" timestamp (3) DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "organization_role" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"organization_id" varchar(64) NOT NULL,
	"role" varchar(255) NOT NULL,
	"permission" text NOT NULL,
	"created_at" timestamp (3) DEFAULT now() NOT NULL,
	"updated_at" timestamp (3) DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "organization" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"name" varchar(255) NOT NULL,
	"slug" varchar(255) NOT NULL,
	"logo" varchar(2048),
	"allowed_email_domains" json,
	"desktop_app_restrictions" json DEFAULT (json_object()) NOT NULL,
	"metadata" json,
	"team_membership_revision" varchar(36) DEFAULT '' NOT NULL,
	"created_at" timestamp (3) DEFAULT now() NOT NULL,
	"updated_at" timestamp (3) DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "workspace_bootstrap" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"organization_id" varchar(64) NOT NULL,
	"setup_member_id" varchar(64) NOT NULL,
	"device_public_key" text,
	"device_key_fingerprint" varchar(128),
	"status" varchar(32) DEFAULT 'provisional' NOT NULL,
	"expires_at" timestamp (3) NOT NULL,
	"claimed_at" timestamp (3),
	"created_at" timestamp (3) DEFAULT now() NOT NULL,
	"agent_user_id" varchar(64),
	"assertion_jti" varchar(64),
	"credentials_revoked_at" timestamp (3),
	"owner_email" varchar(255),
	"teammate_emails" json
);
--> statement-breakpoint
CREATE TABLE "workspace_claim_code" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"bootstrap_id" varchar(64) NOT NULL,
	"organization_id" varchar(64) NOT NULL,
	"user_code_hash" varchar(128) NOT NULL,
	"state" varchar(32) DEFAULT 'pending' NOT NULL,
	"expires_at" timestamp (3) NOT NULL,
	"claimed_by_user_id" varchar(64),
	"accepted_at" timestamp (3),
	"reconciled_at" timestamp (3),
	"created_at" timestamp (3) DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "workspace_claim" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"bootstrap_id" varchar(64) NOT NULL,
	"organization_id" varchar(64) NOT NULL,
	"token_hash" varchar(128) NOT NULL,
	"role" varchar(255) NOT NULL,
	"status" varchar(32) DEFAULT 'pending' NOT NULL,
	"expires_at" timestamp (3) NOT NULL,
	"claimed_by_user_id" varchar(64),
	"claimed_at" timestamp (3),
	"created_at" timestamp (3) DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "feature_change" (
	"id" bigserial PRIMARY KEY NOT NULL,
	"feature_key" varchar(64) NOT NULL,
	"scope" text NOT NULL,
	"organization_id" varchar(64),
	"member_id" varchar(64),
	"action" text NOT NULL,
	"changed_by_user_id" varchar(64),
	"created_at" timestamp (3) DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "feature_rollout" (
	"feature_key" varchar(64) PRIMARY KEY NOT NULL,
	"enabled" boolean NOT NULL,
	"killed" boolean DEFAULT false NOT NULL,
	"updated_by_user_id" varchar(64),
	"created_at" timestamp (3) DEFAULT now() NOT NULL,
	"updated_at" timestamp (3) DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "feature_usage" (
	"member_id" varchar(64) NOT NULL,
	"feature_key" varchar(64) NOT NULL,
	"organization_id" varchar(64) NOT NULL,
	"first_used_at" timestamp (3) DEFAULT now() NOT NULL,
	"days_used" integer DEFAULT 1 NOT NULL,
	"last_used_at" timestamp (3) DEFAULT now() NOT NULL,
	"last_used_day" date NOT NULL,
	CONSTRAINT "feature_usage_pk" PRIMARY KEY("member_id","feature_key")
);
--> statement-breakpoint
CREATE TABLE "member_feature" (
	"member_id" varchar(64) NOT NULL,
	"feature_key" varchar(64) NOT NULL,
	"enabled" boolean NOT NULL,
	"set_by_user_id" varchar(64),
	"created_at" timestamp (3) DEFAULT now() NOT NULL,
	"updated_at" timestamp (3) DEFAULT now() NOT NULL,
	CONSTRAINT "member_feature_pk" PRIMARY KEY("member_id","feature_key")
);
--> statement-breakpoint
CREATE TABLE "organization_feature" (
	"organization_id" varchar(64) NOT NULL,
	"feature_key" varchar(64) NOT NULL,
	"enabled" boolean NOT NULL,
	"source" varchar(16) NOT NULL,
	"set_by_user_id" varchar(64),
	"created_at" timestamp (3) DEFAULT now() NOT NULL,
	"updated_at" timestamp (3) DEFAULT now() NOT NULL,
	CONSTRAINT "organization_feature_pk" PRIMARY KEY("organization_id","feature_key")
);
--> statement-breakpoint
CREATE TABLE "organization_benefit_setting" (
	"organization_id" varchar(64) NOT NULL,
	"feature" text NOT NULL,
	"setting" text NOT NULL,
	"updated_by_user_id" varchar(64) NOT NULL,
	"updated_at" timestamp (3) DEFAULT now() NOT NULL,
	CONSTRAINT "organization_benefit_setting_organization_id_feature_pk" PRIMARY KEY("organization_id","feature")
);
--> statement-breakpoint
CREATE TABLE "organization_grant" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"organization_id" varchar(64) NOT NULL,
	"request_id" varchar(36) NOT NULL,
	"feature" text NOT NULL,
	"kind" text NOT NULL,
	"amount" bigint,
	"used_amount" bigint DEFAULT 0 NOT NULL,
	"starts_at" timestamp (3) NOT NULL,
	"expires_at" timestamp (3),
	"reason" varchar(500) NOT NULL,
	"created_by_user_id" varchar(64) NOT NULL,
	"created_at" timestamp (3) DEFAULT now() NOT NULL,
	"revoked_at" timestamp (3),
	"revoked_by_user_id" varchar(64)
);
--> statement-breakpoint
CREATE TABLE "organization_grant_usage" (
	"grant_id" varchar(64) NOT NULL,
	"request_id" varchar(64) NOT NULL,
	"amount" bigint NOT NULL,
	"created_at" timestamp (3) DEFAULT now() NOT NULL,
	CONSTRAINT "organization_grant_usage_grant_id_request_id_pk" PRIMARY KEY("grant_id","request_id")
);
--> statement-breakpoint
CREATE TABLE "sandbox_organization" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"organization_id" varchar(64) NOT NULL,
	"join_token" varchar(64) NOT NULL,
	"connector_base_url" varchar(2048),
	"member_limit" integer NOT NULL,
	"model_key_hash" varchar(128),
	"model_credit_usd" integer,
	"sponsored_set_id" varchar(64),
	"expires_at" timestamp (3) NOT NULL,
	"closed_at" timestamp (3),
	"created_by_user_id" varchar(64) NOT NULL,
	"created_at" timestamp (3) DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "permission_set_member" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"organization_id" varchar(64) NOT NULL,
	"permission_set_id" varchar(64) NOT NULL,
	"org_membership_id" varchar(64) NOT NULL,
	"created_by_org_membership_id" varchar(64),
	"created_at" timestamp (3) DEFAULT now() NOT NULL,
	"removed_at" timestamp (3),
	"removed_by_org_membership_id" varchar(64)
);
--> statement-breakpoint
CREATE TABLE "permission_set_permission" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"organization_id" varchar(64) NOT NULL,
	"permission_set_id" varchar(64) NOT NULL,
	"permission_key" varchar(128) NOT NULL,
	"status" text NOT NULL,
	"source" text NOT NULL,
	"changed_by_org_membership_id" varchar(64),
	"created_at" timestamp (3) DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "permission_set" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"organization_id" varchar(64) NOT NULL,
	"default_key" text,
	"name" varchar(255) NOT NULL,
	"created_by_org_membership_id" varchar(64),
	"created_at" timestamp (3) DEFAULT now() NOT NULL,
	"updated_at" timestamp (3) DEFAULT now() NOT NULL,
	"archived_at" timestamp (3),
	"archived_by_org_membership_id" varchar(64)
);
--> statement-breakpoint
CREATE TABLE "permission_set_team" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"organization_id" varchar(64) NOT NULL,
	"permission_set_id" varchar(64) NOT NULL,
	"team_id" varchar(64) NOT NULL,
	"created_by_org_membership_id" varchar(64),
	"created_at" timestamp (3) DEFAULT now() NOT NULL,
	"removed_at" timestamp (3),
	"removed_by_org_membership_id" varchar(64)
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
CREATE TABLE "remote_session_command" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"org_id" varchar(64) NOT NULL,
	"owner_member_id" varchar(64) NOT NULL,
	"created_by_user_id" varchar(64) NOT NULL,
	"status" text NOT NULL,
	"kind" varchar(32) DEFAULT 'create' NOT NULL,
	"title" varchar(120) NOT NULL,
	"prompt" text,
	"model_provider_id" varchar(160),
	"model_model_id" varchar(160),
	"model_variant" varchar(60),
	"idempotency_key" varchar(160),
	"target_computer_id" varchar(160),
	"target_workspace_id" varchar(240),
	"target_session_id" varchar(240),
	"parent_session_id" varchar(240),
	"parent_workspace_id" varchar(240),
	"expires_at" timestamp (3) NOT NULL,
	"claimed_by_runner_id" varchar(160),
	"claimed_at" timestamp (3),
	"session_id" varchar(240),
	"workspace_id" varchar(240),
	"result_summary" varchar(4096),
	"error_code" varchar(60),
	"error_message" varchar(2000),
	"session_status" text,
	"session_waiting_for" text,
	"session_engine" text,
	"session_model_provider_id" varchar(160),
	"session_model_model_id" varchar(160),
	"session_model_variant" varchar(60),
	"session_final_text" text,
	"session_error_code" varchar(60),
	"session_error_message" varchar(2000),
	"session_message_count" integer,
	"session_latest_step" varchar(240),
	"session_pending" json,
	"session_observed_at" timestamp (3),
	"created_at" timestamp (3) DEFAULT now() NOT NULL,
	"updated_at" timestamp (3) DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "remote_session_request" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"org_id" varchar(64) NOT NULL,
	"owner_member_id" varchar(64) NOT NULL,
	"created_by_user_id" varchar(64) NOT NULL,
	"command_id" varchar(64) NOT NULL,
	"target_runner_id" varchar(160) NOT NULL,
	"workspace_id" varchar(240) NOT NULL,
	"session_id" varchar(240) NOT NULL,
	"session_engine" text,
	"action" text NOT NULL,
	"input" json NOT NULL,
	"status" text NOT NULL,
	"result" json,
	"error_code" varchar(60),
	"error_message" varchar(2000),
	"expires_at" timestamp (3) NOT NULL,
	"claimed_at" timestamp (3),
	"completed_at" timestamp (3),
	"created_at" timestamp (3) DEFAULT now() NOT NULL,
	"updated_at" timestamp (3) DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "remote_session_tail" (
	"org_id" varchar(64) NOT NULL,
	"created_by_user_id" varchar(64) NOT NULL,
	"thread_key" varchar(280) NOT NULL,
	"owner_member_id" varchar(64),
	"command_id" varchar(64),
	"runner_id" varchar(160),
	"payload" text NOT NULL,
	"byte_size" integer NOT NULL,
	"expires_at" timestamp (3) NOT NULL,
	"created_at" timestamp (3) DEFAULT now() NOT NULL,
	"updated_at" timestamp (3) DEFAULT now() NOT NULL,
	CONSTRAINT "remote_session_tail_pk" PRIMARY KEY("org_id","created_by_user_id","thread_key")
);
--> statement-breakpoint
CREATE TABLE "scim_group_member" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"group_id" varchar(64) NOT NULL,
	"organization_id" varchar(64),
	"provider_id" varchar(255),
	"remote_user_id" varchar(191),
	"membership_key" varchar(768),
	"user_id" varchar(64),
	"org_membership_id" varchar(64),
	"team_member_id" varchar(64),
	"created_at" timestamp (3) DEFAULT now() NOT NULL,
	"updated_at" timestamp (3) DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "scim_group_role_grant" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"group_id" varchar(64) NOT NULL,
	"provider_id" varchar(255) NOT NULL,
	"organization_id" varchar(64) NOT NULL,
	"user_id" varchar(64) NOT NULL,
	"role" varchar(255) NOT NULL,
	"role_grant_key" varchar(768) NOT NULL,
	"is_role_projected" boolean NOT NULL,
	"created_at" timestamp (3) DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "scim_group_role" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"group_id" varchar(64) NOT NULL,
	"role" varchar(255) NOT NULL,
	"role_key" varchar(768) NOT NULL,
	"created_at" timestamp (3) DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "scim_group" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"organization_id" varchar(64) NOT NULL,
	"provider_id" varchar(255) NOT NULL,
	"scim_group_id" varchar(64) NOT NULL,
	"external_id" varchar(191),
	"external_id_key" varchar(768),
	"display_name" varchar(255) NOT NULL,
	"team_id" varchar(64),
	"created_at" timestamp (3) DEFAULT now() NOT NULL,
	"updated_at" timestamp (3) DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "scim_user_tombstone" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"organization_id" varchar(64) NOT NULL,
	"provider_id" varchar(255) NOT NULL,
	"deprovisioned_user_id" varchar(64),
	"external_id" varchar(191),
	"email" varchar(191),
	"deprovisioned_at" timestamp (3) DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "automation_revision" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"automation_id" varchar(64) NOT NULL,
	"version" integer NOT NULL,
	"instructions" text NOT NULL,
	"schedule_kind" text NOT NULL,
	"schedule_config" json NOT NULL,
	"timezone" varchar(120) NOT NULL,
	"provider_id" varchar(160) NOT NULL,
	"model_id" varchar(240) NOT NULL,
	"model_variant" varchar(60),
	"action" text,
	"execution_target" text DEFAULT 'desktop' NOT NULL,
	"workspace_id" varchar(240),
	"agent_revision_id" varchar(64),
	"maximum_runtime_ms" integer NOT NULL,
	"digest" varchar(128) NOT NULL,
	"created_at" timestamp (3) DEFAULT CURRENT_TIMESTAMP(3) NOT NULL
);
--> statement-breakpoint
CREATE TABLE "automation_run_event" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"run_id" varchar(64) NOT NULL,
	"attempt" integer NOT NULL,
	"sequence" integer NOT NULL,
	"engine_event_id" varchar(240),
	"engine_idempotency_key" varchar(512),
	"engine_execution_id" varchar(240),
	"event_type" text NOT NULL,
	"payload" json NOT NULL,
	"created_at" timestamp (3) DEFAULT CURRENT_TIMESTAMP(3) NOT NULL
);
--> statement-breakpoint
CREATE TABLE "automation_run" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"automation_id" varchar(64) NOT NULL,
	"revision_id" varchar(64) NOT NULL,
	"trigger" text NOT NULL,
	"scheduled_for" timestamp (3),
	"idempotency_key" varchar(512) NOT NULL,
	"status" text DEFAULT 'queued' NOT NULL,
	"execution_target" text DEFAULT 'desktop' NOT NULL,
	"claim_deadline_at" timestamp (3),
	"lease_owner" varchar(240),
	"lease_expires_at" timestamp (3),
	"heartbeat_at" timestamp (3),
	"attempt_count" integer DEFAULT 0 NOT NULL,
	"cloud_thread_id" varchar(64) NOT NULL,
	"engine_kind" varchar(160),
	"engine_receipt" json,
	"engine_sequence" integer DEFAULT 0 NOT NULL,
	"engine_admitted_at" timestamp (3),
	"provider_id" varchar(160) NOT NULL,
	"model_id" varchar(240) NOT NULL,
	"model_variant" varchar(60),
	"started_at" timestamp (3),
	"finished_at" timestamp (3),
	"error" json,
	"result_summary" text,
	"codemode_receipt_id" varchar(64),
	"validated_result" text,
	"trigger_context" text,
	"usage" json NOT NULL,
	"cancel_requested_at" timestamp (3),
	"mcp_token_hash" varchar(128),
	"mcp_token_expires_at" timestamp (3),
	"acting_member_id" varchar(64),
	"created_at" timestamp (3) DEFAULT now() NOT NULL,
	"updated_at" timestamp (3) DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "automation_runner_notification" (
	"id" bigserial PRIMARY KEY NOT NULL,
	"organization_id" varchar(64) NOT NULL,
	"owner_member_id" varchar(64) NOT NULL,
	"event_type" text NOT NULL,
	"run_id" varchar(64) NOT NULL,
	"created_at" timestamp (3) DEFAULT CURRENT_TIMESTAMP(3) NOT NULL
);
--> statement-breakpoint
CREATE TABLE "automation_runner" (
	"id" varchar(160) PRIMARY KEY NOT NULL,
	"organization_id" varchar(64) NOT NULL,
	"owner_member_id" varchar(64) NOT NULL,
	"protocol_version" integer NOT NULL,
	"supported_execution_targets" json NOT NULL,
	"capabilities" json,
	"app_version" varchar(80) NOT NULL,
	"platform" text NOT NULL,
	"concurrency" integer NOT NULL,
	"last_seen_at" timestamp (3) NOT NULL,
	"inventory" json,
	"inventory_updated_at" timestamp (3),
	"session_access" varchar(16),
	"sessions" json,
	"sessions_updated_at" timestamp (3),
	"install_id" varchar(160),
	"auth_session_id" varchar(64),
	"created_at" timestamp (3) DEFAULT now() NOT NULL,
	"updated_at" timestamp (3) DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "automation_share" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"organization_id" varchar(64) NOT NULL,
	"automation_id" varchar(64) NOT NULL,
	"org_membership_id" varchar(64),
	"team_id" varchar(64),
	"org_wide" boolean DEFAULT false NOT NULL,
	"created_by_org_membership_id" varchar(64) NOT NULL,
	"created_at" timestamp (3) DEFAULT CURRENT_TIMESTAMP(3) NOT NULL
);
--> statement-breakpoint
CREATE TABLE "automation" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"organization_id" varchar(64) NOT NULL,
	"owner_member_id" varchar(64) NOT NULL,
	"name" varchar(120) NOT NULL,
	"state" text DEFAULT 'active' NOT NULL,
	"current_revision_id" varchar(64) NOT NULL,
	"next_due_at" timestamp (3),
	"latest_run_at" timestamp (3),
	"needs_attention_reason" json,
	"latest_successful_run_id" varchar(64),
	"latest_successful_result" text,
	"agent_id" varchar(64),
	"archived_at" timestamp (3),
	"created_at" timestamp (3) DEFAULT now() NOT NULL,
	"updated_at" timestamp (3) DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "personal_agent_audience" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"organization_id" varchar(64) NOT NULL,
	"agent_id" varchar(64) NOT NULL,
	"team_id" varchar(64),
	"audience_key" varchar(80) NOT NULL,
	"auto_add" boolean DEFAULT false NOT NULL,
	"created_by_member_id" varchar(64) NOT NULL,
	"created_at" timestamp (3) DEFAULT now() NOT NULL,
	"updated_at" timestamp (3) DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "personal_agent_chat" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"organization_id" varchar(64) NOT NULL,
	"agent_id" varchar(64) NOT NULL,
	"member_id" varchar(64) NOT NULL,
	"workspace_id" varchar(240) NOT NULL,
	"session_id" varchar(240) NOT NULL,
	"created_at" timestamp (3) DEFAULT now() NOT NULL,
	"updated_at" timestamp (3) DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "personal_agent_chat_turn" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"conversation_id" varchar(64) NOT NULL,
	"client_message_id" varchar(128) NOT NULL,
	"message" text NOT NULL,
	"reply" text,
	"status" text NOT NULL,
	"error" varchar(160),
	"finished_at" timestamp (3),
	"created_at" timestamp (3) DEFAULT now() NOT NULL,
	"updated_at" timestamp (3) DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "personal_agent_conversation" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"organization_id" varchar(64) NOT NULL,
	"agent_id" varchar(64) NOT NULL,
	"member_id" varchar(64) NOT NULL,
	"created_at" timestamp (3) DEFAULT now() NOT NULL,
	"updated_at" timestamp (3) DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "personal_agent_event" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"organization_id" varchar(64) NOT NULL,
	"agent_id" varchar(64),
	"actor_member_id" varchar(64) NOT NULL,
	"action" varchar(64) NOT NULL,
	"detail" json NOT NULL,
	"created_at" timestamp (3) DEFAULT CURRENT_TIMESTAMP(3) NOT NULL
);
--> statement-breakpoint
CREATE TABLE "personal_agent_memory" (
	"agent_id" varchar(64) PRIMARY KEY NOT NULL,
	"organization_id" varchar(64) NOT NULL,
	"notes" text NOT NULL,
	"version" integer DEFAULT 1 NOT NULL,
	"updated_by_member_id" varchar(64),
	"updated_by_run_id" varchar(64),
	"created_at" timestamp (3) DEFAULT now() NOT NULL,
	"updated_at" timestamp (3) DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "personal_agent_org_policy" (
	"organization_id" varchar(64) PRIMARY KEY NOT NULL,
	"monthly_budget_micros" bigint,
	"share_mode" text DEFAULT 'everyone' NOT NULL,
	"shared_logins" boolean DEFAULT false NOT NULL,
	"updated_by_member_id" varchar(64) NOT NULL,
	"created_at" timestamp (3) DEFAULT now() NOT NULL,
	"updated_at" timestamp (3) DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "personal_agent_request" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"organization_id" varchar(64) NOT NULL,
	"agent_id" varchar(64) NOT NULL,
	"status" text DEFAULT 'pending' NOT NULL,
	"requested_by_member_id" varchar(64) NOT NULL,
	"summary" varchar(500),
	"change" json NOT NULL,
	"decided_by_member_id" varchar(64),
	"decided_at" timestamp (3),
	"created_at" timestamp (3) DEFAULT now() NOT NULL,
	"updated_at" timestamp (3) DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "personal_agent_revision" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"agent_id" varchar(64) NOT NULL,
	"version" integer NOT NULL,
	"brief" text NOT NULL,
	"default_execution_target" text DEFAULT 'cloud' NOT NULL,
	"monthly_budget_micros" bigint,
	"digest" varchar(128) NOT NULL,
	"created_at" timestamp (3) DEFAULT CURRENT_TIMESTAMP(3) NOT NULL
);
--> statement-breakpoint
CREATE TABLE "personal_agent_routine_state" (
	"automation_id" varchar(64) PRIMARY KEY NOT NULL,
	"organization_id" varchar(64) NOT NULL,
	"agent_id" varchar(64) NOT NULL,
	"state" text NOT NULL,
	"run_id" varchar(64) NOT NULL,
	"written_by_agent" boolean DEFAULT false NOT NULL,
	"created_at" timestamp (3) DEFAULT now() NOT NULL,
	"updated_at" timestamp (3) DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "personal_agent_share" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"organization_id" varchar(64) NOT NULL,
	"agent_id" varchar(64) NOT NULL,
	"member_id" varchar(64) NOT NULL,
	"role" text NOT NULL,
	"created_by_member_id" varchar(64) NOT NULL,
	"created_at" timestamp (3) DEFAULT now() NOT NULL,
	"updated_at" timestamp (3) DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "personal_agent_shared_login" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"organization_id" varchar(64) NOT NULL,
	"agent_id" varchar(64) NOT NULL,
	"connection_id" varchar(160) NOT NULL,
	"member_id" varchar(64) NOT NULL,
	"created_at" timestamp (3) DEFAULT now() NOT NULL,
	"updated_at" timestamp (3) DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "personal_agent" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"organization_id" varchar(64) NOT NULL,
	"owner_member_id" varchar(64) NOT NULL,
	"name" varchar(120) NOT NULL,
	"state" text DEFAULT 'active' NOT NULL,
	"current_revision_id" varchar(64) NOT NULL,
	"archived_at" timestamp (3),
	"paused_at" timestamp (3),
	"paused_by_member_id" varchar(64),
	"admin_monthly_budget_micros" bigint,
	"created_by_member_id" varchar(64),
	"idempotency_key" varchar(128),
	"legacy_connector_access" boolean DEFAULT true NOT NULL,
	"never_connection_ids" json,
	"created_at" timestamp (3) DEFAULT now() NOT NULL,
	"updated_at" timestamp (3) DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "tool_approval" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"organization_id" varchar(64) NOT NULL,
	"requested_by_member_id" varchar(64) NOT NULL,
	"context_kind" text NOT NULL,
	"context_id" varchar(64),
	"context_label" varchar(160),
	"run_id" varchar(64),
	"chat_turn_id" varchar(64),
	"connection_id" varchar(160) NOT NULL,
	"connection_name" varchar(160) NOT NULL,
	"tool_name" varchar(128) NOT NULL,
	"tool_title" varchar(240) NOT NULL,
	"connector_access" boolean,
	"owner_requested_at" timestamp (3),
	"status" text DEFAULT 'pending' NOT NULL,
	"decided_by_member_id" varchar(64),
	"decided_at" timestamp (3),
	"used_by_run_id" varchar(64),
	"used_at" timestamp (3),
	"created_at" timestamp (3) DEFAULT now() NOT NULL,
	"updated_at" timestamp (3) DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "tool_permission_org_policy" (
	"organization_id" varchar(64) PRIMARY KEY NOT NULL,
	"rules" text,
	"updated_by_member_id" varchar(64) NOT NULL,
	"created_at" timestamp (3) DEFAULT now() NOT NULL,
	"updated_at" timestamp (3) DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "tool_permission_rule" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"organization_id" varchar(64) NOT NULL,
	"subject_kind" text NOT NULL,
	"subject_id" varchar(64) NOT NULL,
	"connection_id" varchar(160) NOT NULL,
	"tool_name" varchar(128) NOT NULL,
	"rule" text NOT NULL,
	"updated_by_member_id" varchar(64),
	"created_at" timestamp (3) DEFAULT now() NOT NULL,
	"updated_at" timestamp (3) DEFAULT now() NOT NULL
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
CREATE TABLE "workflow_run" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"organization_id" varchar(64) NOT NULL,
	"org_membership_id" varchar(64),
	"automation_run_id" varchar(64),
	"plugin_id" varchar(64),
	"config_object_id" varchar(64),
	"config_object_version_id" varchar(64),
	"source" varchar(255) NOT NULL,
	"code_digest" varchar(80) NOT NULL,
	"status" text NOT NULL,
	"error_kind" varchar(64),
	"error_message" text,
	"tool_calls" json,
	"tool_call_count" integer DEFAULT 0 NOT NULL,
	"duration_ms" integer DEFAULT 0 NOT NULL,
	"started_at" timestamp (3) NOT NULL,
	"finished_at" timestamp (3) NOT NULL,
	"script_input" text,
	"script_input_digest" varchar(80),
	"input_schema_digest" varchar(80),
	"validated_result" text,
	"result_markdown" text,
	"result_digest" varchar(80),
	"output_schema_digest" varchar(80),
	"renderer_version" varchar(64),
	"artifact_content_deleted_at" timestamp (3),
	"created_at" timestamp (3) DEFAULT now() NOT NULL
);
--> statement-breakpoint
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
CREATE TABLE "org_subscriptions" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"organization_id" varchar(64) NOT NULL,
	"created_by_org_membership_id" varchar(64),
	"type" text NOT NULL,
	"status" text DEFAULT 'incomplete' NOT NULL,
	"stripe_customer_id" varchar(255) NOT NULL,
	"stripe_subscription_id" varchar(255) NOT NULL,
	"stripe_price_id" varchar(255),
	"stripe_subscription_item_id" varchar(255),
	"quantity" integer DEFAULT 0 NOT NULL,
	"minimum_quantity" integer DEFAULT 0 NOT NULL,
	"current_period_start" timestamp (3),
	"current_period_end" timestamp (3),
	"cancel_at_period_end" boolean DEFAULT false NOT NULL,
	"payment_failed" boolean DEFAULT false NOT NULL,
	"canceled_at" timestamp (3),
	"ended_at" timestamp (3),
	"last_event_id" varchar(255),
	"created_at" timestamp (3) DEFAULT now() NOT NULL,
	"updated_at" timestamp (3) DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "team_member" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"team_id" varchar(64) NOT NULL,
	"org_membership_id" varchar(64),
	"user_id" varchar(64),
	"membership_key" varchar(64),
	"created_at" timestamp (3) DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "team" (
	"external_key" varchar(128),
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"name" varchar(255) NOT NULL,
	"organization_id" varchar(64) NOT NULL,
	"member_count" integer DEFAULT 0 NOT NULL,
	"grants_organization_admin" boolean DEFAULT false NOT NULL,
	"created_at" timestamp (3) DEFAULT now() NOT NULL,
	"updated_at" timestamp (3) DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "temp_file" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"organization_id" varchar(64) NOT NULL,
	"created_by_user_id" varchar(64) NOT NULL,
	"upload_token_hash" varchar(128) NOT NULL,
	"download_token_hash" varchar(128) NOT NULL,
	"filename" varchar(255) NOT NULL,
	"content_type" varchar(255) DEFAULT 'application/octet-stream' NOT NULL,
	"max_bytes" bigint NOT NULL,
	"size_bytes" bigint,
	"storage_tier" text NOT NULL,
	"storage_key" varchar(512) NOT NULL,
	"status" text DEFAULT 'pending' NOT NULL,
	"expected_sha256" varchar(64),
	"content_sha256" varchar(64),
	"uploaded_at" timestamp (3),
	"expires_at" timestamp (3) NOT NULL,
	"created_at" timestamp (3) DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "audit_event" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"org_id" varchar(64) NOT NULL,
	"worker_id" varchar(64),
	"actor_user_id" varchar(64),
	"action" varchar(128) NOT NULL,
	"payload" json,
	"operation_id" varchar(64),
	"sequence" bigint,
	"envelope" json,
	"logical_bytes" bigint,
	"idempotency_key" char(64),
	"content_hash" char(64),
	"created_at" timestamp (3) DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "cloud_runtime_instance" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"worker_id" varchar(64) NOT NULL,
	"provider_id" varchar(64) NOT NULL,
	"provider_ref" json NOT NULL,
	"workspace_volume_id" varchar(128) NOT NULL,
	"data_volume_id" varchar(128) NOT NULL,
	"endpoint_url" varchar(2048) NOT NULL,
	"endpoint_expires_at" timestamp (3) NOT NULL,
	"endpoint_kind" varchar(32) NOT NULL,
	"region" varchar(64),
	"created_at" timestamp (3) DEFAULT now() NOT NULL,
	"updated_at" timestamp (3) DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "daytona_sandbox" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"worker_id" varchar(64) NOT NULL,
	"sandbox_id" varchar(128) NOT NULL,
	"workspace_volume_id" varchar(128) NOT NULL,
	"data_volume_id" varchar(128) NOT NULL,
	"signed_preview_url" varchar(2048) NOT NULL,
	"signed_preview_url_expires_at" timestamp (3) NOT NULL,
	"region" varchar(64),
	"created_at" timestamp (3) DEFAULT now() NOT NULL,
	"updated_at" timestamp (3) DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "worker_bundle" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"worker_id" varchar(64) NOT NULL,
	"storage_url" varchar(2048) NOT NULL,
	"status" varchar(64) NOT NULL,
	"created_at" timestamp (3) DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "worker_instance" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"worker_id" varchar(64) NOT NULL,
	"provider" varchar(64) NOT NULL,
	"region" varchar(64),
	"url" varchar(2048) NOT NULL,
	"status" text NOT NULL,
	"created_at" timestamp (3) DEFAULT now() NOT NULL,
	"updated_at" timestamp (3) DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "worker" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"org_id" varchar(64) NOT NULL,
	"created_by_user_id" varchar(64),
	"name" varchar(255) NOT NULL,
	"description" varchar(1024),
	"destination" text NOT NULL,
	"status" text NOT NULL,
	"image_version" varchar(128),
	"workspace_path" varchar(1024),
	"sandbox_backend" varchar(64),
	"cloud_failure_code" varchar(64),
	"cloud_failure_stage" varchar(32),
	"cloud_failure_reference" varchar(64),
	"cloud_failure_at" timestamp (3),
	"last_heartbeat_at" timestamp (3),
	"last_active_at" timestamp (3),
	"created_at" timestamp (3) DEFAULT now() NOT NULL,
	"updated_at" timestamp (3) DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "worker_token" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"worker_id" varchar(64) NOT NULL,
	"scope" text NOT NULL,
	"token" varchar(128) NOT NULL,
	"created_at" timestamp (3) DEFAULT now() NOT NULL,
	"revoked_at" timestamp (3)
);
--> statement-breakpoint
CREATE TABLE "admin_allowlist" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"email" varchar(255) NOT NULL,
	"note" varchar(255),
	"created_at" timestamp (3) DEFAULT now() NOT NULL,
	"updated_at" timestamp (3) DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "den_instance" (
	"singleton" varchar(16) PRIMARY KEY NOT NULL,
	"instance_id" varchar(64) NOT NULL,
	"created_at" timestamp (3) DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "rate_limit" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"key" varchar(512) NOT NULL,
	"count" integer DEFAULT 0 NOT NULL,
	"last_request" bigint NOT NULL
);
--> statement-breakpoint
CREATE TABLE "telemetry_event" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"org_id" varchar(64) NOT NULL,
	"member_id" varchar(64) NOT NULL,
	"event_type" varchar(64) NOT NULL,
	"event_timestamp" timestamp (3) NOT NULL,
	"source" varchar(32),
	"session_id" varchar(128),
	"duration_ms" integer,
	"success" boolean,
	"created_at" timestamp (3) DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "telemetry_session_dimension" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"org_id" varchar(64) NOT NULL,
	"session_id" varchar(128) NOT NULL,
	"source" varchar(32) NOT NULL,
	"dimension_type" varchar(64) NOT NULL,
	"dimension_value" varchar(128) NOT NULL,
	"dimension_label" varchar(255) NOT NULL,
	"metadata" json,
	"created_at" timestamp (3) DEFAULT now() NOT NULL,
	"updated_at" timestamp (3) DEFAULT now() NOT NULL,
	"last_seen_at" timestamp (3) DEFAULT now() NOT NULL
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
CREATE TABLE "headless_resume_grant" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"organization_id" varchar(64) NOT NULL,
	"user_id" varchar(64) NOT NULL,
	"session_id" varchar(128) NOT NULL,
	"message_id" varchar(128) NOT NULL,
	"read_only" boolean DEFAULT false NOT NULL,
	"scopes" json,
	"token_hash" varchar(64) NOT NULL,
	"expires_at" timestamp (3) NOT NULL,
	"revoked_at" timestamp (3),
	"created_at" timestamp (3) DEFAULT now() NOT NULL,
	"last_used_at" timestamp (3),
	"use_count" integer DEFAULT 0 NOT NULL
);
--> statement-breakpoint
CREATE TABLE "headless_resume_revocation" (
	"organization_id" varchar(64) NOT NULL,
	"user_id" varchar(64) NOT NULL,
	"revoked_at" timestamp (3) NOT NULL,
	CONSTRAINT "headless_resume_revocation_organization_id_user_id_pk" PRIMARY KEY("organization_id","user_id")
);
--> statement-breakpoint
CREATE TABLE "headless_session_index" (
	"session_id" varchar(128) PRIMARY KEY NOT NULL,
	"org_id" varchar(64) NOT NULL,
	"member_id" varchar(64),
	"kind" text NOT NULL,
	"title" varchar(200) DEFAULT '' NOT NULL,
	"created_at" timestamp (3) NOT NULL,
	"updated_at" timestamp (3) NOT NULL,
	"hot_bytes" bigint DEFAULT 0 NOT NULL,
	"segment_count" integer DEFAULT 0 NOT NULL,
	"total_bytes" bigint DEFAULT 0 NOT NULL,
	"active_turn_since" timestamp (3),
	"deleted_at" timestamp (3),
	"version" bigint NOT NULL,
	"retention_class" varchar(64),
	"legal_hold" boolean DEFAULT false NOT NULL,
	"last_reported_at" timestamp (3) NOT NULL
);
--> statement-breakpoint
CREATE TABLE "organization_web_origin" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"organization_id" varchar(64) NOT NULL,
	"origin" varchar(255) NOT NULL,
	"created_by_org_member_id" varchar(64) NOT NULL,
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
CREATE TABLE "agent_check" (
	"organization_id" varchar(64) NOT NULL,
	"day" varchar(10) NOT NULL,
	"responsibility" varchar(32) NOT NULL,
	"checks" integer DEFAULT 0 NOT NULL,
	"quiet" integer DEFAULT 0 NOT NULL,
	"sent" integer DEFAULT 0 NOT NULL,
	"updated_at" timestamp (3) DEFAULT now() NOT NULL,
	CONSTRAINT "agent_check_pk" PRIMARY KEY("organization_id","day","responsibility")
);
--> statement-breakpoint
CREATE TABLE "agent_delivery" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"organization_id" varchar(64) NOT NULL,
	"member_id" varchar(64) NOT NULL,
	"responsibility" varchar(32) NOT NULL,
	"outcome" varchar(16) DEFAULT 'pending' NOT NULL,
	"created_at" timestamp (3) DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "agent_instance" (
	"member_id" varchar(64) PRIMARY KEY NOT NULL,
	"organization_id" varchar(64) NOT NULL,
	"template_version_id" varchar(64),
	"status" varchar(8),
	"overrides" json,
	"snoozed_until" timestamp (3),
	"state" text,
	"preferences" text,
	"time_zone" varchar(64),
	"next_wake_at" timestamp (3) DEFAULT now() NOT NULL,
	"failures" integer DEFAULT 0 NOT NULL,
	"lease_owner" varchar(64),
	"lease_until" timestamp (3),
	"created_at" timestamp (3) DEFAULT now() NOT NULL,
	"updated_at" timestamp (3) DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "agent_member_check" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"organization_id" varchar(64) NOT NULL,
	"member_id" varchar(64) NOT NULL,
	"checked_at" timestamp (3) NOT NULL,
	"kind" varchar(16) NOT NULL,
	"outcome" varchar(8) NOT NULL,
	"reason" varchar(32) NOT NULL,
	"summary" varchar(400) NOT NULL,
	"responsibilities" json,
	"sources" json,
	"message" json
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
CREATE TABLE "support_triage_settings" (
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
CREATE TABLE "public_mcp_app_name" (
	"name" varchar(64) PRIMARY KEY NOT NULL,
	"organization_id" varchar(64) NOT NULL,
	"config_object_id" varchar(64) NOT NULL,
	"created_at" timestamp (3) DEFAULT now() NOT NULL,
	"updated_at" timestamp (3) DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "computer_disconnection" (
	"id" varchar(160) PRIMARY KEY NOT NULL,
	"organization_id" varchar(64) NOT NULL,
	"owner_member_id" varchar(64) NOT NULL,
	"disconnected_at" timestamp (3) NOT NULL,
	"disconnected_by_member_id" varchar(64),
	"created_at" timestamp (3) DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "remote_device_event" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"organization_id" varchar(64) NOT NULL,
	"device_id" varchar(64) NOT NULL,
	"type" varchar(32) NOT NULL,
	"level" varchar(8) NOT NULL,
	"message" varchar(300) NOT NULL,
	"actor" varchar(16) NOT NULL,
	"actor_id" varchar(64),
	"data" json,
	"created_at" timestamp (3) DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "remote_device" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"organization_id" varchar(64) NOT NULL,
	"owner_member_id" varchar(64),
	"created_by_member_id" varchar(64),
	"kind" varchar(16) NOT NULL,
	"provider" varchar(32) NOT NULL,
	"source" varchar(16) NOT NULL,
	"platform" varchar(16),
	"external_id" varchar(191) NOT NULL,
	"machine_key" varchar(64),
	"label" varchar(120) NOT NULL,
	"label_chosen_at" timestamp (3),
	"state" varchar(24) DEFAULT 'unknown' NOT NULL,
	"status_detail" varchar(300),
	"app_version" varchar(80),
	"workbot_chat" varchar(96),
	"diagnostics" json,
	"last_seen_at" timestamp (3),
	"removed_at" timestamp (3),
	"created_at" timestamp (3) DEFAULT now() NOT NULL,
	"updated_at" timestamp (3) DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "computer_access" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"organization_id" varchar(64) NOT NULL,
	"device_id" varchar(64) NOT NULL,
	"owner_choice" varchar(8),
	"reported_by_runner_id" varchar(160) NOT NULL,
	"created_at" timestamp (3) DEFAULT now() NOT NULL,
	"updated_at" timestamp (3) DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "computer_command" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"organization_id" varchar(64) NOT NULL,
	"created_by_user_id" varchar(64) NOT NULL,
	"source_device_id" varchar(64) NOT NULL,
	"target_device_id" varchar(64) NOT NULL,
	"action" json NOT NULL,
	"call" json,
	"scope" json NOT NULL,
	"status" varchar(16) DEFAULT 'pending' NOT NULL,
	"exit_code" integer,
	"output" text,
	"truncated" boolean,
	"error_code" varchar(64),
	"error_message" varchar(300),
	"refused_layer" varchar(16),
	"expires_at" timestamp (3) NOT NULL,
	"claimed_by_runner_id" varchar(160),
	"claimed_at" timestamp (3),
	"completed_at" timestamp (3),
	"created_at" timestamp (3) DEFAULT now() NOT NULL,
	"updated_at" timestamp (3) DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "computer_grant" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"organization_id" varchar(64) NOT NULL,
	"target_device_id" varchar(64) NOT NULL,
	"source_key" varchar(64) NOT NULL,
	"folders" json NOT NULL,
	"writable_folders" json,
	"revoked_at" timestamp (3),
	"revoked_by_member_id" varchar(64),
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
CREATE TABLE "cloud_coding_access_grant" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"organization_id" varchar(64) NOT NULL,
	"org_membership_id" varchar(64),
	"team_id" varchar(64),
	"created_by_org_membership_id" varchar(64) NOT NULL,
	"created_at" timestamp (3) DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "cloud_coding_github_link" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"organization_id" varchar(64) NOT NULL,
	"org_membership_id" varchar(64) NOT NULL,
	"github_user_id" bigint NOT NULL,
	"github_login" varchar(255) NOT NULL,
	"github_name" varchar(255),
	"commit_email" varchar(320) NOT NULL,
	"access_token" text NOT NULL,
	"refresh_token" text,
	"access_token_expires_at" timestamp (3),
	"refresh_token_expires_at" timestamp (3),
	"linked_at" timestamp (3) DEFAULT now() NOT NULL,
	"updated_at" timestamp (3) DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "cloud_coding_installation" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"organization_id" varchar(64) NOT NULL,
	"github_installation_id" bigint NOT NULL,
	"account_id" bigint NOT NULL,
	"account_login" varchar(255) NOT NULL,
	"account_type" text NOT NULL,
	"repository_selection" text NOT NULL,
	"enabled" boolean DEFAULT true NOT NULL,
	"access_org_wide" boolean DEFAULT true NOT NULL,
	"suspended_at" timestamp (3),
	"connected_by_org_membership_id" varchar(64) NOT NULL,
	"created_at" timestamp (3) DEFAULT now() NOT NULL,
	"updated_at" timestamp (3) DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "cloud_coding_pull_request" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"organization_id" varchar(64) NOT NULL,
	"opened_by_org_membership_id" varchar(64) NOT NULL,
	"opened_by_name" varchar(255) NOT NULL,
	"approval_id" varchar(64) NOT NULL,
	"task_id" varchar(64) NOT NULL,
	"github_repository_id" bigint NOT NULL,
	"repository_full_name" varchar(255) NOT NULL,
	"number" integer NOT NULL,
	"title" varchar(512) NOT NULL,
	"url" varchar(1024) NOT NULL,
	"branch" varchar(255) NOT NULL,
	"head_sha" varchar(40) NOT NULL,
	"state" text DEFAULT 'open' NOT NULL,
	"opened_at" timestamp (3) DEFAULT now() NOT NULL,
	"merged_at" timestamp (3),
	"closed_at" timestamp (3),
	"created_at" timestamp (3) DEFAULT now() NOT NULL,
	"updated_at" timestamp (3) DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "cloud_coding_push_approval" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"organization_id" varchar(64) NOT NULL,
	"org_membership_id" varchar(64) NOT NULL,
	"task_id" varchar(64) NOT NULL,
	"github_repository_id" bigint NOT NULL,
	"repository_full_name" varchar(255) NOT NULL,
	"branch" varchar(255) NOT NULL,
	"base_branch" varchar(255) NOT NULL,
	"base_sha" varchar(40) NOT NULL,
	"tree_sha" varchar(40) NOT NULL,
	"head_sha" varchar(40) NOT NULL,
	"commit_time" integer NOT NULL,
	"author_name" varchar(255) NOT NULL,
	"author_email" varchar(320) NOT NULL,
	"commit_message" text NOT NULL,
	"title" varchar(255) NOT NULL,
	"body" text,
	"summary" json NOT NULL,
	"status" text DEFAULT 'pending' NOT NULL,
	"decided_at" timestamp (3),
	"pushed_at" timestamp (3),
	"expires_at" timestamp (3) NOT NULL,
	"created_at" timestamp (3) DEFAULT now() NOT NULL,
	"updated_at" timestamp (3) DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "cloud_coding_repository" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"organization_id" varchar(64) NOT NULL,
	"installation_id" varchar(64) NOT NULL,
	"github_repository_id" bigint NOT NULL,
	"full_name" varchar(255) NOT NULL,
	"default_branch" varchar(255),
	"is_private" boolean DEFAULT true NOT NULL,
	"created_at" timestamp (3) DEFAULT now() NOT NULL,
	"updated_at" timestamp (3) DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "cloud_coding_slack_notice" (
	"approval_id" varchar(64) PRIMARY KEY NOT NULL,
	"organization_id" varchar(64) NOT NULL,
	"org_membership_id" varchar(64) NOT NULL,
	"connection_id" varchar(64) NOT NULL,
	"event_id" varchar(64) NOT NULL,
	"team_id" varchar(64) NOT NULL,
	"channel_id" varchar(64) NOT NULL,
	"thread_ts" varchar(64) NOT NULL,
	"requester_slack_user_id" varchar(64) NOT NULL,
	"message_ts" varchar(64),
	"shown_status" text,
	"continued_at" timestamp (3),
	"attempts" integer DEFAULT 0 NOT NULL,
	"available_at" timestamp (3) DEFAULT now() NOT NULL,
	"lease_until" timestamp (3),
	"lease_owner" varchar(64),
	"created_at" timestamp (3) DEFAULT now() NOT NULL,
	"updated_at" timestamp (3) DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "cloud_coding_task" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"organization_id" varchar(64) NOT NULL,
	"org_membership_id" varchar(64) NOT NULL,
	"repository_id" varchar(64) NOT NULL,
	"github_repository_id" bigint NOT NULL,
	"repository_full_name" varchar(255) NOT NULL,
	"base_branch" varchar(255) NOT NULL,
	"title" varchar(255) NOT NULL,
	"status" text DEFAULT 'created' NOT NULL,
	"setup_code_hash" varchar(64),
	"setup_code_expires_at" timestamp (3),
	"token_hash" varchar(64),
	"token_expires_at" timestamp (3),
	"remote_session_id" varchar(128),
	"worker_id" varchar(64),
	"surface" text DEFAULT 'web' NOT NULL,
	"conversation_id" varchar(240),
	"run_token_id" varchar(64),
	"runner_message_id" varchar(160),
	"failure_code" varchar(64),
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
CREATE TABLE "models_analytics_settings" (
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
CREATE UNIQUE INDEX "agent_permission_policy_scope" ON "agent_permission_policy" USING btree ("organization_id","scope_key");--> statement-breakpoint
CREATE INDEX "agent_permission_policy_team_id" ON "agent_permission_policy" USING btree ("team_id");--> statement-breakpoint
CREATE UNIQUE INDEX "agent_permission_setting_policy_key" ON "agent_permission_setting" USING btree ("policy_id","permission_key");--> statement-breakpoint
CREATE INDEX "agent_permission_setting_organization_id" ON "agent_permission_setting" USING btree ("organization_id");--> statement-breakpoint
CREATE UNIQUE INDEX "org_default_model_scope" ON "org_default_model" USING btree ("organization_id","scope_key");--> statement-breakpoint
CREATE INDEX "org_default_model_team_id" ON "org_default_model" USING btree ("team_id");--> statement-breakpoint
CREATE UNIQUE INDEX "workbot_team_setting_team" ON "workbot_team_setting" USING btree ("organization_id","team_id");--> statement-breakpoint
CREATE INDEX "workbot_team_setting_team_id" ON "workbot_team_setting" USING btree ("team_id");--> statement-breakpoint
CREATE UNIQUE INDEX "workbot_usage_day_dimension" ON "workbot_usage_day" USING btree ("organization_id","day_start","org_membership_id","surface","model");--> statement-breakpoint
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
CREATE INDEX "account_user_id" ON "account" USING btree ("user_id");--> statement-breakpoint
CREATE INDEX "account_provider_id_account_id" ON "account" USING btree ("provider_id","account_id");--> statement-breakpoint
CREATE INDEX "apikey_config_id" ON "apikey" USING btree ("config_id");--> statement-breakpoint
CREATE INDEX "apikey_reference_id" ON "apikey" USING btree ("reference_id");--> statement-breakpoint
CREATE INDEX "apikey_key" ON "apikey" USING btree ("key");--> statement-breakpoint
CREATE UNIQUE INDEX "session_token" ON "session" USING btree ("token");--> statement-breakpoint
CREATE INDEX "session_user_id" ON "session" USING btree ("user_id");--> statement-breakpoint
CREATE UNIQUE INDEX "user_email" ON "user" USING btree ("email");--> statement-breakpoint
CREATE INDEX "user_created_at_id" ON "user" USING btree ("created_at","id");--> statement-breakpoint
CREATE INDEX "verification_identifier" ON "verification" USING btree ("identifier");--> statement-breakpoint
CREATE UNIQUE INDEX "device_code_device_code" ON "deviceCode" USING btree ("device_code");--> statement-breakpoint
CREATE UNIQUE INDEX "device_code_user_code" ON "deviceCode" USING btree ("user_code");--> statement-breakpoint
CREATE INDEX "device_code_expires_at" ON "deviceCode" USING btree ("expires_at");--> statement-breakpoint
CREATE UNIQUE INDEX "external_identity_org_user" ON "external_identity" USING btree ("organization_id","user_id");--> statement-breakpoint
CREATE UNIQUE INDEX "external_identity_org_sso_remote" ON "external_identity" USING btree ("organization_id","sso_provider_id","remote_id");--> statement-breakpoint
CREATE UNIQUE INDEX "external_identity_org_scim_external" ON "external_identity" USING btree ("organization_id","scim_provider_id","external_id");--> statement-breakpoint
CREATE INDEX "external_identity_org_email" ON "external_identity" USING btree ("organization_id","email");--> statement-breakpoint
CREATE INDEX "external_identity_sso_provider" ON "external_identity" USING btree ("sso_provider_id");--> statement-breakpoint
CREATE INDEX "external_identity_scim_provider" ON "external_identity" USING btree ("scim_provider_id");--> statement-breakpoint
CREATE INDEX "oauth_access_token_token" ON "oauthAccessToken" USING btree ("token");--> statement-breakpoint
CREATE INDEX "oauth_access_token_client_id" ON "oauthAccessToken" USING btree ("client_id");--> statement-breakpoint
CREATE INDEX "oauth_access_token_session_id" ON "oauthAccessToken" USING btree ("session_id");--> statement-breakpoint
CREATE INDEX "oauth_access_token_user_id" ON "oauthAccessToken" USING btree ("user_id");--> statement-breakpoint
CREATE INDEX "oauth_access_token_reference_id" ON "oauthAccessToken" USING btree ("reference_id");--> statement-breakpoint
CREATE INDEX "oauth_access_token_refresh_id" ON "oauthAccessToken" USING btree ("refresh_id");--> statement-breakpoint
CREATE INDEX "oauth_client_resource_client_id" ON "oauthClientResource" USING btree ("client_id");--> statement-breakpoint
CREATE INDEX "oauth_client_resource_resource_id" ON "oauthClientResource" USING btree ("resource_id");--> statement-breakpoint
CREATE UNIQUE INDEX "oauth_client_client_id" ON "oauthClient" USING btree ("client_id");--> statement-breakpoint
CREATE INDEX "oauth_client_user_id" ON "oauthClient" USING btree ("user_id");--> statement-breakpoint
CREATE INDEX "oauth_client_reference_id" ON "oauthClient" USING btree ("reference_id");--> statement-breakpoint
CREATE INDEX "oauth_consent_client_id" ON "oauthConsent" USING btree ("client_id");--> statement-breakpoint
CREATE INDEX "oauth_consent_user_id" ON "oauthConsent" USING btree ("user_id");--> statement-breakpoint
CREATE INDEX "oauth_consent_reference_id" ON "oauthConsent" USING btree ("reference_id");--> statement-breakpoint
CREATE INDEX "oauth_refresh_token_token" ON "oauthRefreshToken" USING btree ("token");--> statement-breakpoint
CREATE INDEX "oauth_refresh_token_client_id" ON "oauthRefreshToken" USING btree ("client_id");--> statement-breakpoint
CREATE INDEX "oauth_refresh_token_session_id" ON "oauthRefreshToken" USING btree ("session_id");--> statement-breakpoint
CREATE INDEX "oauth_refresh_token_user_id" ON "oauthRefreshToken" USING btree ("user_id");--> statement-breakpoint
CREATE INDEX "oauth_refresh_token_reference_id" ON "oauthRefreshToken" USING btree ("reference_id");--> statement-breakpoint
CREATE UNIQUE INDEX "oauth_resource_identifier" ON "oauthResource" USING btree ("identifier");--> statement-breakpoint
CREATE UNIQUE INDEX "scim_provider_provider_id" ON "scim_provider" USING btree ("provider_id");--> statement-breakpoint
CREATE UNIQUE INDEX "scim_provider_organization_id" ON "scim_provider" USING btree ("organization_id");--> statement-breakpoint
CREATE INDEX "scim_sync_event_org_status" ON "scim_sync_event" USING btree ("organization_id","status");--> statement-breakpoint
CREATE INDEX "scim_sync_event_provider_status" ON "scim_sync_event" USING btree ("provider_id","status");--> statement-breakpoint
CREATE INDEX "scim_sync_event_next_retry" ON "scim_sync_event" USING btree ("next_retry_at");--> statement-breakpoint
CREATE INDEX "scim_sync_event_user" ON "scim_sync_event" USING btree ("user_id");--> statement-breakpoint
CREATE INDEX "session_sso_authentication_org" ON "session_sso_authentication" USING btree ("organization_id");--> statement-breakpoint
CREATE INDEX "session_sso_authentication_user" ON "session_sso_authentication" USING btree ("user_id");--> statement-breakpoint
CREATE INDEX "session_sso_proof_org" ON "session_sso_proof" USING btree ("organization_id");--> statement-breakpoint
CREATE INDEX "session_sso_proof_user" ON "session_sso_proof" USING btree ("user_id");--> statement-breakpoint
CREATE INDEX "sso_connection_organization" ON "sso_connection" USING btree ("organization_id","created_at");--> statement-breakpoint
CREATE UNIQUE INDEX "sso_connection_provider_id" ON "sso_connection" USING btree ("provider_id");--> statement-breakpoint
CREATE INDEX "sso_connection_domain" ON "sso_connection" USING btree ("domain");--> statement-breakpoint
CREATE UNIQUE INDEX "sso_provider_provider_id" ON "sso_provider" USING btree ("provider_id");--> statement-breakpoint
CREATE INDEX "sso_provider_domain" ON "sso_provider" USING btree ("domain");--> statement-breakpoint
CREATE INDEX "sso_provider_organization_id" ON "sso_provider" USING btree ("organization_id");--> statement-breakpoint
CREATE INDEX "sso_provider_user_id" ON "sso_provider" USING btree ("user_id");--> statement-breakpoint
CREATE UNIQUE INDEX "managed_deployment_event_run_sequence" ON "managed_deployment_event" USING btree ("run_id","sequence");--> statement-breakpoint
CREATE INDEX "managed_deployment_run_deployment" ON "managed_deployment_run" USING btree ("deployment_id");--> statement-breakpoint
CREATE INDEX "managed_deployment_org" ON "managed_deployment" USING btree ("org_id");--> statement-breakpoint
CREATE INDEX "managed_installer_change_created" ON "managed_installer_change" USING btree ("created_at");--> statement-breakpoint
CREATE INDEX "managed_installer_validation_expiry" ON "managed_installer_validation" USING btree ("expires_at");--> statement-breakpoint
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
CREATE INDEX "capability_usage_created" ON "capability_usage_event" USING btree ("created_at");--> statement-breakpoint
CREATE INDEX "capability_usage_object" ON "capability_usage_event" USING btree ("organization_id","kind","config_object_id","created_at");--> statement-breakpoint
CREATE INDEX "capability_usage_recent" ON "capability_usage_event" USING btree ("organization_id","created_at");--> statement-breakpoint
CREATE INDEX "capability_usage_member" ON "capability_usage_event" USING btree ("organization_id","org_membership_id","created_at");--> statement-breakpoint
CREATE INDEX "capability_usage_connection" ON "capability_usage_event" USING btree ("organization_id","kind","connection_id","created_at");--> statement-breakpoint
CREATE INDEX "capability_usage_plugin" ON "capability_usage_event" USING btree ("organization_id","plugin_id","created_at");--> statement-breakpoint
CREATE UNIQUE INDEX "capability_usage_rollups_bucket_dimension" ON "capability_usage_rollups" USING btree ("bucket_start","dimension_key");--> statement-breakpoint
CREATE INDEX "capability_usage_rollups_org_bucket" ON "capability_usage_rollups" USING btree ("organization_id","bucket_start");--> statement-breakpoint
CREATE INDEX "capability_usage_rollups_member" ON "capability_usage_rollups" USING btree ("organization_id","org_membership_id","bucket_start");--> statement-breakpoint
CREATE INDEX "capability_usage_rollups_object" ON "capability_usage_rollups" USING btree ("organization_id","kind","config_object_id","bucket_start");--> statement-breakpoint
CREATE INDEX "capability_usage_rollups_connection" ON "capability_usage_rollups" USING btree ("organization_id","kind","connection_id","bucket_start");--> statement-breakpoint
CREATE INDEX "capability_usage_rollups_plugin" ON "capability_usage_rollups" USING btree ("organization_id","plugin_id","bucket_start");--> statement-breakpoint
CREATE INDEX "desktop_policy_member_organization_id" ON "desktop_policy_member" USING btree ("organization_id");--> statement-breakpoint
CREATE INDEX "desktop_policy_member_org_member_id" ON "desktop_policy_member" USING btree ("org_member_id");--> statement-breakpoint
CREATE INDEX "desktop_policy_member_team_id" ON "desktop_policy_member" USING btree ("team_id");--> statement-breakpoint
CREATE UNIQUE INDEX "desktop_policy_member_policy_org_member" ON "desktop_policy_member" USING btree ("desktop_policy_id","org_member_id");--> statement-breakpoint
CREATE UNIQUE INDEX "desktop_policy_member_policy_team" ON "desktop_policy_member" USING btree ("desktop_policy_id","team_id");--> statement-breakpoint
CREATE UNIQUE INDEX "desktop_policy_org_external_key" ON "desktop_policy" USING btree ("organization_id","external_key");--> statement-breakpoint
CREATE INDEX "desktop_policy_created_by_member_id" ON "desktop_policy" USING btree ("created_by_org_member_id");--> statement-breakpoint
CREATE INDEX "desktop_policy_is_enabled" ON "desktop_policy" USING btree ("is_enabled");--> statement-breakpoint
CREATE INDEX "desktop_policy_priority" ON "desktop_policy" USING btree ("priority");--> statement-breakpoint
CREATE INDEX "desktop_policy_deleted_at" ON "desktop_policy" USING btree ("deleted_at");--> statement-breakpoint
CREATE UNIQUE INDEX "desktop_policy_org_default" ON "desktop_policy" USING btree ("organization_id","is_default");--> statement-breakpoint
CREATE UNIQUE INDEX "desktop_startup_report_org_attempt" ON "desktop_startup_report" USING btree ("organization_id","attempt_id");--> statement-breakpoint
CREATE INDEX "desktop_startup_report_org_observed" ON "desktop_startup_report" USING btree ("organization_id","observed_at");--> statement-breakpoint
CREATE INDEX "anonymous_inference_rate_expiry" ON "anonymous_inference_rate_buckets" USING btree ("expires_at");--> statement-breakpoint
CREATE UNIQUE INDEX "anonymous_inference_usage_identity_window" ON "anonymous_inference_usage_buckets" USING btree ("scope","identity_hash","window_type","window_start_at");--> statement-breakpoint
CREATE UNIQUE INDEX "anonymous_inference_usage_completion" ON "anonymous_inference_usage" USING btree ("completion_id");--> statement-breakpoint
CREATE INDEX "anonymous_inference_usage_principal_created" ON "anonymous_inference_usage" USING btree ("principal_hash","created_at");--> statement-breakpoint
CREATE INDEX "desktop_free_proof_nonce_expiry" ON "desktop_free_proof_nonces" USING btree ("expires_at");--> statement-breakpoint
CREATE INDEX "free_auto_org_founder_user" ON "free_auto_org_founder" USING btree ("founder_user_id");--> statement-breakpoint
CREATE INDEX "free_auto_safety_case_enforce" ON "free_auto_safety_case" USING btree ("identifier","state");--> statement-breakpoint
CREATE INDEX "free_auto_safety_case_queue" ON "free_auto_safety_case" USING btree ("state","issued_at");--> statement-breakpoint
CREATE INDEX "funded_model_suspension_user" ON "funded_model_suspension" USING btree ("user_id","released_at");--> statement-breakpoint
CREATE UNIQUE INDEX "gateway_request_logs_openwork_request_id" ON "gateway_request_logs" USING btree ("openwork_request_id");--> statement-breakpoint
CREATE INDEX "gateway_request_logs_org_route_started" ON "gateway_request_logs" USING btree ("organization_id","route","started_at");--> statement-breakpoint
CREATE INDEX "gateway_request_logs_member_started" ON "gateway_request_logs" USING btree ("org_membership_id","started_at");--> statement-breakpoint
CREATE INDEX "gateway_request_logs_provider_started" ON "gateway_request_logs" USING btree ("gateway_provider_id","started_at");--> statement-breakpoint
CREATE INDEX "gateway_request_logs_started_at" ON "gateway_request_logs" USING btree ("started_at");--> statement-breakpoint
CREATE UNIQUE INDEX "gateway_usage_rollups_bucket_dimension" ON "gateway_usage_rollups" USING btree ("granularity","bucket_start","dimension_key");--> statement-breakpoint
CREATE INDEX "gateway_usage_rollups_org_route_granularity_bucket" ON "gateway_usage_rollups" USING btree ("organization_id","route","granularity","bucket_start");--> statement-breakpoint
CREATE UNIQUE INDEX "inference_free_usage_identity_window" ON "inference_free_usage_buckets" USING btree ("identity_hash","window_start_at");--> statement-breakpoint
CREATE UNIQUE INDEX "inference_free_usage_completion" ON "inference_free_usage" USING btree ("completion_id");--> statement-breakpoint
CREATE INDEX "inference_free_usage_principal_created" ON "inference_free_usage" USING btree ("principal_hash","created_at");--> statement-breakpoint
CREATE INDEX "inference_free_usage_created_amount" ON "inference_free_usage" USING btree ("created_at","amount");--> statement-breakpoint
CREATE INDEX "inference_free_usage_desktop_created" ON "inference_free_usage" USING btree ("desktop_hash","created_at");--> statement-breakpoint
CREATE INDEX "inference_free_usage_org_created" ON "inference_free_usage" USING btree ("organization_id","created_at");--> statement-breakpoint
CREATE UNIQUE INDEX "inference_keys_key_hash" ON "inference_keys" USING btree ("key_hash");--> statement-breakpoint
CREATE INDEX "inference_keys_organization_id" ON "inference_keys" USING btree ("organization_id");--> statement-breakpoint
CREATE INDEX "inference_keys_org_membership_id" ON "inference_keys" USING btree ("org_membership_id");--> statement-breakpoint
CREATE INDEX "inference_keys_status" ON "inference_keys" USING btree ("status");--> statement-breakpoint
CREATE UNIQUE INDEX "inference_org_limit_policies_org_window_type" ON "inference_org_limit_policies" USING btree ("organization_id","window_type");--> statement-breakpoint
CREATE INDEX "inference_org_limit_policies_current_bucket_id" ON "inference_org_limit_policies" USING btree ("current_bucket_id");--> statement-breakpoint
CREATE INDEX "inference_org_upstream_provider_keys_external_key_hash" ON "inference_org_upstream_provider_keys" USING btree ("external_key_hash");--> statement-breakpoint
CREATE UNIQUE INDEX "inference_org_upstream_provider_keys_org_provider" ON "inference_org_upstream_provider_keys" USING btree ("organization_id","provider");--> statement-breakpoint
CREATE INDEX "inference_org_upstream_provider_keys_status" ON "inference_org_upstream_provider_keys" USING btree ("status");--> statement-breakpoint
CREATE INDEX "inference_org_usage_buckets_org_window" ON "inference_org_usage_buckets" USING btree ("organization_id","window_start_at","window_end_at");--> statement-breakpoint
CREATE INDEX "inference_org_usage_buckets_policy_window" ON "inference_org_usage_buckets" USING btree ("policy_id","window_start_at","window_end_at");--> statement-breakpoint
CREATE INDEX "inference_usage_ledger_bucket_charges_bucket_id" ON "inference_usage_ledger_bucket_charges" USING btree ("bucket_id");--> statement-breakpoint
CREATE UNIQUE INDEX "inference_usage_ledger_bucket_charges_entry_bucket" ON "inference_usage_ledger_bucket_charges" USING btree ("ledger_entry_id","bucket_id");--> statement-breakpoint
CREATE INDEX "inference_usage_ledger_entries_organization_id" ON "inference_usage_ledger_entries" USING btree ("organization_id");--> statement-breakpoint
CREATE INDEX "inference_usage_ledger_entries_org_membership_id" ON "inference_usage_ledger_entries" USING btree ("org_membership_id");--> statement-breakpoint
CREATE INDEX "inference_usage_ledger_entries_inference_key_id" ON "inference_usage_ledger_entries" USING btree ("inference_key_id");--> statement-breakpoint
CREATE UNIQUE INDEX "inference_usage_ledger_entries_external_event_id" ON "inference_usage_ledger_entries" USING btree ("external_event_id");--> statement-breakpoint
CREATE UNIQUE INDEX "inference_usage_ledger_entries_job_event_type" ON "inference_usage_ledger_entries" USING btree ("external_job_id","event_type");--> statement-breakpoint
CREATE INDEX "free_auto_limit_time" ON "free_auto_limit_events" USING btree ("exhausted_at","id");--> statement-breakpoint
CREATE INDEX "free_auto_limit_subject" ON "free_auto_limit_events" USING btree ("audience","subject_hash","exhausted_at");--> statement-breakpoint
CREATE INDEX "free_auto_limit_user" ON "free_auto_limit_events" USING btree ("user_id","exhausted_at");--> statement-breakpoint
CREATE INDEX "free_auto_limit_org" ON "free_auto_limit_events" USING btree ("organization_id");--> statement-breakpoint
CREATE INDEX "free_auto_purchase_user_start" ON "free_auto_purchases" USING btree ("user_id","started_at");--> statement-breakpoint
CREATE INDEX "free_auto_purchase_org" ON "free_auto_purchases" USING btree ("organization_id");--> statement-breakpoint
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
CREATE UNIQUE INDEX "gateway_api_keys_key_hash" ON "gateway_api_keys" USING btree ("key_hash");--> statement-breakpoint
CREATE INDEX "gateway_api_keys_org_status" ON "gateway_api_keys" USING btree ("organization_id","status");--> statement-breakpoint
CREATE INDEX "gateway_api_keys_member_status" ON "gateway_api_keys" USING btree ("org_membership_id","status");--> statement-breakpoint
CREATE INDEX "gateway_credential_sets_provider_id" ON "gateway_credential_sets" USING btree ("gateway_provider_id");--> statement-breakpoint
CREATE UNIQUE INDEX "gateway_keys_org_member" ON "gateway_keys" USING btree ("organization_id","org_membership_id");--> statement-breakpoint
CREATE UNIQUE INDEX "gateway_keys_key_hash" ON "gateway_keys" USING btree ("key_hash");--> statement-breakpoint
CREATE INDEX "gateway_keys_org_membership_id" ON "gateway_keys" USING btree ("org_membership_id");--> statement-breakpoint
CREATE INDEX "gateway_keys_status" ON "gateway_keys" USING btree ("status");--> statement-breakpoint
CREATE INDEX "gateway_litellm_issued_keys_member" ON "gateway_litellm_issued_keys" USING btree ("org_membership_id");--> statement-breakpoint
CREATE UNIQUE INDEX "gateway_model_group_models_group_model" ON "gateway_model_group_models" USING btree ("model_group_id","gateway_provider_model_id");--> statement-breakpoint
CREATE INDEX "gateway_model_group_models_model_id" ON "gateway_model_group_models" USING btree ("gateway_provider_model_id");--> statement-breakpoint
CREATE INDEX "gateway_model_groups_provider_id" ON "gateway_model_groups" USING btree ("gateway_provider_id");--> statement-breakpoint
CREATE INDEX "gateway_provider_access_org_membership_id" ON "gateway_provider_access" USING btree ("org_membership_id");--> statement-breakpoint
CREATE INDEX "gateway_provider_access_team_id" ON "gateway_provider_access" USING btree ("team_id");--> statement-breakpoint
CREATE INDEX "gateway_provider_access_credential_set_id" ON "gateway_provider_access" USING btree ("credential_set_id");--> statement-breakpoint
CREATE INDEX "gateway_provider_access_model_group_id" ON "gateway_provider_access" USING btree ("model_group_id");--> statement-breakpoint
CREATE UNIQUE INDEX "gateway_provider_access_audience_group_set" ON "gateway_provider_access" USING btree ("gateway_provider_id","audience_key","model_group_id","credential_set_id");--> statement-breakpoint
CREATE UNIQUE INDEX "gateway_provider_credentials_set_subject" ON "gateway_provider_credentials" USING btree ("credential_set_id","subject");--> statement-breakpoint
CREATE INDEX "gateway_provider_credentials_provider_id" ON "gateway_provider_credentials" USING btree ("gateway_provider_id");--> statement-breakpoint
CREATE INDEX "gateway_provider_credentials_org_membership_id" ON "gateway_provider_credentials" USING btree ("org_membership_id");--> statement-breakpoint
CREATE INDEX "gateway_provider_credentials_organization_id" ON "gateway_provider_credentials" USING btree ("organization_id");--> statement-breakpoint
CREATE INDEX "gateway_provider_models_model_id" ON "gateway_provider_models" USING btree ("model_id");--> statement-breakpoint
CREATE UNIQUE INDEX "gateway_provider_models_provider_model" ON "gateway_provider_models" USING btree ("gateway_provider_id","model_id");--> statement-breakpoint
CREATE UNIQUE INDEX "gateway_provider_oauth_states_state" ON "gateway_provider_oauth_states" USING btree ("state");--> statement-breakpoint
CREATE INDEX "gateway_provider_oauth_states_expires_at" ON "gateway_provider_oauth_states" USING btree ("expires_at");--> statement-breakpoint
CREATE INDEX "gateway_provider_oauth_states_set_member" ON "gateway_provider_oauth_states" USING btree ("credential_set_id","org_membership_id");--> statement-breakpoint
CREATE INDEX "gateway_providers_organization_id" ON "gateway_providers" USING btree ("organization_id");--> statement-breakpoint
CREATE INDEX "gateway_providers_org_provider_id" ON "gateway_providers" USING btree ("organization_id","provider_id");--> statement-breakpoint
CREATE INDEX "gateway_truefoundry_users_member" ON "gateway_truefoundry_users" USING btree ("org_membership_id");--> statement-breakpoint
CREATE INDEX "desktop_connect_grant_install_link_id" ON "desktop_connect_grant" USING btree ("install_link_id");--> statement-breakpoint
CREATE INDEX "desktop_connect_grant_expires_at" ON "desktop_connect_grant" USING btree ("expires_at");--> statement-breakpoint
CREATE INDEX "desktop_handoff_grant_user_id" ON "desktop_handoff_grant" USING btree ("user_id");--> statement-breakpoint
CREATE INDEX "desktop_handoff_grant_expires_at" ON "desktop_handoff_grant" USING btree ("expires_at");--> statement-breakpoint
CREATE UNIQUE INDEX "install_link_token_hash" ON "install_link" USING btree ("token_hash");--> statement-breakpoint
CREATE INDEX "install_link_organization_id" ON "install_link" USING btree ("organization_id");--> statement-breakpoint
CREATE INDEX "install_link_created_by_user_id" ON "install_link" USING btree ("created_by_user_id");--> statement-breakpoint
CREATE INDEX "install_link_revoked_at" ON "install_link" USING btree ("revoked_at");--> statement-breakpoint
CREATE INDEX "install_link_expires_at" ON "install_link" USING btree ("expires_at");--> statement-breakpoint
CREATE INDEX "invitation_organization_id" ON "invitation" USING btree ("organization_id");--> statement-breakpoint
CREATE INDEX "invitation_email" ON "invitation" USING btree ("email");--> statement-breakpoint
CREATE INDEX "invitation_status" ON "invitation" USING btree ("status");--> statement-breakpoint
CREATE INDEX "invitation_team_id" ON "invitation" USING btree ("team_id");--> statement-breakpoint
CREATE INDEX "invitation_inviter_id" ON "invitation" USING btree ("inviter_id");--> statement-breakpoint
CREATE INDEX "invitation_org_member_id" ON "invitation" USING btree ("org_member_id");--> statement-breakpoint
CREATE INDEX "invitation_created_at" ON "invitation" USING btree ("created_at");--> statement-breakpoint
CREATE UNIQUE INDEX "invitation_invite_token" ON "invitation" USING btree ("invite_token");--> statement-breakpoint
CREATE INDEX "member_user_id" ON "member" USING btree ("user_id");--> statement-breakpoint
CREATE INDEX "member_invite_id" ON "member" USING btree ("invite_id");--> statement-breakpoint
CREATE INDEX "member_invited_by_org_member" ON "member" USING btree ("invited_by_org_member");--> statement-breakpoint
CREATE INDEX "member_removed_at" ON "member" USING btree ("removed_at");--> statement-breakpoint
CREATE INDEX "member_removed_by_org_member" ON "member" USING btree ("removed_by_org_member");--> statement-breakpoint
CREATE UNIQUE INDEX "member_organization_user" ON "member" USING btree ("organization_id","user_id");--> statement-breakpoint
CREATE UNIQUE INDEX "organization_brand_asset_version" ON "organization_brand_asset" USING btree ("organization_id","kind","version","extension");--> statement-breakpoint
CREATE UNIQUE INDEX "organization_role_name" ON "organization_role" USING btree ("organization_id","role");--> statement-breakpoint
CREATE UNIQUE INDEX "organization_slug" ON "organization" USING btree ("slug");--> statement-breakpoint
CREATE INDEX "organization_created_at_id" ON "organization" USING btree ("created_at","id");--> statement-breakpoint
CREATE INDEX "workspace_bootstrap_organization_id" ON "workspace_bootstrap" USING btree ("organization_id");--> statement-breakpoint
CREATE INDEX "workspace_bootstrap_agent_user_id" ON "workspace_bootstrap" USING btree ("agent_user_id");--> statement-breakpoint
CREATE INDEX "workspace_bootstrap_status" ON "workspace_bootstrap" USING btree ("status");--> statement-breakpoint
CREATE INDEX "workspace_bootstrap_expires_at" ON "workspace_bootstrap" USING btree ("expires_at");--> statement-breakpoint
CREATE UNIQUE INDEX "workspace_claim_code_user_code_hash" ON "workspace_claim_code" USING btree ("user_code_hash");--> statement-breakpoint
CREATE INDEX "workspace_claim_code_bootstrap_id" ON "workspace_claim_code" USING btree ("bootstrap_id");--> statement-breakpoint
CREATE INDEX "workspace_claim_code_state" ON "workspace_claim_code" USING btree ("state");--> statement-breakpoint
CREATE UNIQUE INDEX "workspace_claim_token_hash" ON "workspace_claim" USING btree ("token_hash");--> statement-breakpoint
CREATE INDEX "workspace_claim_bootstrap_id" ON "workspace_claim" USING btree ("bootstrap_id");--> statement-breakpoint
CREATE INDEX "workspace_claim_organization_id" ON "workspace_claim" USING btree ("organization_id");--> statement-breakpoint
CREATE INDEX "workspace_claim_status" ON "workspace_claim" USING btree ("status");--> statement-breakpoint
CREATE INDEX "workspace_claim_expires_at" ON "workspace_claim" USING btree ("expires_at");--> statement-breakpoint
CREATE INDEX "feature_change_org_feature_time" ON "feature_change" USING btree ("organization_id","feature_key","created_at");--> statement-breakpoint
CREATE INDEX "feature_change_scope_feature_time" ON "feature_change" USING btree ("scope","feature_key","created_at");--> statement-breakpoint
CREATE INDEX "feature_usage_org_feature" ON "feature_usage" USING btree ("organization_id","feature_key","last_used_at");--> statement-breakpoint
CREATE UNIQUE INDEX "organization_grant_request" ON "organization_grant" USING btree ("organization_id","request_id");--> statement-breakpoint
CREATE INDEX "organization_grant_active" ON "organization_grant" USING btree ("organization_id","feature","revoked_at","starts_at");--> statement-breakpoint
CREATE UNIQUE INDEX "sandbox_organization_organization" ON "sandbox_organization" USING btree ("organization_id");--> statement-breakpoint
CREATE UNIQUE INDEX "sandbox_organization_join_token" ON "sandbox_organization" USING btree ("join_token");--> statement-breakpoint
CREATE INDEX "permission_set_member_organization_id" ON "permission_set_member" USING btree ("organization_id");--> statement-breakpoint
CREATE INDEX "permission_set_member_org_membership_id" ON "permission_set_member" USING btree ("org_membership_id");--> statement-breakpoint
CREATE UNIQUE INDEX "permission_set_member_set_member" ON "permission_set_member" USING btree ("permission_set_id","org_membership_id");--> statement-breakpoint
CREATE INDEX "permission_set_permission_set_key_created" ON "permission_set_permission" USING btree ("permission_set_id","permission_key","created_at","id");--> statement-breakpoint
CREATE INDEX "permission_set_permission_organization_id" ON "permission_set_permission" USING btree ("organization_id");--> statement-breakpoint
CREATE INDEX "permission_set_organization_id" ON "permission_set" USING btree ("organization_id");--> statement-breakpoint
CREATE UNIQUE INDEX "permission_set_org_default_key" ON "permission_set" USING btree ("organization_id","default_key");--> statement-breakpoint
CREATE INDEX "permission_set_team_organization_id" ON "permission_set_team" USING btree ("organization_id");--> statement-breakpoint
CREATE INDEX "permission_set_team_team_id" ON "permission_set_team" USING btree ("team_id");--> statement-breakpoint
CREATE UNIQUE INDEX "permission_set_team_set_team" ON "permission_set_team" USING btree ("permission_set_id","team_id");--> statement-breakpoint
CREATE INDEX "remote_mcp_app_organization_id" ON "remote_mcp_app" USING btree ("organization_id");--> statement-breakpoint
CREATE UNIQUE INDEX "remote_mcp_app_plugin_id" ON "remote_mcp_app" USING btree ("plugin_id");--> statement-breakpoint
CREATE INDEX "remote_mcp_app_active_version_id" ON "remote_mcp_app" USING btree ("active_version_id");--> statement-breakpoint
CREATE INDEX "remote_mcp_app_status" ON "remote_mcp_app" USING btree ("status");--> statement-breakpoint
CREATE UNIQUE INDEX "remote_session_command_idempotency_key" ON "remote_session_command" USING btree ("idempotency_key");--> statement-breakpoint
CREATE INDEX "remote_session_command_owner_status" ON "remote_session_command" USING btree ("org_id","owner_member_id","status");--> statement-breakpoint
CREATE INDEX "remote_session_command_status_expires" ON "remote_session_command" USING btree ("status","expires_at");--> statement-breakpoint
CREATE INDEX "remote_session_command_creator_session" ON "remote_session_command" USING btree ("org_id","created_by_user_id","session_id");--> statement-breakpoint
CREATE INDEX "remote_session_command_parent" ON "remote_session_command" USING btree ("org_id","created_by_user_id","parent_session_id");--> statement-breakpoint
CREATE INDEX "remote_session_request_runner_status" ON "remote_session_request" USING btree ("org_id","owner_member_id","target_runner_id","status");--> statement-breakpoint
CREATE INDEX "remote_session_request_status_expires" ON "remote_session_request" USING btree ("status","expires_at");--> statement-breakpoint
CREATE INDEX "remote_session_tail_expires" ON "remote_session_tail" USING btree ("expires_at");--> statement-breakpoint
CREATE INDEX "remote_session_tail_command" ON "remote_session_tail" USING btree ("command_id");--> statement-breakpoint
CREATE INDEX "remote_session_tail_runner" ON "remote_session_tail" USING btree ("org_id","owner_member_id","runner_id");--> statement-breakpoint
CREATE INDEX "remote_session_tail_member" ON "remote_session_tail" USING btree ("org_id","owner_member_id");--> statement-breakpoint
CREATE UNIQUE INDEX "scim_group_member_group_remote_user" ON "scim_group_member" USING btree ("group_id","remote_user_id");--> statement-breakpoint
CREATE UNIQUE INDEX "scim_group_member_membership_key" ON "scim_group_member" USING btree ("membership_key");--> statement-breakpoint
CREATE INDEX "scim_group_member_user_id" ON "scim_group_member" USING btree ("user_id");--> statement-breakpoint
CREATE INDEX "scim_group_member_org_membership_id" ON "scim_group_member" USING btree ("org_membership_id");--> statement-breakpoint
CREATE INDEX "scim_group_member_team_member_id" ON "scim_group_member" USING btree ("team_member_id");--> statement-breakpoint
CREATE INDEX "scim_group_member_provider_org" ON "scim_group_member" USING btree ("provider_id","organization_id");--> statement-breakpoint
CREATE UNIQUE INDEX "scim_group_role_grant_role_grant_key" ON "scim_group_role_grant" USING btree ("role_grant_key");--> statement-breakpoint
CREATE INDEX "scim_group_role_grant_group_id" ON "scim_group_role_grant" USING btree ("group_id");--> statement-breakpoint
CREATE INDEX "scim_group_role_grant_provider_org" ON "scim_group_role_grant" USING btree ("provider_id","organization_id");--> statement-breakpoint
CREATE INDEX "scim_group_role_grant_user_id" ON "scim_group_role_grant" USING btree ("user_id");--> statement-breakpoint
CREATE UNIQUE INDEX "scim_group_role_role_key" ON "scim_group_role" USING btree ("role_key");--> statement-breakpoint
CREATE INDEX "scim_group_role_group_id" ON "scim_group_role" USING btree ("group_id");--> statement-breakpoint
CREATE UNIQUE INDEX "scim_group_scim_group_id" ON "scim_group" USING btree ("scim_group_id");--> statement-breakpoint
CREATE UNIQUE INDEX "scim_group_provider_external_id" ON "scim_group" USING btree ("provider_id","external_id");--> statement-breakpoint
CREATE UNIQUE INDEX "scim_group_external_id_key" ON "scim_group" USING btree ("external_id_key");--> statement-breakpoint
CREATE UNIQUE INDEX "scim_group_team_id" ON "scim_group" USING btree ("team_id");--> statement-breakpoint
CREATE INDEX "scim_group_organization_id" ON "scim_group" USING btree ("organization_id");--> statement-breakpoint
CREATE UNIQUE INDEX "scim_user_tombstone_org_user" ON "scim_user_tombstone" USING btree ("organization_id","deprovisioned_user_id");--> statement-breakpoint
CREATE INDEX "scim_user_tombstone_org_external_id" ON "scim_user_tombstone" USING btree ("organization_id","external_id");--> statement-breakpoint
CREATE INDEX "scim_user_tombstone_org_email" ON "scim_user_tombstone" USING btree ("organization_id","email");--> statement-breakpoint
CREATE UNIQUE INDEX "automation_revision_version" ON "automation_revision" USING btree ("automation_id","version");--> statement-breakpoint
CREATE UNIQUE INDEX "automation_run_event_sequence" ON "automation_run_event" USING btree ("run_id","attempt","sequence");--> statement-breakpoint
CREATE UNIQUE INDEX "automation_run_engine_event" ON "automation_run_event" USING btree ("run_id","engine_idempotency_key");--> statement-breakpoint
CREATE INDEX "automation_run_event_created" ON "automation_run_event" USING btree ("run_id","attempt","created_at");--> statement-breakpoint
CREATE UNIQUE INDEX "automation_run_occurrence" ON "automation_run" USING btree ("idempotency_key");--> statement-breakpoint
CREATE UNIQUE INDEX "automation_run_cloud_thread" ON "automation_run" USING btree ("cloud_thread_id");--> statement-breakpoint
CREATE INDEX "automation_run_claimable" ON "automation_run" USING btree ("status","lease_expires_at");--> statement-breakpoint
CREATE INDEX "automation_run_history" ON "automation_run" USING btree ("automation_id","created_at");--> statement-breakpoint
CREATE INDEX "automation_runner_notification_owner_cursor" ON "automation_runner_notification" USING btree ("organization_id","owner_member_id","id");--> statement-breakpoint
CREATE INDEX "automation_runner_owner_seen" ON "automation_runner" USING btree ("organization_id","owner_member_id","last_seen_at");--> statement-breakpoint
CREATE INDEX "automation_share_automation" ON "automation_share" USING btree ("automation_id");--> statement-breakpoint
CREATE INDEX "automation_share_org_member" ON "automation_share" USING btree ("organization_id","org_membership_id");--> statement-breakpoint
CREATE INDEX "automation_share_org_team" ON "automation_share" USING btree ("organization_id","team_id");--> statement-breakpoint
CREATE UNIQUE INDEX "automation_share_member" ON "automation_share" USING btree ("automation_id","org_membership_id");--> statement-breakpoint
CREATE UNIQUE INDEX "automation_share_team" ON "automation_share" USING btree ("automation_id","team_id");--> statement-breakpoint
CREATE INDEX "automation_org_owner_state" ON "automation" USING btree ("organization_id","owner_member_id","state");--> statement-breakpoint
CREATE INDEX "automation_due" ON "automation" USING btree ("state","next_due_at");--> statement-breakpoint
CREATE INDEX "automation_agent" ON "automation" USING btree ("agent_id");--> statement-breakpoint
CREATE UNIQUE INDEX "personal_agent_audience_key" ON "personal_agent_audience" USING btree ("agent_id","audience_key");--> statement-breakpoint
CREATE INDEX "personal_agent_audience_org_team" ON "personal_agent_audience" USING btree ("organization_id","team_id");--> statement-breakpoint
CREATE UNIQUE INDEX "personal_agent_chat_member_workspace" ON "personal_agent_chat" USING btree ("agent_id","member_id","workspace_id");--> statement-breakpoint
CREATE UNIQUE INDEX "personal_agent_chat_turn_client_message" ON "personal_agent_chat_turn" USING btree ("conversation_id","client_message_id");--> statement-breakpoint
CREATE INDEX "personal_agent_chat_turn_status" ON "personal_agent_chat_turn" USING btree ("conversation_id","status","created_at");--> statement-breakpoint
CREATE INDEX "personal_agent_chat_turn_history" ON "personal_agent_chat_turn" USING btree ("conversation_id","created_at","id");--> statement-breakpoint
CREATE UNIQUE INDEX "personal_agent_conversation_member" ON "personal_agent_conversation" USING btree ("organization_id","agent_id","member_id");--> statement-breakpoint
CREATE INDEX "personal_agent_event_org_created" ON "personal_agent_event" USING btree ("organization_id","created_at");--> statement-breakpoint
CREATE INDEX "personal_agent_event_agent" ON "personal_agent_event" USING btree ("agent_id","created_at");--> statement-breakpoint
CREATE INDEX "personal_agent_memory_org" ON "personal_agent_memory" USING btree ("organization_id");--> statement-breakpoint
CREATE INDEX "personal_agent_request_agent_status" ON "personal_agent_request" USING btree ("agent_id","status");--> statement-breakpoint
CREATE UNIQUE INDEX "personal_agent_revision_version" ON "personal_agent_revision" USING btree ("agent_id","version");--> statement-breakpoint
CREATE INDEX "personal_agent_routine_state_agent" ON "personal_agent_routine_state" USING btree ("agent_id");--> statement-breakpoint
CREATE UNIQUE INDEX "personal_agent_share_member" ON "personal_agent_share" USING btree ("agent_id","member_id");--> statement-breakpoint
CREATE INDEX "personal_agent_share_org_member" ON "personal_agent_share" USING btree ("organization_id","member_id");--> statement-breakpoint
CREATE UNIQUE INDEX "personal_agent_shared_login_connection" ON "personal_agent_shared_login" USING btree ("agent_id","connection_id");--> statement-breakpoint
CREATE INDEX "personal_agent_shared_login_member" ON "personal_agent_shared_login" USING btree ("organization_id","member_id");--> statement-breakpoint
CREATE INDEX "personal_agent_org_owner_state" ON "personal_agent" USING btree ("organization_id","owner_member_id","state");--> statement-breakpoint
CREATE UNIQUE INDEX "personal_agent_idempotency" ON "personal_agent" USING btree ("organization_id","created_by_member_id","idempotency_key");--> statement-breakpoint
CREATE INDEX "tool_approval_member_status" ON "tool_approval" USING btree ("organization_id","requested_by_member_id","status");--> statement-breakpoint
CREATE INDEX "tool_approval_context_status" ON "tool_approval" USING btree ("organization_id","context_kind","context_id","status");--> statement-breakpoint
CREATE INDEX "tool_permission_rule_subject" ON "tool_permission_rule" USING btree ("organization_id","subject_kind","subject_id","connection_id");--> statement-breakpoint
CREATE INDEX "tool_permission_rule_connection" ON "tool_permission_rule" USING btree ("organization_id","connection_id");--> statement-breakpoint
CREATE INDEX "artifact_view_revision_view_created" ON "artifact_view_revision" USING btree ("artifact_view_id","created_at");--> statement-breakpoint
CREATE INDEX "artifact_view_revision_org_status" ON "artifact_view_revision" USING btree ("organization_id","build_status");--> statement-breakpoint
CREATE INDEX "artifact_view_org_script" ON "artifact_view" USING btree ("organization_id","config_object_id");--> statement-breakpoint
CREATE INDEX "artifact_view_org_owner" ON "artifact_view" USING btree ("organization_id","owner_member_id");--> statement-breakpoint
CREATE INDEX "artifact_view_active_revision" ON "artifact_view" USING btree ("active_revision_id");--> statement-breakpoint
CREATE INDEX "workflow_run_org_created" ON "workflow_run" USING btree ("organization_id","created_at");--> statement-breakpoint
CREATE INDEX "workflow_run_automation" ON "workflow_run" USING btree ("automation_run_id");--> statement-breakpoint
CREATE INDEX "workflow_run_artifact_history" ON "workflow_run" USING btree ("config_object_id","finished_at");--> statement-breakpoint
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
CREATE INDEX "org_subscriptions_customer_id" ON "org_subscriptions" USING btree ("stripe_customer_id");--> statement-breakpoint
CREATE UNIQUE INDEX "org_subscriptions_subscription_id" ON "org_subscriptions" USING btree ("stripe_subscription_id");--> statement-breakpoint
CREATE UNIQUE INDEX "org_subscriptions_org_type" ON "org_subscriptions" USING btree ("organization_id","type");--> statement-breakpoint
CREATE INDEX "org_subscriptions_status" ON "org_subscriptions" USING btree ("status");--> statement-breakpoint
CREATE INDEX "team_member_org_membership_id" ON "team_member" USING btree ("org_membership_id");--> statement-breakpoint
CREATE INDEX "team_member_user_id" ON "team_member" USING btree ("user_id");--> statement-breakpoint
CREATE UNIQUE INDEX "team_member_membership_key" ON "team_member" USING btree ("membership_key");--> statement-breakpoint
CREATE UNIQUE INDEX "team_member_team_org_membership" ON "team_member" USING btree ("team_id","org_membership_id");--> statement-breakpoint
CREATE UNIQUE INDEX "team_org_external_key" ON "team" USING btree ("organization_id","external_key");--> statement-breakpoint
CREATE UNIQUE INDEX "team_organization_name" ON "team" USING btree ("organization_id","name");--> statement-breakpoint
CREATE UNIQUE INDEX "temp_file_upload_token_hash" ON "temp_file" USING btree ("upload_token_hash");--> statement-breakpoint
CREATE UNIQUE INDEX "temp_file_download_token_hash" ON "temp_file" USING btree ("download_token_hash");--> statement-breakpoint
CREATE INDEX "temp_file_organization_id" ON "temp_file" USING btree ("organization_id");--> statement-breakpoint
CREATE INDEX "temp_file_expires_at" ON "temp_file" USING btree ("expires_at");--> statement-breakpoint
CREATE INDEX "audit_event_org_id" ON "audit_event" USING btree ("org_id");--> statement-breakpoint
CREATE INDEX "audit_event_worker_id" ON "audit_event" USING btree ("worker_id");--> statement-breakpoint
CREATE UNIQUE INDEX "audit_event_org_sequence" ON "audit_event" USING btree ("org_id","sequence");--> statement-breakpoint
CREATE UNIQUE INDEX "audit_event_idempotency" ON "audit_event" USING btree ("org_id","operation_id","idempotency_key");--> statement-breakpoint
CREATE INDEX "audit_event_operation_sequence" ON "audit_event" USING btree ("org_id","operation_id","sequence");--> statement-breakpoint
CREATE UNIQUE INDEX "cloud_runtime_instance_worker_id" ON "cloud_runtime_instance" USING btree ("worker_id");--> statement-breakpoint
CREATE INDEX "cloud_runtime_instance_provider" ON "cloud_runtime_instance" USING btree ("provider_id");--> statement-breakpoint
CREATE UNIQUE INDEX "daytona_sandbox_worker_id" ON "daytona_sandbox" USING btree ("worker_id");--> statement-breakpoint
CREATE UNIQUE INDEX "daytona_sandbox_sandbox_id" ON "daytona_sandbox" USING btree ("sandbox_id");--> statement-breakpoint
CREATE INDEX "worker_bundle_worker_id" ON "worker_bundle" USING btree ("worker_id");--> statement-breakpoint
CREATE INDEX "worker_instance_worker_id" ON "worker_instance" USING btree ("worker_id");--> statement-breakpoint
CREATE INDEX "worker_org_id" ON "worker" USING btree ("org_id");--> statement-breakpoint
CREATE INDEX "worker_created_by_user_id" ON "worker" USING btree ("created_by_user_id");--> statement-breakpoint
CREATE INDEX "worker_status" ON "worker" USING btree ("status");--> statement-breakpoint
CREATE INDEX "worker_last_heartbeat_at" ON "worker" USING btree ("last_heartbeat_at");--> statement-breakpoint
CREATE INDEX "worker_last_active_at" ON "worker" USING btree ("last_active_at");--> statement-breakpoint
CREATE INDEX "worker_claimable_updated" ON "worker" USING btree ("destination","sandbox_backend","status","updated_at");--> statement-breakpoint
CREATE INDEX "worker_token_worker_id" ON "worker_token" USING btree ("worker_id");--> statement-breakpoint
CREATE UNIQUE INDEX "worker_token_token" ON "worker_token" USING btree ("token");--> statement-breakpoint
CREATE UNIQUE INDEX "admin_allowlist_email" ON "admin_allowlist" USING btree ("email");--> statement-breakpoint
CREATE UNIQUE INDEX "rate_limit_key" ON "rate_limit" USING btree ("key");--> statement-breakpoint
CREATE INDEX "telemetry_event_org_id_type_ts" ON "telemetry_event" USING btree ("org_id","event_type","event_timestamp");--> statement-breakpoint
CREATE INDEX "telemetry_event_org_id_member_id" ON "telemetry_event" USING btree ("org_id","member_id");--> statement-breakpoint
CREATE INDEX "telemetry_event_member_ts" ON "telemetry_event" USING btree ("member_id","event_timestamp");--> statement-breakpoint
CREATE INDEX "telemetry_event_org_session_ts" ON "telemetry_event" USING btree ("org_id","session_id","event_timestamp");--> statement-breakpoint
CREATE INDEX "telemetry_event_org_ts_window" ON "telemetry_event" USING btree ("org_id","event_timestamp","event_type","member_id","session_id","source","duration_ms");--> statement-breakpoint
CREATE INDEX "telemetry_event_ts_window" ON "telemetry_event" USING btree ("event_timestamp","event_type","source","member_id","session_id");--> statement-breakpoint
CREATE UNIQUE INDEX "telemetry_session_dimension_org_source_session_type" ON "telemetry_session_dimension" USING btree ("org_id","source","session_id","dimension_type");--> statement-breakpoint
CREATE INDEX "telemetry_session_dimension_filter" ON "telemetry_session_dimension" USING btree ("org_id","dimension_type","dimension_value","session_id");--> statement-breakpoint
CREATE INDEX "slack_assistant_desktop_handoff_queue" ON "slack_assistant_desktop_handoff" USING btree ("posted_outcome","available_at");--> statement-breakpoint
CREATE INDEX "slack_assistant_event_queue" ON "slack_assistant_event" USING btree ("status","available_at");--> statement-breakpoint
CREATE INDEX "slack_assistant_event_actor" ON "slack_assistant_event" USING btree ("connection_id","slack_user_id","created_at");--> statement-breakpoint
CREATE UNIQUE INDEX "slack_assistant_identity_actor" ON "slack_assistant_identity" USING btree ("connection_id","team_id","slack_user_id");--> statement-breakpoint
CREATE UNIQUE INDEX "slack_assistant_identity_member" ON "slack_assistant_identity" USING btree ("connection_id","member_id");--> statement-breakpoint
CREATE UNIQUE INDEX "slack_assistant_team" ON "slack_assistant_installation" USING btree ("team_id");--> statement-breakpoint
CREATE INDEX "slack_assistant_oauth_expiry" ON "slack_assistant_oauth_state" USING btree ("expires_at");--> statement-breakpoint
CREATE INDEX "slack_assistant_run_token_expiry" ON "slack_assistant_run_token" USING btree ("expires_at");--> statement-breakpoint
CREATE INDEX "slack_assistant_thread_member" ON "slack_assistant_thread" USING btree ("connection_id","member_id");--> statement-breakpoint
CREATE UNIQUE INDEX "headless_resume_grant_token_hash" ON "headless_resume_grant" USING btree ("token_hash");--> statement-breakpoint
CREATE INDEX "headless_resume_grant_member" ON "headless_resume_grant" USING btree ("user_id","organization_id");--> statement-breakpoint
CREATE INDEX "headless_resume_grant_expires_at" ON "headless_resume_grant" USING btree ("expires_at");--> statement-breakpoint
CREATE INDEX "headless_session_index_org" ON "headless_session_index" USING btree ("org_id");--> statement-breakpoint
CREATE INDEX "headless_session_index_org_member" ON "headless_session_index" USING btree ("org_id","member_id");--> statement-breakpoint
CREATE INDEX "headless_session_index_org_updated" ON "headless_session_index" USING btree ("org_id","updated_at");--> statement-breakpoint
CREATE UNIQUE INDEX "organization_web_origin_org_origin" ON "organization_web_origin" USING btree ("organization_id","origin");--> statement-breakpoint
CREATE INDEX "organization_web_origin_origin" ON "organization_web_origin" USING btree ("origin");--> statement-breakpoint
CREATE INDEX "lifecycle_email_recipient" ON "lifecycle_email" USING btree ("recipient");--> statement-breakpoint
CREATE UNIQUE INDEX "account_follow_up_action_request" ON "account_follow_up_action" USING btree ("organization_id","request_id");--> statement-breakpoint
CREATE INDEX "account_follow_up_action_org_time" ON "account_follow_up_action" USING btree ("organization_id","occurred_at");--> statement-breakpoint
CREATE INDEX "account_follow_up_action_time" ON "account_follow_up_action" USING btree ("occurred_at");--> statement-breakpoint
CREATE INDEX "account_follow_up_due" ON "account_follow_up" USING btree ("stage","next_follow_up_at");--> statement-breakpoint
CREATE INDEX "agent_delivery_member" ON "agent_delivery" USING btree ("member_id","created_at");--> statement-breakpoint
CREATE INDEX "agent_instance_due" ON "agent_instance" USING btree ("next_wake_at");--> statement-breakpoint
CREATE INDEX "agent_instance_org" ON "agent_instance" USING btree ("organization_id");--> statement-breakpoint
CREATE INDEX "agent_member_check_member" ON "agent_member_check" USING btree ("member_id","checked_at");--> statement-breakpoint
CREATE INDEX "agent_member_check_time" ON "agent_member_check" USING btree ("checked_at");--> statement-breakpoint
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
CREATE INDEX "mcp_registration_event_issuer_created" ON "mcp_registration_event" USING btree ("issuer","created_at");--> statement-breakpoint
CREATE INDEX "mcp_registration_event_created" ON "mcp_registration_event" USING btree ("created_at");--> statement-breakpoint
CREATE UNIQUE INDEX "mcp_registration_status_issuer" ON "mcp_registration_status" USING btree ("issuer");--> statement-breakpoint
CREATE INDEX "mcp_registration_status_status" ON "mcp_registration_status" USING btree ("status");--> statement-breakpoint
CREATE UNIQUE INDEX "feature_intro_state_member_key" ON "feature_intro_state" USING btree ("organization_id","member_id","intro_key");--> statement-breakpoint
CREATE INDEX "feature_intro_state_member" ON "feature_intro_state" USING btree ("organization_id","member_id");--> statement-breakpoint
CREATE UNIQUE INDEX "config_apply_run_attempt" ON "config_apply_run" USING btree ("change_request_id","attempt");--> statement-breakpoint
CREATE INDEX "config_apply_run_org_request" ON "config_apply_run" USING btree ("organization_id","change_request_id");--> statement-breakpoint
CREATE UNIQUE INDEX "config_blob_alias_source" ON "config_blob_alias" USING btree ("organization_id","area","source_instance_id","source_id");--> statement-breakpoint
CREATE INDEX "config_blob_export_org_base" ON "config_blob_export" USING btree ("organization_id","base_hash");--> statement-breakpoint
CREATE INDEX "config_change_request_org_status" ON "config_change_request" USING btree ("organization_id","status");--> statement-breakpoint
CREATE INDEX "config_change_request_queue" ON "config_change_request" USING btree ("status","available_at");--> statement-breakpoint
CREATE INDEX "mcp_app_storage_organization_id" ON "mcp_app_storage" USING btree ("organization_id");--> statement-breakpoint
CREATE UNIQUE INDEX "public_mcp_app_name_config_object_id" ON "public_mcp_app_name" USING btree ("config_object_id");--> statement-breakpoint
CREATE INDEX "public_mcp_app_name_organization_id" ON "public_mcp_app_name" USING btree ("organization_id");--> statement-breakpoint
CREATE INDEX "computer_disconnection_owner" ON "computer_disconnection" USING btree ("organization_id","owner_member_id");--> statement-breakpoint
CREATE INDEX "remote_device_event_device" ON "remote_device_event" USING btree ("device_id","created_at");--> statement-breakpoint
CREATE INDEX "remote_device_event_organization" ON "remote_device_event" USING btree ("organization_id","created_at");--> statement-breakpoint
CREATE UNIQUE INDEX "remote_device_identity" ON "remote_device" USING btree ("organization_id","provider","external_id");--> statement-breakpoint
CREATE INDEX "remote_device_owner" ON "remote_device" USING btree ("organization_id","owner_member_id");--> statement-breakpoint
CREATE INDEX "remote_device_owner_machine" ON "remote_device" USING btree ("organization_id","owner_member_id","machine_key");--> statement-breakpoint
CREATE INDEX "remote_device_seen" ON "remote_device" USING btree ("last_seen_at");--> statement-breakpoint
CREATE UNIQUE INDEX "computer_access_device" ON "computer_access" USING btree ("device_id");--> statement-breakpoint
CREATE INDEX "computer_command_target_status_created" ON "computer_command" USING btree ("target_device_id","status","created_at");--> statement-breakpoint
CREATE INDEX "computer_command_organization_created" ON "computer_command" USING btree ("organization_id","created_at");--> statement-breakpoint
CREATE UNIQUE INDEX "computer_grant_target_source" ON "computer_grant" USING btree ("target_device_id","source_key");--> statement-breakpoint
CREATE INDEX "computer_grant_organization" ON "computer_grant" USING btree ("organization_id");--> statement-breakpoint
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
CREATE UNIQUE INDEX "cloud_coding_access_grant_member" ON "cloud_coding_access_grant" USING btree ("organization_id","org_membership_id");--> statement-breakpoint
CREATE UNIQUE INDEX "cloud_coding_access_grant_team" ON "cloud_coding_access_grant" USING btree ("organization_id","team_id");--> statement-breakpoint
CREATE UNIQUE INDEX "cloud_coding_github_link_member" ON "cloud_coding_github_link" USING btree ("org_membership_id");--> statement-breakpoint
CREATE UNIQUE INDEX "cloud_coding_github_link_org_github_user" ON "cloud_coding_github_link" USING btree ("organization_id","github_user_id");--> statement-breakpoint
CREATE UNIQUE INDEX "cloud_coding_installation_org" ON "cloud_coding_installation" USING btree ("organization_id");--> statement-breakpoint
CREATE UNIQUE INDEX "cloud_coding_installation_github" ON "cloud_coding_installation" USING btree ("github_installation_id");--> statement-breakpoint
CREATE UNIQUE INDEX "cloud_coding_pull_request_number" ON "cloud_coding_pull_request" USING btree ("organization_id","github_repository_id","number");--> statement-breakpoint
CREATE UNIQUE INDEX "cloud_coding_pull_request_approval" ON "cloud_coding_pull_request" USING btree ("approval_id");--> statement-breakpoint
CREATE INDEX "cloud_coding_pull_request_org_opened" ON "cloud_coding_pull_request" USING btree ("organization_id","opened_at");--> statement-breakpoint
CREATE INDEX "cloud_coding_push_approval_member_status" ON "cloud_coding_push_approval" USING btree ("organization_id","org_membership_id","status");--> statement-breakpoint
CREATE INDEX "cloud_coding_push_approval_task" ON "cloud_coding_push_approval" USING btree ("task_id");--> statement-breakpoint
CREATE UNIQUE INDEX "cloud_coding_repository_org_github" ON "cloud_coding_repository" USING btree ("organization_id","github_repository_id");--> statement-breakpoint
CREATE INDEX "cloud_coding_repository_org_name" ON "cloud_coding_repository" USING btree ("organization_id","full_name");--> statement-breakpoint
CREATE INDEX "cloud_coding_slack_notice_queue" ON "cloud_coding_slack_notice" USING btree ("available_at");--> statement-breakpoint
CREATE UNIQUE INDEX "cloud_coding_task_setup_code" ON "cloud_coding_task" USING btree ("setup_code_hash");--> statement-breakpoint
CREATE UNIQUE INDEX "cloud_coding_task_token" ON "cloud_coding_task" USING btree ("token_hash");--> statement-breakpoint
CREATE INDEX "cloud_coding_task_member_status" ON "cloud_coding_task" USING btree ("organization_id","org_membership_id","status");--> statement-breakpoint
CREATE UNIQUE INDEX "models_analytics_dedup" ON "models_analytics_event" USING btree ("org_id","member_id","source","event_id");--> statement-breakpoint
CREATE INDEX "models_analytics_activity" ON "models_analytics_event" USING btree ("org_id","timestamp","id");--> statement-breakpoint
CREATE INDEX "models_analytics_task" ON "models_analytics_event" USING btree ("org_id","member_id","session_id","task_id");--> statement-breakpoint
CREATE INDEX "models_analytics_consumption" ON "models_analytics_event" USING btree ("org_id","type","timestamp");--> statement-breakpoint
CREATE INDEX "models_analytics_export" ON "models_analytics_event" USING btree ("org_id","exported_at","created_at");