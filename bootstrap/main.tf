# BOOTSTRAP: запускається ОДИН раз з локальним станом.
# Створює лише сховище для стану основної інфраструктури (папка environments/).
# Цей проєкт НЕ використовує remote backend — інакше виникла б проблема «курки та яйця».

module "s3_backend" {
  source      = "../modules/s3-backend"
  bucket_name = "terraform-state-andrii-test-2026-001" # Має збігатися з bucket у environments/backend.tf
  table_name  = "terraform-locks"                      # Має збігатися з dynamodb_table у environments/backend.tf
}
