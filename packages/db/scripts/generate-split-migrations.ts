import fs from "node:fs"
import path from "node:path"
import { execSync } from "node:child_process"
import { fileURLToPath } from "node:url"

const __dirname = path.dirname(fileURLToPath(import.meta.url))
const packageDir = path.resolve(__dirname, "..")
const drizzleDir = path.join(packageDir, "drizzle")

// Clear existing files in drizzleDir
if (fs.existsSync(drizzleDir)) {
  for (const file of fs.readdirSync(drizzleDir)) {
    fs.rmSync(path.join(drizzleDir, file), { recursive: true, force: true })
  }
} else {
  fs.mkdirSync(drizzleDir, { recursive: true })
}

const steps = [
  { name: "base", exports: ["./schema/base/index"] },
  { name: "auth", exports: ["./schema/base/index", "./schema/auth/index"] },
  { name: "organization", exports: ["./schema/base/index", "./schema/auth/index", "./schema/organization/index"] },
  { name: "permissions", exports: ["./schema/base/index", "./schema/auth/index", "./schema/organization/index", "./schema/permissions/index"] },
  { name: "inference", exports: ["./schema/base/index", "./schema/auth/index", "./schema/organization/index", "./schema/permissions/index", "./schema/inference/index"] },
  { name: "agents", exports: ["./schema/base/index", "./schema/auth/index", "./schema/organization/index", "./schema/permissions/index", "./schema/inference/index", "./schema/agents/index"] },
  { name: "workers", exports: ["./schema/base/index", "./schema/auth/index", "./schema/organization/index", "./schema/permissions/index", "./schema/inference/index", "./schema/agents/index", "./schema/workers/index"] },
  { name: "plugins_audit", exports: ["./schema/base/index", "./schema/auth/index", "./schema/organization/index", "./schema/permissions/index", "./schema/inference/index", "./schema/agents/index", "./schema/workers/index", "./schema/plugins-audit/index"] },
]

const tmpSchemaPath = path.join(packageDir, "src", "tmp-generate-schema.ts")

for (let i = 0; i < steps.length; i++) {
  const step = steps[i]
  console.log(`\n========================================`)
  console.log(`Generating Step ${i}: ${step.name}`)
  console.log(`========================================`)
  const content = step.exports.map((e) => `export * from "${e}"`).join("\n") + "\n"
  fs.writeFileSync(tmpSchemaPath, content, "utf8")

  const cmd = `node --conditions=development --import tsx ./node_modules/drizzle-kit/bin.cjs generate --dialect postgresql --schema ./src/tmp-generate-schema.ts --out ./drizzle --name ${step.name}`
  execSync(cmd, { cwd: packageDir, stdio: "inherit" })
}

if (fs.existsSync(tmpSchemaPath)) {
  fs.unlinkSync(tmpSchemaPath)
}

console.log("\nAll 8 migrations generated successfully!")
