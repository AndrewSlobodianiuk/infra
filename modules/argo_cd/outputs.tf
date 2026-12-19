# Пароль навмисно не читаємо через Terraform: інакше він потрапив би у state.
output "namespace" {
  description = "Namespace, у якому встановлено Argo CD"
  value       = helm_release.argo_cd.namespace
}

output "port_forward_command" {
  description = "Відкрити UI: https://localhost:8080"
  value       = "kubectl -n ${var.namespace} port-forward svc/argocd-server 8080:443"
}

output "admin_password_command" {
  description = "Початковий пароль користувача admin"
  value       = "kubectl -n ${var.namespace} get secret argocd-initial-admin-secret -o jsonpath='{.data.password}' | base64 -d"
}
