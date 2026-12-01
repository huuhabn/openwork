import { existsSync, readFileSync } from "node:fs"
import path from "node:path"
import { fileURLToPath } from "node:url"

function findEmailPackageDir(startDir: string) {
  let current = startDir
  for (let depth = 0; depth < 4; depth += 1) {
    if (existsSync(path.join(current, "package.json"))) {
      return current
    }
    const parent = path.dirname(current)
    if (parent === current) {
      break
    }
    current = parent
  }
  return path.resolve(startDir, "..")
}

function parseEnvFile(contents: string) {
  for (const rawLine of contents.split(/\r?\n/)) {
    const line = rawLine.trim()
    if (!line || line.startsWith("#")) {
      continue
    }

    const match = line.match(/^([A-Za-z_][A-Za-z0-9_]*)\s*=\s*(.*)$/)
    if (!match) {
      continue
    }

    const key = match[1]
    let value = (match[2] ?? "").trim()

    if ((value.startsWith('"') && value.endsWith('"')) || (value.startsWith("'") && value.endsWith("'"))) {
      value = value.slice(1, -1)
    }

    if (process.env[key] === undefined) {
      process.env[key] = value
    }
  }
}

function loadEnvFile(filePath: string) {
  if (!existsSync(filePath)) {
    return
  }

  parseEnvFile(readFileSync(filePath, "utf8"))
}

let loaded = false

export function loadEmailEnv() {
  if (loaded) {
    return
  }
  loaded = true

  const currentDir = path.dirname(fileURLToPath(import.meta.url))
  const packageDir = findEmailPackageDir(currentDir)

  for (const filePath of [
    path.join(packageDir, ".env.local"),
    path.join(packageDir, ".env"),
  ]) {
    loadEnvFile(filePath)
  }
}
