output "ecr_repository_url" {
  description = "URL ECR-репозиторію (для docker push/pull)"
  value       = module.ecr.repository_url
}

output "vpc_id" {
  description = "ID створеної VPC"
  value       = module.vpc.vpc_id
}

output "eks_cluster_endpoint" {
  description = "EKS API endpoint for connecting to the cluster"
  value       = module.eks.eks_cluster_endpoint
}

output "eks_cluster_name" {
  description = "Name of the EKS cluster"
  value       = module.eks.eks_cluster_name
}

output "eks_node_role_arn" {
  description = "IAM role ARN for EKS Worker Nodes"
  value       = module.eks.eks_node_role_arn
}


output "argocd_port_forward_command" {
  description = "Відкрити UI Argo CD"
  value       = module.argo_cd.port_forward_command
}

output "argocd_admin_password_command" {
  description = "Отримати пароль admin для Argo CD"
  value       = module.argo_cd.admin_password_command
}

output "github_actions_role_arn" {
  description = "Значення змінної AWS_ROLE_ARN у GitHub"
  value       = one(module.github_actions[*].role_arn)
}
