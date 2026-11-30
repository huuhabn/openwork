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
CREATE TABLE "api_key" (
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
CREATE TABLE "device_code" (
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
CREATE TABLE "oauth_access_token" (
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
CREATE TABLE "oauth_client_assertion" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"expires_at" timestamp (3) NOT NULL
);
--> statement-breakpoint
CREATE TABLE "oauth_client_resource" (
	"id" varchar(512) PRIMARY KEY NOT NULL,
	"client_id" varchar(255) NOT NULL,
	"resource_id" varchar(255) NOT NULL,
	"metadata" text,
	"created_at" timestamp (3) DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "oauth_client" (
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
CREATE TABLE "oauth_consent" (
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
CREATE TABLE "oauth_refresh_token" (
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
CREATE TABLE "oauth_resource" (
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
CREATE TABLE "web_origin" (
	"id" varchar(64) PRIMARY KEY NOT NULL,
	"organization_id" varchar(64) NOT NULL,
	"origin" varchar(255) NOT NULL,
	"created_by_org_member_id" varchar(64) NOT NULL,
	"created_at" timestamp (3) DEFAULT now() NOT NULL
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
CREATE INDEX "account_user_id" ON "account" USING btree ("user_id");--> statement-breakpoint
CREATE INDEX "account_provider_id_account_id" ON "account" USING btree ("provider_id","account_id");--> statement-breakpoint
CREATE INDEX "apikey_config_id" ON "api_key" USING btree ("config_id");--> statement-breakpoint
CREATE INDEX "apikey_reference_id" ON "api_key" USING btree ("reference_id");--> statement-breakpoint
CREATE INDEX "apikey_key" ON "api_key" USING btree ("key");--> statement-breakpoint
CREATE UNIQUE INDEX "session_token" ON "session" USING btree ("token");--> statement-breakpoint
CREATE INDEX "session_user_id" ON "session" USING btree ("user_id");--> statement-breakpoint
CREATE UNIQUE INDEX "user_email" ON "user" USING btree ("email");--> statement-breakpoint
CREATE INDEX "user_created_at_id" ON "user" USING btree ("created_at","id");--> statement-breakpoint
CREATE INDEX "verification_identifier" ON "verification" USING btree ("identifier");--> statement-breakpoint
CREATE UNIQUE INDEX "device_code_device_code" ON "device_code" USING btree ("device_code");--> statement-breakpoint
CREATE UNIQUE INDEX "device_code_user_code" ON "device_code" USING btree ("user_code");--> statement-breakpoint
CREATE INDEX "device_code_expires_at" ON "device_code" USING btree ("expires_at");--> statement-breakpoint
CREATE UNIQUE INDEX "external_identity_org_user" ON "external_identity" USING btree ("organization_id","user_id");--> statement-breakpoint
CREATE UNIQUE INDEX "external_identity_org_sso_remote" ON "external_identity" USING btree ("organization_id","sso_provider_id","remote_id");--> statement-breakpoint
CREATE UNIQUE INDEX "external_identity_org_scim_external" ON "external_identity" USING btree ("organization_id","scim_provider_id","external_id");--> statement-breakpoint
CREATE INDEX "external_identity_org_email" ON "external_identity" USING btree ("organization_id","email");--> statement-breakpoint
CREATE INDEX "external_identity_sso_provider" ON "external_identity" USING btree ("sso_provider_id");--> statement-breakpoint
CREATE INDEX "external_identity_scim_provider" ON "external_identity" USING btree ("scim_provider_id");--> statement-breakpoint
CREATE INDEX "oauth_access_token_token" ON "oauth_access_token" USING btree ("token");--> statement-breakpoint
CREATE INDEX "oauth_access_token_client_id" ON "oauth_access_token" USING btree ("client_id");--> statement-breakpoint
CREATE INDEX "oauth_access_token_session_id" ON "oauth_access_token" USING btree ("session_id");--> statement-breakpoint
CREATE INDEX "oauth_access_token_user_id" ON "oauth_access_token" USING btree ("user_id");--> statement-breakpoint
CREATE INDEX "oauth_access_token_reference_id" ON "oauth_access_token" USING btree ("reference_id");--> statement-breakpoint
CREATE INDEX "oauth_access_token_refresh_id" ON "oauth_access_token" USING btree ("refresh_id");--> statement-breakpoint
CREATE INDEX "oauth_client_resource_client_id" ON "oauth_client_resource" USING btree ("client_id");--> statement-breakpoint
CREATE INDEX "oauth_client_resource_resource_id" ON "oauth_client_resource" USING btree ("resource_id");--> statement-breakpoint
CREATE UNIQUE INDEX "oauth_client_client_id" ON "oauth_client" USING btree ("client_id");--> statement-breakpoint
CREATE INDEX "oauth_client_user_id" ON "oauth_client" USING btree ("user_id");--> statement-breakpoint
CREATE INDEX "oauth_client_reference_id" ON "oauth_client" USING btree ("reference_id");--> statement-breakpoint
CREATE INDEX "oauth_consent_client_id" ON "oauth_consent" USING btree ("client_id");--> statement-breakpoint
CREATE INDEX "oauth_consent_user_id" ON "oauth_consent" USING btree ("user_id");--> statement-breakpoint
CREATE INDEX "oauth_consent_reference_id" ON "oauth_consent" USING btree ("reference_id");--> statement-breakpoint
CREATE INDEX "oauth_refresh_token_token" ON "oauth_refresh_token" USING btree ("token");--> statement-breakpoint
CREATE INDEX "oauth_refresh_token_client_id" ON "oauth_refresh_token" USING btree ("client_id");--> statement-breakpoint
CREATE INDEX "oauth_refresh_token_session_id" ON "oauth_refresh_token" USING btree ("session_id");--> statement-breakpoint
CREATE INDEX "oauth_refresh_token_user_id" ON "oauth_refresh_token" USING btree ("user_id");--> statement-breakpoint
CREATE INDEX "oauth_refresh_token_reference_id" ON "oauth_refresh_token" USING btree ("reference_id");--> statement-breakpoint
CREATE UNIQUE INDEX "oauth_resource_identifier" ON "oauth_resource" USING btree ("identifier");--> statement-breakpoint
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
CREATE UNIQUE INDEX "organization_web_origin_org_origin" ON "web_origin" USING btree ("organization_id","origin");--> statement-breakpoint
CREATE INDEX "organization_web_origin_origin" ON "web_origin" USING btree ("origin");--> statement-breakpoint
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
CREATE UNIQUE INDEX "headless_resume_grant_token_hash" ON "headless_resume_grant" USING btree ("token_hash");--> statement-breakpoint
CREATE INDEX "headless_resume_grant_member" ON "headless_resume_grant" USING btree ("user_id","organization_id");--> statement-breakpoint
CREATE INDEX "headless_resume_grant_expires_at" ON "headless_resume_grant" USING btree ("expires_at");--> statement-breakpoint
CREATE INDEX "headless_session_index_org" ON "headless_session_index" USING btree ("org_id");--> statement-breakpoint
CREATE INDEX "headless_session_index_org_member" ON "headless_session_index" USING btree ("org_id","member_id");--> statement-breakpoint
CREATE INDEX "headless_session_index_org_updated" ON "headless_session_index" USING btree ("org_id","updated_at");