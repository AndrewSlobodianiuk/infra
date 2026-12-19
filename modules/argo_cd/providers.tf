# Модуль лише оголошує, які провайдери йому потрібні.
# Саме підключення до кластера налаштовується в environments/providers.tf.
terraform {
  required_providers {
    helm = {
      source  = "hashicorp/helm"
      version = "~> 3.0"
    }
  }
}
