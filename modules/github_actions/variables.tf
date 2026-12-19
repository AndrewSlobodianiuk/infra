variable "github_repository" {
  description = "Репозиторій у форматі owner/name"
  type        = string
}

variable "branch" {
  description = "Гілка, з якої дозволено заходити в AWS"
  type        = string
  default     = "main"
}

variable "role_name" {
  description = "Назва IAM-ролі для GitHub Actions"
  type        = string
  default     = "github-actions-ecr-push"
}

variable "ecr_repository_arn" {
  description = "ARN ECR-репозиторію, куди дозволено push"
  type        = string
}
