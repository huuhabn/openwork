import "../src/load-env.ts"
import path from "node:path"
import { fileURLToPath } from "node:url"
import { drizzle } from "drizzle-orm/node-postgres"
import { migrate } from "drizzle-orm/node-postgres/migrator"
import { Pool } from "pg"

const packageDir = path.resolve(path.dirname(fileURLToPath(import.meta.url)), "..")
const migrationsFolder = path.join(packageDir, "drizzle")

function resolveLocalPostgresUrl(databaseUrl: string | undefined): string {
  const url = databaseUrl?.trim()
  if (!url) {
    throw new Error("Set DATABASE_URL to a valid local PostgreSQL database URL.")
  }
  let parsed: URL
  try {
    parsed = new URL(url)
  } catch {
    throw new Error("Set DATABASE_URL to a valid local PostgreSQL database URL.")
  }
  if (parsed.protocol !== "postgres:" && parsed.protocol !== "postgresql:") {
    throw new Error("DATABASE_URL must use postgres:// or postgresql://")
  }
  if (!["localhost", "127.0.0.1", "[::1]", "::1"].includes(parsed.hostname)) {
    throw new Error("Local startup migrations require a loopback DATABASE_URL.")
  }
  return url
}

async function main() {
  const databaseUrl = resolveLocalPostgresUrl(process.env.DATABASE_URL)
  const pool = new Pool({ connectionString: databaseUrl })
  try {
    const db = drizzle(pool)
    console.log("[den-db] Applying PostgreSQL migrations...")
    await migrate(db, { migrationsFolder })
    console.log("[den-db] PostgreSQL migrations complete; services may start")
  } finally {
    await pool.end()
  }
}

main().catch((error) => {
  console.error(error instanceof Error ? error.message : String(error))
  process.exit(1)
})
