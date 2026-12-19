# Стан зберігається в бакеті, створеному в bootstrap/.
# Значення тут не можуть бути змінними, тому вказані явно.
terraform {
  backend "s3" {
    bucket         = "terraform-state-andrii-test-2026-001"    # Бакет із bootstrap/
    key            = "infra-pet-project/dev/terraform.tfstate" # Шлях до файлу стейту
    region         = "us-east-1"
    dynamodb_table = "terraform-locks" # Таблиця із bootstrap/
    encrypt        = true
  }
}
