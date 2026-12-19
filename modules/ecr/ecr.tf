# Створюємо ECR-репозиторій для Docker-образів
resource "aws_ecr_repository" "this" {
  name                 = var.repository_name
  image_tag_mutability = "MUTABLE" # Дозволяє перезаписувати теги (наприклад, latest)
  force_delete         = true      # Дозволяє видалити репозиторій разом з образами (зручно для навчання)

  # Автоматичне сканування образів на вразливості після push
  image_scanning_configuration {
    scan_on_push = true
  }

  # Шифрування образів у спокої
  encryption_configuration {
    encryption_type = "AES256"
  }

  tags = {
    Name        = var.repository_name
    Environment = var.environment
  }
}

# Політика життєвого циклу: зберігаємо лише 10 останніх образів
resource "aws_ecr_lifecycle_policy" "this" {
  repository = aws_ecr_repository.this.name

  policy = jsonencode({
    rules = [
      {
        rulePriority = 1
        description  = "Keep last 10 images"
        selection = {
          tagStatus   = "any"
          countType   = "imageCountMoreThan"
          countNumber = 10
        }
        action = {
          type = "expire"
        }
      }
    ]
  })
}
