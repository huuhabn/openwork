import { drizzle } from "drizzle-orm/node-postgres"
import { withReplicas, type PgWithReplicas } from "drizzle-orm/pg-core"
import type { Logger } from "drizzle-orm/logger"
import { Pool, type PoolConfig } from "pg"
import * as schema from "./schema"

export type DenDbMode = "postgres"
type DenPrimaryDb = ReturnType<typeof drizzle<typeof schema>>

/**
 * Reads (`select`, `selectDistinct`, `$count`, `with`, `query`) go to a read
 * replica when one is configured; writes, `execute` and transactions always go
 * to the primary. Use `db.$primary` for a read that must see a write made
 * moments earlier. Without replica credentials both sides are the primary.
 */
export type DenDb = PgWithReplicas<DenPrimaryDb>

export type ReadReplicaCredentials = {
  username: string
  password: string
}

/**
 * Reads DATABASE_READ_USERNAME / DATABASE_READ_PASSWORD. Both must be set;
 * otherwise reads keep using the primary credentials.
 */
export function readReplicaCredentialsFromEnv(source: {
  DATABASE_READ_USERNAME?: string
  DATABASE_READ_PASSWORD?: string
}): ReadReplicaCredentials | null {
  const username = source.DATABASE_READ_USERNAME?.trim()
  const password = source.DATABASE_READ_PASSWORD?.trim()
  if (username && password) return { username, password }
  if (username || password) {
    console.warn("[db] only one of DATABASE_READ_USERNAME / DATABASE_READ_PASSWORD is set; reads will use the primary")
  }
  return null
}

const TRANSIENT_DB_ERROR_CODES = new Set([
  "ECONNRESET",
  "EPIPE",
  "ETIMEDOUT",
  "57P01", // admin_shutdown
  "57P02", // crash_shutdown
  "57P03", // cannot_connect_now
  "08006", // connection_failure
])

function isRecord(value: unknown): value is Record<string, unknown> {
  return typeof value === "object" && value !== null
}

function getErrorCode(error: unknown): string | null {
  if (!isRecord(error)) return null
  if (typeof error.code === "string") return error.code
  return getErrorCode(error.cause)
}

export function isTransientDbConnectionError(error: unknown): boolean {
  const code = getErrorCode(error)
  return code ? TRANSIENT_DB_ERROR_CODES.has(code) : false
}

export function parsePostgresConnectionString(databaseUrl: string, override?: ReadReplicaCredentials | null): PoolConfig {
  const parsed = new URL(databaseUrl)
  if (parsed.protocol !== "postgres:" && parsed.protocol !== "postgresql:") {
    throw new Error("DATABASE_URL must use postgres:// or postgresql://")
  }
  if (override) {
    parsed.username = override.username
    parsed.password = override.password
  }
  return {
    connectionString: parsed.toString(),
    max: 10,
    idleTimeoutMillis: 60_000,
    connectionTimeoutMillis: 10_000,
  }
}

export function createDenDb(input: {
  databaseUrl?: string | null
  mode?: DenDbMode
  readReplica?: ReadReplicaCredentials | null
  readFromPrimary?: () => boolean
  logger?: Logger
}) {
  if (!input.databaseUrl) {
    throw new Error("PostgreSQL requires DATABASE_URL")
  }

  const readReplica = input.readReplica ?? null
  const client = new Pool(parsePostgresConnectionString(input.databaseUrl))
  const readClient = readReplica ? new Pool(parsePostgresConnectionString(input.databaseUrl, readReplica)) : null

  const primary = drizzle(client, { schema, logger: input.logger }) as unknown as DenPrimaryDb
  const replica = readClient ? (drizzle(readClient, { schema, logger: input.logger }) as unknown as DenPrimaryDb) : primary

  const db: DenDb = withReplicas(primary, [replica], () => (input.readFromPrimary?.() ? primary : replica))
  return { client, readClient, db }
}
