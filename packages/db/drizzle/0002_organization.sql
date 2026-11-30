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
CREATE TABLE "org_subscription" (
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
CREATE INDEX "team_member_org_membership_id" ON "team_member" USING btree ("org_membership_id");--> statement-breakpoint
CREATE INDEX "team_member_user_id" ON "team_member" USING btree ("user_id");--> statement-breakpoint
CREATE UNIQUE INDEX "team_member_membership_key" ON "team_member" USING btree ("membership_key");--> statement-breakpoint
CREATE UNIQUE INDEX "team_member_team_org_membership" ON "team_member" USING btree ("team_id","org_membership_id");--> statement-breakpoint
CREATE UNIQUE INDEX "team_org_external_key" ON "team" USING btree ("organization_id","external_key");--> statement-breakpoint
CREATE UNIQUE INDEX "team_organization_name" ON "team" USING btree ("organization_id","name");--> statement-breakpoint
CREATE INDEX "org_subscriptions_customer_id" ON "org_subscription" USING btree ("stripe_customer_id");--> statement-breakpoint
CREATE UNIQUE INDEX "org_subscriptions_subscription_id" ON "org_subscription" USING btree ("stripe_subscription_id");--> statement-breakpoint
CREATE UNIQUE INDEX "org_subscriptions_org_type" ON "org_subscription" USING btree ("organization_id","type");--> statement-breakpoint
CREATE INDEX "org_subscriptions_status" ON "org_subscription" USING btree ("status");--> statement-breakpoint
CREATE INDEX "feature_change_org_feature_time" ON "feature_change" USING btree ("organization_id","feature_key","created_at");--> statement-breakpoint
CREATE INDEX "feature_change_scope_feature_time" ON "feature_change" USING btree ("scope","feature_key","created_at");--> statement-breakpoint
CREATE INDEX "feature_usage_org_feature" ON "feature_usage" USING btree ("organization_id","feature_key","last_used_at");--> statement-breakpoint
CREATE UNIQUE INDEX "organization_grant_request" ON "organization_grant" USING btree ("organization_id","request_id");--> statement-breakpoint
CREATE INDEX "organization_grant_active" ON "organization_grant" USING btree ("organization_id","feature","revoked_at","starts_at");--> statement-breakpoint
CREATE UNIQUE INDEX "sandbox_organization_organization" ON "sandbox_organization" USING btree ("organization_id");--> statement-breakpoint
CREATE UNIQUE INDEX "sandbox_organization_join_token" ON "sandbox_organization" USING btree ("join_token");--> statement-breakpoint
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
CREATE UNIQUE INDEX "desktop_policy_org_default" ON "desktop_policy" USING btree ("organization_id","is_default");