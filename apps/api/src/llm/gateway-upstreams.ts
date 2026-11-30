const AWS_REGION_RE = /^[a-z]{2}(-[a-z]+)+-\d+$/

export function isAwsRegion(value: unknown): value is string {
  return typeof value === "string" && AWS_REGION_RE.test(value.trim())
}

export function vertexPublisherBase(settings: Record<string, unknown>, publisher: "google" | "anthropic"): string | null {
  const project = typeof settings.project === "string" ? settings.project.trim() : ""
  const location = typeof settings.location === "string" ? settings.location.trim() : ""
  if (!project || !location) return null
  const host = location === "global" ? "aiplatform.googleapis.com" : `${location}-aiplatform.googleapis.com`
  return `https://${host}/v1/projects/${encodeURIComponent(project)}/locations/${encodeURIComponent(location)}/publishers/${publisher}`
}

export function inferenceEgressAllowedOrigins(): Set<string> {
  return new Set()
}

export function validateInferenceUrl(rawUrl: string | URL, _opts?: { base?: boolean; allowedOrigins?: Set<string> }): string {
  const parsed = typeof rawUrl === "string" ? new URL(rawUrl) : rawUrl
  if (parsed.protocol !== "https:" && parsed.protocol !== "http:") {
    throw new Error(`Invalid inference URL protocol: ${parsed.protocol}`)
  }
  return parsed.toString()
}

export function createInferenceEgressFetch(_opts?: { allowedOrigins?: Set<string> }) {
  return (input: RequestInfo | URL, init?: RequestInit) => fetch(input, init)
}

export async function logoutAwsSso(input: {
  region: string
  accessToken: string
  fetchImpl?: (input: RequestInfo | URL, init?: RequestInit) => Promise<Response>
  signal?: AbortSignal
}): Promise<boolean> {
  if (!isAwsRegion(input.region)) return false
  const fetchFn = input.fetchImpl ?? fetch
  try {
    const res = await fetchFn(`https://oidc.${input.region}.amazonaws.com/logout`, {
      method: "POST",
      headers: { Authorization: `Bearer ${input.accessToken}` },
      signal: input.signal,
    })
    return res.ok
  } catch {
    return false
  }
}
