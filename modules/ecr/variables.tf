variable "repository_name" {
  description = "Назва ECR-репозиторію"
  type        = string
}

variable "environment" {
  description = "Середовище (dev, staging, prod) — додається в теги"
  type        = string
}
