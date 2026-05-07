# Optional standalone example for app-specific secret storage in AWS.

resource "aws_secretsmanager_secret" "app_secret" {
  name = "app/custom-secret"
}

resource "aws_secretsmanager_secret_version" "app_secret_value" {
  secret_id     = aws_secretsmanager_secret.app_secret.id
  secret_string = "change-me"
}
