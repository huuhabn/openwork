export class PluginArchRouteFailure extends Error {
  constructor(
    readonly status: 400 | 404 | 409 | 413 | 502,
    readonly error: string,
    message: string,
    options?: ErrorOptions,
  ) {
    super(message, options)
    this.name = "PluginArchRouteFailure"
  }
}

export function deriveSkillProjection(value: { rawSourceText?: string | null; title?: string | null }) {
  const title = value.title?.trim() || "skill"
  return { title, description: "", name: title }
}

export async function createPluginBundle(_input: Record<string, unknown>): Promise<never> {
  throw new PluginArchRouteFailure(400, "plugin_system_disabled", "Plugin system is disabled in this SaaS build.")
}
