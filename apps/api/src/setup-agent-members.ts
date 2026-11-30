import { and, eq, isNull } from "@saas/db/drizzle"
import { MemberTable } from "@saas/db/schema"

export function peopleMemberCondition() {
  return and(isNull(MemberTable.removedAt), eq(MemberTable.isSetupAgent, false))
}
