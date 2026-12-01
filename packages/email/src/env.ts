import { loadEmailEnv } from "./load-env.js"
import type { EmailSendConfig } from "./send-email.js"

const DEFAULT_MAILPIT_HOST = "127.0.0.1"
const DEFAULT_MAILPIT_PORT = 1025
const DEFAULT_SMTP_PORT = 587
const DEFAULT_DEV_EMAIL_FROM = "OpenWork <dev@localhost>"

function optionalEnv(value: string | undefined) {
  const trimmed = value?.trim()
  return trimmed ? trimmed : undefined
}

function parseOptionalPort(value: string | undefined, fallback: number) {
  const raw = optionalEnv(value)
  if (!raw) {
    return fallback
  }
  const parsed = Number(raw)
  return Number.isInteger(parsed) && parsed >= 1 && parsed <= 65535 ? parsed : fallback
}

function parseOptionalBoolean(value: string | undefined) {
  const raw = optionalEnv(value)?.toLowerCase()
  if (raw === "true" || raw === "1") {
    return true
  }
  if (raw === "false" || raw === "0") {
    return false
  }
  return undefined
}

/**
 * Resolves email transport config from env vars.
 * Precedence: explicit SMTP_HOST -> RESEND_API_KEY -> Mailpit default (127.0.0.1:1025).
 */
export function resolveEmailConfigFromEnv(
  source: Record<string, string | undefined> = process.env,
): EmailSendConfig {
  if (source === process.env) {
    loadEmailEnv()
  }

  const devMode = optionalEnv(source.OPENWORK_DEV_MODE) === "1"
  const resendApiKey = optionalEnv(source.RESEND_API_KEY)
  const configuredHost = optionalEnv(source.SMTP_HOST)
  const from = optionalEnv(source.EMAIL_FROM) ?? (!resendApiKey ? DEFAULT_DEV_EMAIL_FROM : undefined)

  if (!configuredHost && resendApiKey) {
    return {
      devMode,
      from,
      resendApiKey,
    }
  }

  const host = configuredHost ?? DEFAULT_MAILPIT_HOST
  const port = parseOptionalPort(
    source.SMTP_PORT,
    configuredHost ? DEFAULT_SMTP_PORT : DEFAULT_MAILPIT_PORT,
  )
  const secure = parseOptionalBoolean(source.SMTP_SECURE) ?? (port === 465)
  const user = optionalEnv(source.SMTP_USER)
  const pass = optionalEnv(source.SMTP_PASS)

  return {
    devMode,
    from,
    smtp: {
      host,
      port,
      user,
      pass,
      secure,
    },
  }
}
