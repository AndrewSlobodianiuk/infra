# Встановлюємо Argo CD офіційним Helm-чартом
resource "helm_release" "argo_cd" {
  name             = "argocd"
  namespace        = var.namespace
  create_namespace = true

  repository = "https://argoproj.github.io/argo-helm"
  chart      = "argo-cd"
  version    = var.chart_version

  values = [file("${path.module}/values.yaml")]
}

# Локальний чарт створює Application та repository Secret.
# Окремий реліз, бо CRD "Application" з'являється лише після встановлення Argo CD.
resource "helm_release" "argo_apps" {
  count = var.repo_url == "" ? 0 : 1

  name      = "argocd-apps"
  namespace = var.namespace
  chart     = "${path.module}/charts"

  values = [yamlencode({
    repositories = [{
      name     = "gitops-repo"
      url      = var.repo_url
      username = var.repo_username
    }]
    applications = [{
      name           = "django-app"
      project        = "default"
      namespace      = var.app_namespace
      repoURL        = var.repo_url
      path           = "." # чарт лежить у корені репозиторію
      targetRevision = var.target_revision
    }]
  })]

  # Токен передаємо окремо, щоб Terraform не показував його в plan
  set_sensitive = var.repo_token == "" ? [] : [{
    name  = "repoToken"
    value = var.repo_token
  }]

  depends_on = [helm_release.argo_cd]
}
