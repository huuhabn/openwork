import { Server } from "node:http"
import { DEN_HTTP_KEEP_ALIVE_TIMEOUT_MS, serveDenHttp } from "./http-server.js"
import { DEN_SHUTDOWN_DRAIN_MS, installGracefulShutdown, trackEventStreams } from "./graceful-shutdown.js"
import { markDraining } from "./drain-state.js"
import app from "./app.js"
import { env } from "./env.js"
import { appLogger } from "./observability/logger.js"
import { shutdownObservability } from "./observability/runtime.js"
import { startScimMaintenanceLoop } from "./scim-maintenance.js"
import { startBillingInvitationExpiryLoop } from "./billing-invitation-expiry.js"
import { startLifecycleEmailLoop } from "./lifecycle-emails/index.js"
import { markServerListening } from "./server-start.js"

const stopScimMaintenanceLoop = startScimMaintenanceLoop()
const stopBillingInvitationExpiryLoop = startBillingInvitationExpiryLoop()
const stopLifecycleEmailLoop = startLifecycleEmailLoop()

const bindHost = process.env.DEN_BIND_HOST?.trim()
const server = serveDenHttp(
  { fetch: trackEventStreams(app.fetch), port: env.port, ...(bindHost ? { hostname: bindHost } : {}) },
  (info) => {
    markServerListening()
    appLogger.info("server listening", { component: "server", port: info.port, keep_alive_timeout_ms: DEN_HTTP_KEEP_ALIVE_TIMEOUT_MS })
  },
)

if (!(server instanceof Server)) throw new Error("den-api expects an HTTP/1.1 server")

const OBSERVABILITY_SHUTDOWN_TIMEOUT_MS = 2_500

async function stopBackgroundLoops() {
  const results = await Promise.allSettled([
    stopScimMaintenanceLoop(),
    stopBillingInvitationExpiryLoop(),
    stopLifecycleEmailLoop(),
  ])
  for (const result of results) {
    if (result.status === "rejected") {
      appLogger.error("background loop shutdown failed", { error: result.reason })
    }
  }
}

installGracefulShutdown(server, {
  drainTimeoutMs: DEN_SHUTDOWN_DRAIN_MS,
  onDrainStart: markDraining,
  stopBackgroundWork: stopBackgroundLoops,
  afterStop: shutdownObservability,
  afterStopTimeoutMs: OBSERVABILITY_SHUTDOWN_TIMEOUT_MS,
  log: (message, details) => appLogger.info(`shutdown: ${message}`, { component: "server", ...details }),
})
