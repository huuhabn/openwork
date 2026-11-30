import type { Env, Hono } from "hono"
import { registerStripeWebhookRoutes } from "./stripe.js"

export function registerWebhookRoutes<T extends Env>(app: Hono<T>) {
  registerStripeWebhookRoutes(app)
}
