# Підключаємо модуль для VPC
module "vpc" {
  source             = "../modules/vpc"                              # Шлях до модуля VPC
  vpc_cidr_block     = "10.0.0.0/16"                                 # CIDR блок для VPC
  public_subnets     = ["10.0.1.0/24", "10.0.2.0/24", "10.0.3.0/24"] # Публічні підмережі
  private_subnets    = ["10.0.4.0/24", "10.0.5.0/24", "10.0.6.0/24"] # Приватні підмережі
  availability_zones = ["us-east-1a", "us-east-1b", "us-east-1c"]    # Зони доступності
  vpc_name           = "vpc"                                         # Ім'я VPC
  cluster_name       = "eks-cluster-demo"                            # Назва EKS-кластера (для тегів підмереж)
}


module "ecr" {
  source          = "../modules/ecr" # Шлях до модуля
  repository_name = "app-repo"       # Назва репозиторію
  environment     = "dev"            # Середовище
}

module "eks" {
  source        = "../modules/eks"
  cluster_name  = "eks-cluster-demo"        # Назва кластера
  subnet_ids    = module.vpc.public_subnets # ID підмереж
  instance_type = "c7i-flex.large"          # Тип інстансів (дозволений на Free plan)
  desired_size  = 2                         # Бажана кількість нодів
  max_size      = 3                         # Максимальна кількість нодів
  min_size      = 2                         # Мінімальна кількість нодів

  depends_on = [module.vpc] # Чекаємо повної готовності мережі (маршрути, IGW)
}

# Argo CD: CD-частина. Встановлюється Helm'ом у створений кластер
module "argo_cd" {
  source        = "../modules/argo_cd"
  repo_url      = var.gitops_repo_url
  repo_username = var.gitops_repo_username
  repo_token    = var.gitops_repo_token

  depends_on = [module.eks]
}

# IAM-роль для GitHub Actions: CI-частина (замість Jenkins з курсу)
module "github_actions" {
  source             = "../modules/github_actions"
  count              = var.github_repository == "" ? 0 : 1
  github_repository  = var.github_repository
  ecr_repository_arn = module.ecr.repository_arn
}
