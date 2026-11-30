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
CREATE UNIQUE INDEX "workbot_team_setting_team" ON "workbot_team_setting" USING btree ("organization_id","team_id");--> statement-breakpoint
CREATE INDEX "workbot_team_setting_team_id" ON "workbot_team_setting" USING btree ("team_id");--> statement-breakpoint
CREATE UNIQUE INDEX "workbot_usage_day_dimension" ON "workbot_usage_day" USING btree ("organization_id","day_start","org_membership_id","surface","model");--> statement-breakpoint
CREATE INDEX "agent_delivery_member" ON "agent_delivery" USING btree ("member_id","created_at");--> statement-breakpoint
CREATE INDEX "agent_instance_due" ON "agent_instance" USING btree ("next_wake_at");--> statement-breakpoint
CREATE INDEX "agent_instance_org" ON "agent_instance" USING btree ("organization_id");--> statement-breakpoint
CREATE INDEX "agent_member_check_member" ON "agent_member_check" USING btree ("member_id","checked_at");--> statement-breakpoint
CREATE INDEX "agent_member_check_time" ON "agent_member_check" USING btree ("checked_at");