import { sql } from "drizzle-orm"
import { bigint, boolean, index, integer, pgTable, text, timestamp, uniqueIndex, varchar } from "drizzle-orm/pg-core"
import { compatJsonColumn, denTypeIdColumn, encryptedTextColumn } from "../../columns"

const createdAt = () => timestamp("created_at", { precision: 3 }).notNull().defaultNow()
const updatedAt = () => timestamp("updated_at", { precision: 3 }).notNull().defaultNow().$onUpdate(() => new Date())

/**
 * Cloud coding: one GitHub App installation per organization. The switch and
 * the "who can use it" default live here because they only exist while GitHub
 * is connected. Repositories are chosen on GitHub, never here.
 */
export const CloudCodingInstallationTable = pgTable(
  "cloud_coding_installation",
  {
    id: denTypeIdColumn("cloudCodingInstallation", "id").notNull().primaryKey(),
    organizationId: denTypeIdColumn("organization", "organization_id").notNull(),
    githubInstallationId: bigint("github_installation_id", { mode: "number" }).notNull(),
    accountId: bigint("account_id", { mode: "number" }).notNull(),
    accountLogin: varchar("account_login", { length: 255 }).notNull(),
    accountType: text("account_type", { enum: ["Organization", "User"] }).notNull(),
    repositorySelection: text("repository_selection", { enum: ["all", "selected"] }).notNull(),
    enabled: boolean("enabled").notNull().default(true),
    accessOrgWide: boolean("access_org_wide").notNull().default(true),
    suspendedAt: timestamp("suspended_at", { precision: 3 }),
    connectedByOrgMembershipId: denTypeIdColumn("member", "connected_by_org_membership_id").notNull(),
    createdAt: createdAt(),
    updatedAt: updatedAt(),
  },
  (table) => [
    uniqueIndex("cloud_coding_installation_org").on(table.organizationId),
    uniqueIndex("cloud_coding_installation_github").on(table.githubInstallationId),
  ],
)

/** The repositories the installation can reach, mirrored from GitHub so pages and checks do not call GitHub on every read. */
export const CloudCodingRepositoryTable = pgTable(
  "cloud_coding_repository",
  {
    id: denTypeIdColumn("cloudCodingRepository", "id").notNull().primaryKey(),
    organizationId: denTypeIdColumn("organization", "organization_id").notNull(),
    installationId: denTypeIdColumn("cloudCodingInstallation", "installation_id").notNull(),
    githubRepositoryId: bigint("github_repository_id", { mode: "number" }).notNull(),
    fullName: varchar("full_name", { length: 255 }).notNull(),
    defaultBranch: varchar("default_branch", { length: 255 }),
    isPrivate: boolean("is_private").notNull().default(true),
    createdAt: createdAt(),
    updatedAt: updatedAt(),
  },
  (table) => [
    uniqueIndex("cloud_coding_repository_org_github").on(table.organizationId, table.githubRepositoryId),
    index("cloud_coding_repository_org_name").on(table.organizationId, table.fullName),
  ],
)

/** People and teams who may use Cloud coding when it is not on for everyone. */
export const CloudCodingAccessGrantTable = pgTable(
  "cloud_coding_access_grant",
  {
    id: denTypeIdColumn("cloudCodingAccessGrant", "id").notNull().primaryKey(),
    organizationId: denTypeIdColumn("organization", "organization_id").notNull(),
    orgMembershipId: denTypeIdColumn("member", "org_membership_id"),
    teamId: denTypeIdColumn("team", "team_id"),
    createdByOrgMembershipId: denTypeIdColumn("member", "created_by_org_membership_id").notNull(),
    createdAt: createdAt(),
  },
  (table) => [
    uniqueIndex("cloud_coding_access_grant_member").on(table.organizationId, table.orgMembershipId),
    uniqueIndex("cloud_coding_access_grant_team").on(table.organizationId, table.teamId),
  ],
)

/**
 * One person's own GitHub account for one organization (GitHub App
 * user-to-server tokens). Pushes and pull requests use this token so GitHub
 * shows the person as the author. Tokens are encrypted at rest and never leave
 * Den.
 */
export const CloudCodingGithubLinkTable = pgTable(
  "cloud_coding_github_link",
  {
    id: denTypeIdColumn("cloudCodingGithubLink", "id").notNull().primaryKey(),
    organizationId: denTypeIdColumn("organization", "organization_id").notNull(),
    orgMembershipId: denTypeIdColumn("member", "org_membership_id").notNull(),
    githubUserId: bigint("github_user_id", { mode: "number" }).notNull(),
    githubLogin: varchar("github_login", { length: 255 }).notNull(),
    githubName: varchar("github_name", { length: 255 }),
    commitEmail: varchar("commit_email", { length: 320 }).notNull(),
    accessToken: encryptedTextColumn("access_token").notNull(),
    refreshToken: encryptedTextColumn("refresh_token"),
    accessTokenExpiresAt: timestamp("access_token_expires_at", { precision: 3 }),
    refreshTokenExpiresAt: timestamp("refresh_token_expires_at", { precision: 3 }),
    linkedAt: timestamp("linked_at", { precision: 3 }).notNull().defaultNow(),
    updatedAt: updatedAt(),
  },
  (table) => [
    uniqueIndex("cloud_coding_github_link_member").on(table.orgMembershipId),
    uniqueIndex("cloud_coding_github_link_org_github_user").on(table.organizationId, table.githubUserId),
  ],
)

export const cloudCodingSurfaceValues = ["workbot", "slack", "web"] as const
export type CloudCodingSurface = (typeof cloudCodingSurfaceValues)[number]

export const cloudCodingTaskStatusValues = ["created", "running", "awaiting_approval", "pushed", "pull_request_opened", "failed", "cancelled"] as const
export type CloudCodingTaskStatus = (typeof cloudCodingTaskStatusValues)[number]

/**
 * One request to change code in one repository, for one person. The cloud
 * computer doing the work holds only this task's token: it can read that one
 * repository and ask Den to push, nothing else. Only hashes of the setup code
 * and the token are stored.
 */
export const CloudCodingTaskTable = pgTable(
  "cloud_coding_task",
  {
    id: denTypeIdColumn("cloudCodingTask", "id").notNull().primaryKey(),
    organizationId: denTypeIdColumn("organization", "organization_id").notNull(),
    orgMembershipId: denTypeIdColumn("member", "org_membership_id").notNull(),
    repositoryId: denTypeIdColumn("cloudCodingRepository", "repository_id").notNull(),
    githubRepositoryId: bigint("github_repository_id", { mode: "number" }).notNull(),
    repositoryFullName: varchar("repository_full_name", { length: 255 }).notNull(),
    baseBranch: varchar("base_branch", { length: 255 }).notNull(),
    title: varchar("title", { length: 255 }).notNull(),
    status: text("status", { enum: cloudCodingTaskStatusValues }).notNull().default("created"),
    setupCodeHash: varchar("setup_code_hash", { length: 64 }),
    setupCodeExpiresAt: timestamp("setup_code_expires_at", { precision: 3 }),
    tokenHash: varchar("token_hash", { length: 64 }),
    tokenExpiresAt: timestamp("token_expires_at", { precision: 3 }),
    remoteSessionId: varchar("remote_session_id", { length: 128 }),
    workerId: varchar("worker_id", { length: 64 }),
    surface: text("surface", { enum: cloudCodingSurfaceValues }).notNull().default("web"),
    conversationId: varchar("conversation_id", { length: 240 }),
    runTokenId: varchar("run_token_id", { length: 64 }),
    runnerMessageId: varchar("runner_message_id", { length: 160 }),
    failureCode: varchar("failure_code", { length: 64 }),
    createdAt: createdAt(),
    updatedAt: updatedAt(),
  },
  (table) => [
    uniqueIndex("cloud_coding_task_setup_code").on(table.setupCodeHash),
    uniqueIndex("cloud_coding_task_token").on(table.tokenHash),
    index("cloud_coding_task_member_status").on(table.organizationId, table.orgMembershipId, table.status),
  ],
)

export const cloudCodingPushApprovalStatusValues = ["pending", "approved", "denied", "pushed", "expired", "superseded"] as const
export type CloudCodingPushApprovalStatus = (typeof cloudCodingPushApprovalStatusValues)[number]

export type CloudCodingFileChange = { path: string; change: "added" | "modified" | "deleted" }
export type CloudCodingTestReport = { status: "passed" | "failed" | "not_run"; command: string | null; summary: string | null }
export type CloudCodingPushSummary = { files: CloudCodingFileChange[]; fileCount: number; tests: CloudCodingTestReport }

/**
 * One push waiting for the person who asked. It is bound to the exact commit
 * (`head_sha`, computed by Den from the files the cloud computer sent), can be
 * used once, and never holds file contents.
 */
export const CloudCodingPushApprovalTable = pgTable(
  "cloud_coding_push_approval",
  {
    id: denTypeIdColumn("cloudCodingPushApproval", "id").notNull().primaryKey(),
    organizationId: denTypeIdColumn("organization", "organization_id").notNull(),
    orgMembershipId: denTypeIdColumn("member", "org_membership_id").notNull(),
    taskId: denTypeIdColumn("cloudCodingTask", "task_id").notNull(),
    githubRepositoryId: bigint("github_repository_id", { mode: "number" }).notNull(),
    repositoryFullName: varchar("repository_full_name", { length: 255 }).notNull(),
    branch: varchar("branch", { length: 255 }).notNull(),
    baseBranch: varchar("base_branch", { length: 255 }).notNull(),
    baseSha: varchar("base_sha", { length: 40 }).notNull(),
    treeSha: varchar("tree_sha", { length: 40 }).notNull(),
    headSha: varchar("head_sha", { length: 40 }).notNull(),
    commitTime: integer("commit_time").notNull(),
    authorName: varchar("author_name", { length: 255 }).notNull(),
    authorEmail: varchar("author_email", { length: 320 }).notNull(),
    commitMessage: text("commit_message").notNull(),
    title: varchar("title", { length: 255 }).notNull(),
    body: text("body"),
    summary: compatJsonColumn<CloudCodingPushSummary>("summary").notNull(),
    status: text("status", { enum: cloudCodingPushApprovalStatusValues }).notNull().default("pending"),
    decidedAt: timestamp("decided_at", { precision: 3 }),
    pushedAt: timestamp("pushed_at", { precision: 3 }),
    expiresAt: timestamp("expires_at", { precision: 3 }).notNull(),
    createdAt: createdAt(),
    updatedAt: updatedAt(),
  },
  (table) => [
    index("cloud_coding_push_approval_member_status").on(table.organizationId, table.orgMembershipId, table.status),
    index("cloud_coding_push_approval_task").on(table.taskId),
  ],
)

/** Pull requests opened through Cloud coding. State follows GitHub's pull_request webhook. */
export const CloudCodingPullRequestTable = pgTable(
  "cloud_coding_pull_request",
  {
    id: denTypeIdColumn("cloudCodingPullRequest", "id").notNull().primaryKey(),
    organizationId: denTypeIdColumn("organization", "organization_id").notNull(),
    openedByOrgMembershipId: denTypeIdColumn("member", "opened_by_org_membership_id").notNull(),
    openedByName: varchar("opened_by_name", { length: 255 }).notNull(),
    approvalId: denTypeIdColumn("cloudCodingPushApproval", "approval_id").notNull(),
    taskId: denTypeIdColumn("cloudCodingTask", "task_id").notNull(),
    githubRepositoryId: bigint("github_repository_id", { mode: "number" }).notNull(),
    repositoryFullName: varchar("repository_full_name", { length: 255 }).notNull(),
    number: integer("number").notNull(),
    title: varchar("title", { length: 512 }).notNull(),
    url: varchar("url", { length: 1024 }).notNull(),
    branch: varchar("branch", { length: 255 }).notNull(),
    headSha: varchar("head_sha", { length: 40 }).notNull(),
    state: text("state", { enum: ["open", "merged", "closed"] }).notNull().default("open"),
    openedAt: timestamp("opened_at", { precision: 3 }).notNull().defaultNow(),
    mergedAt: timestamp("merged_at", { precision: 3 }),
    closedAt: timestamp("closed_at", { precision: 3 }),
    createdAt: createdAt(),
    updatedAt: updatedAt(),
  },
  (table) => [
    uniqueIndex("cloud_coding_pull_request_number").on(table.organizationId, table.githubRepositoryId, table.number),
    uniqueIndex("cloud_coding_pull_request_approval").on(table.approvalId),
    index("cloud_coding_pull_request_org_opened").on(table.organizationId, table.openedAt),
  ],
)

export const CloudCodingSlackNoticeTable = pgTable(
  "cloud_coding_slack_notice",
  {
    approvalId: denTypeIdColumn("cloudCodingPushApproval", "approval_id").notNull().primaryKey(),
    organizationId: denTypeIdColumn("organization", "organization_id").notNull(),
    orgMembershipId: denTypeIdColumn("member", "org_membership_id").notNull(),
    connectionId: denTypeIdColumn("externalMcpConnection", "connection_id").notNull(),
    eventId: varchar("event_id", { length: 64 }).notNull(),
    teamId: varchar("team_id", { length: 64 }).notNull(),
    channelId: varchar("channel_id", { length: 64 }).notNull(),
    threadTs: varchar("thread_ts", { length: 64 }).notNull(),
    requesterSlackUserId: varchar("requester_slack_user_id", { length: 64 }).notNull(),
    messageTs: varchar("message_ts", { length: 64 }),
    shownStatus: text("shown_status", { enum: cloudCodingPushApprovalStatusValues }),
    continuedAt: timestamp("continued_at", { precision: 3 }),
    attempts: integer("attempts").notNull().default(0),
    availableAt: timestamp("available_at", { precision: 3 }).notNull().defaultNow(),
    leaseUntil: timestamp("lease_until", { precision: 3 }),
    leaseOwner: varchar("lease_owner", { length: 64 }),
    createdAt: createdAt(),
    updatedAt: updatedAt(),
  },
  (table) => [index("cloud_coding_slack_notice_queue").on(table.availableAt)],
)
