import { denApiEndpoint } from "../../(bo)/_lib/den-api-origin";
import { getRuntimeConfig } from "../../(bo)/_lib/runtime-config";

export async function gatewayBrowserEndpoint(path: string) {
  await getRuntimeConfig();
  return denApiEndpoint(path);
}
