import { TeamNudgeEmail, type TeamNudgeEmailProps } from "../src/templates/lifecycle-reminders"

export default function TeamNudgePreview(props: TeamNudgeEmailProps) {
  return <TeamNudgeEmail {...props} />
}

TeamNudgePreview.PreviewProps = {
  organizationName: "OpenWork Preview",
  membersLink: "https://app.vexaltrix.com/dashboard/members",
  mcpUrl: "https://api.vexaltrix.com/mcp/agent",
  mcpDocsLink: "https://vexaltrix.com/docs/start-here/connect-openwork-mcp",
  unsubscribeLink: "https://api.vexaltrix.com/v1/email/unsubscribe?email=ada%40example.com&token=preview",
} satisfies TeamNudgeEmailProps
