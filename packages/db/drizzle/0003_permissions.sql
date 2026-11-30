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
CREATE UNIQUE INDEX "agent_permission_policy_scope" ON "agent_permission_policy" USING btree ("organization_id","scope_key");--> statement-breakpoint
CREATE INDEX "agent_permission_policy_team_id" ON "agent_permission_policy" USING btree ("team_id");--> statement-breakpoint
CREATE UNIQUE INDEX "agent_permission_setting_policy_key" ON "agent_permission_setting" USING btree ("policy_id","permission_key");--> statement-breakpoint
CREATE INDEX "agent_permission_setting_organization_id" ON "agent_permission_setting" USING btree ("organization_id");--> statement-breakpoint
CREATE INDEX "tool_approval_member_status" ON "tool_approval" USING btree ("organization_id","requested_by_member_id","status");--> statement-breakpoint
CREATE INDEX "tool_approval_context_status" ON "tool_approval" USING btree ("organization_id","context_kind","context_id","status");--> statement-breakpoint
CREATE INDEX "tool_permission_rule_subject" ON "tool_permission_rule" USING btree ("organization_id","subject_kind","subject_id","connection_id");--> statement-breakpoint
CREATE INDEX "tool_permission_rule_connection" ON "tool_permission_rule" USING btree ("organization_id","connection_id");