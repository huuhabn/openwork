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
CREATE TABLE "diagnostic_credential" (
	"organization_id" varchar(64) PRIMARY KEY NOT NULL,
	"bearer_token" text NOT NULL,
	"updated_at" timestamp (3) DEFAULT now() NOT NULL
);
--> statement-breakpoint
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
CREATE UNIQUE INDEX "temp_file_upload_token_hash" ON "temp_file" USING btree ("upload_token_hash");--> statement-breakpoint
CREATE UNIQUE INDEX "temp_file_download_token_hash" ON "temp_file" USING btree ("download_token_hash");--> statement-breakpoint
CREATE INDEX "temp_file_organization_id" ON "temp_file" USING btree ("organization_id");--> statement-breakpoint
CREATE INDEX "temp_file_expires_at" ON "temp_file" USING btree ("expires_at");