CREATE TABLE "worker_audit_event" (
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
CREATE INDEX "audit_event_org_id" ON "worker_audit_event" USING btree ("org_id");--> statement-breakpoint
CREATE INDEX "audit_event_worker_id" ON "worker_audit_event" USING btree ("worker_id");--> statement-breakpoint
CREATE UNIQUE INDEX "audit_event_org_sequence" ON "worker_audit_event" USING btree ("org_id","sequence");--> statement-breakpoint
CREATE UNIQUE INDEX "audit_event_idempotency" ON "worker_audit_event" USING btree ("org_id","operation_id","idempotency_key");--> statement-breakpoint
CREATE INDEX "audit_event_operation_sequence" ON "worker_audit_event" USING btree ("org_id","operation_id","sequence");--> statement-breakpoint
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
CREATE INDEX "workflow_run_org_created" ON "workflow_run" USING btree ("organization_id","created_at");--> statement-breakpoint
CREATE INDEX "workflow_run_automation" ON "workflow_run" USING btree ("automation_run_id");--> statement-breakpoint
CREATE INDEX "workflow_run_artifact_history" ON "workflow_run" USING btree ("config_object_id","finished_at");--> statement-breakpoint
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
CREATE UNIQUE INDEX "computer_access_device" ON "computer_access" USING btree ("device_id");--> statement-breakpoint
CREATE INDEX "computer_command_target_status_created" ON "computer_command" USING btree ("target_device_id","status","created_at");--> statement-breakpoint
CREATE INDEX "computer_command_organization_created" ON "computer_command" USING btree ("organization_id","created_at");--> statement-breakpoint
CREATE UNIQUE INDEX "computer_grant_target_source" ON "computer_grant" USING btree ("target_device_id","source_key");--> statement-breakpoint
CREATE INDEX "computer_grant_organization" ON "computer_grant" USING btree ("organization_id");--> statement-breakpoint
CREATE INDEX "computer_disconnection_owner" ON "computer_disconnection" USING btree ("organization_id","owner_member_id");--> statement-breakpoint
CREATE INDEX "remote_device_event_device" ON "remote_device_event" USING btree ("device_id","created_at");--> statement-breakpoint
CREATE INDEX "remote_device_event_organization" ON "remote_device_event" USING btree ("organization_id","created_at");--> statement-breakpoint
CREATE UNIQUE INDEX "remote_device_identity" ON "remote_device" USING btree ("organization_id","provider","external_id");--> statement-breakpoint
CREATE INDEX "remote_device_owner" ON "remote_device" USING btree ("organization_id","owner_member_id");--> statement-breakpoint
CREATE INDEX "remote_device_owner_machine" ON "remote_device" USING btree ("organization_id","owner_member_id","machine_key");--> statement-breakpoint
CREATE INDEX "remote_device_seen" ON "remote_device" USING btree ("last_seen_at");--> statement-breakpoint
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
CREATE INDEX "remote_session_tail_member" ON "remote_session_tail" USING btree ("org_id","owner_member_id");