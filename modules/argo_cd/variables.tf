variable "namespace" {
  description = "Namespace для Argo CD"
  type        = string
  default     = "argocd"
}

variable "chart_version" {
  description = "Версія Helm-чарта argo-cd"
  type        = string
  default     = "10.20.12"
}

variable "repo_url" {
  description = "HTTPS URL репозиторію manifests. Порожній рядок: Application не створюється"
  type        = string
  default     = ""
}

variable "target_revision" {
  description = "Гілка, за якою стежить Argo CD"
  type        = string
  default     = "main"
}

variable "app_namespace" {
  description = "Namespace, у який деплоїться застосунок"
  type        = string
  default     = "django"
}

variable "repo_username" {
  description = "Користувач для приватного репозиторію"
  type        = string
  default     = "git"
}

variable "repo_token" {
  description = "Токен для приватного репозиторію (для публічного не потрібен)"
  type        = string
  default     = ""
  sensitive   = true
}
