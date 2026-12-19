# infra

Terraform: мережа, ECR, EKS, Argo CD та IAM-роль для CI.

```
infra/
├── bootstrap/      # один раз: S3 + DynamoDB для стейту (локальний стейт)
├── environments/   # основна інфраструктура (стейт у S3)
└── modules/
    ├── s3-backend/  vpc/  ecr/
    ├── eks/             # кластер, вузли, EBS CSI driver, metrics-server
    ├── argo_cd/         # Argo CD + Application, що дивиться в manifests
    └── github_actions/  # IAM-роль для CI з web-app
```

## Запуск

Коштує грошей, поки працює: EKS control plane, 2 × c7i-flex.large, EBS-диск.
Потрібні `aws`, `terraform`, `kubectl`. Команди виконуються з цієї папки.

1. Створіть на GitHub репозиторії `web-app` і `manifests` та запуште в них відповідні папки.

2. Стейт (один раз):

```bash
terraform -chdir=bootstrap init
```
```bash
terraform -chdir=bootstrap apply
```

3. Інфраструктура:

```bash
cp environments/terraform.tfvars.example environments/terraform.tfvars
```

Впишіть свої репозиторії. Якщо `manifests` приватний, передайте токен на читання
через змінну `TF_VAR_gitops_repo_token`. Потім:

```bash
terraform -chdir=environments init
```
```bash
terraform -chdir=environments apply
```

4. Доступ до кластера і секрет застосунку:

```bash
aws eks update-kubeconfig --region us-east-1 --name eks-cluster-demo
```
```bash
kubectl create namespace django --dry-run=client -o yaml | kubectl apply -f -
```
```bash
kubectl -n django create secret generic django-secret --from-literal=POSTGRES_PASSWORD="$(openssl rand -hex 16)" --from-literal=DJANGO_SECRET_KEY="$(openssl rand -hex 32)"
```

5. Налаштуйте CI за README репозиторію `web-app` і запустіть build-and-deploy (Run workflow).
   До першого запуску поди в статусі ImagePullBackOff, це нормально.

6. Перевірка: команди для Argo CD є в outputs. Застосунок:

```bash
kubectl -n django port-forward svc/django-app-django 8000:80
```

Відкрити http://localhost:8000/admin/

## Видалення

PVC бази не видаляється разом із застосунком, а EBS-диск продовжить коштувати.
Тому спочатку приберіть Application і диск (поки кластер живий):

```bash
terraform -chdir=environments destroy -target=module.argo_cd.helm_release.argo_apps
```
```bash
kubectl -n django delete pvc --all
```
```bash
terraform -chdir=environments destroy
```

`bootstrap/` можна залишити. Щоб видалити і його, спершу очистіть бакет з усіма версіями.

## Що змінити для продакшену

- приватні підмережі для вузлів + NAT Gateway;
- Amazon RDS замість PostgreSQL у кластері;
- Ingress із TLS замість port-forward;
- секрети через AWS Secrets Manager (External Secrets).
