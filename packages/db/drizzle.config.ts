import "./src/load-env.ts"
import { defineConfig } from "drizzle-kit"

const databaseUrl = process.env.DATABASE_URL?.trim()

function isOfflineSchemaCommand() {
  return process.argv.some((arg) => arg === "generate" || arg === "export")
}

function resolveDrizzleDbCredentials() {
  if (databaseUrl) {
    return { url: databaseUrl }
  }

  if (isOfflineSchemaCommand()) {
    return { url: "postgresql://postgres:postgres@127.0.0.1:5432/openwork_den" }
  }

  throw new Error("Provide DATABASE_URL for PostgreSQL")
}

export default defineConfig({
  dialect: "postgresql",
  schema: "./src/schema.ts",
  out: "./drizzle",
  dbCredentials: resolveDrizzleDbCredentials(),
})
