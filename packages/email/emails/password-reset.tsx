import { PasswordResetEmail, type PasswordResetEmailProps } from "../src/templates/password-reset"

export default function PasswordResetPreview(props: PasswordResetEmailProps) {
  return <PasswordResetEmail {...props} />
}

PasswordResetPreview.PreviewProps = {
  resetLink: "https://app.vexaltrix.com/api/auth/reset-password/example-token?callbackURL=https%3A%2F%2Fapp.vexaltrix.com%2Freset-password",
} satisfies PasswordResetEmailProps
