variable "github_repository" {
  description = "Репозиторій web-app (owner/name), якому дозволено push в ECR. Порожньо: роль не створюється"
  type        = string
  default     = ""
}

variable "gitops_repo_url" {
  description = "HTTPS URL репозиторію manifests, за яким стежить Argo CD. Порожньо: Application не створюється"
  type        = string
  default     = ""
}

variable "gitops_repo_username" {
  description = "Користувач для приватного репозиторію"
  type        = string
  default     = "git"
}

variable "gitops_repo_token" {
  description = "Токен для приватного репозиторію. Передавайте через TF_VAR_gitops_repo_token"
  type        = string
  default     = ""
  sensitive   = true
}
