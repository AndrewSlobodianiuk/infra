output "role_arn" {
  description = "Значення для змінної репозиторію AWS_ROLE_ARN"
  value       = aws_iam_role.github_actions.arn
}
