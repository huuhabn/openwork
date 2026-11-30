import { readBaseUrlEnv } from "@saas/shared/types/url";
import { denUrls } from "@saas/shared/utils";

export function readPublicWebOrigin(env: NodeJS.ProcessEnv = process.env): string | null {
  try {
    return denUrls(env).web;
  } catch {
    return readBaseUrlEnv(env, "DEN_WEB_PUBLIC_ORIGIN");
  }
}
