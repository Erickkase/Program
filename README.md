# Diagnostico (Frontend + Backend + DB) — Docker + Terraform (ASG + ALB + RDS)

This repo is prepared to meet requirements:
- Dockerized app (frontend + backend + database for local)
- Branches: `qa` and `main`
- PR reviews before merging
- Terraform deploy to AWS with:
  - ALB (Load Balancer) -> provides DNS name
  - ASG with 2-3 instances
  - RDS PostgreSQL (single DB for the whole ASG)
- ALB DNS can be pointed from Cloudflare via CNAME

## Local run (Docker)
1. Copy env:
```bash
cp .env.example .env
```
2. Run:
```bash
docker compose up --build
```
3. Open:
- Frontend: http://localhost:5500
- Backend:  http://localhost:8000

The frontend proxies API calls to `/api/*` -> backend.

## Terraform (AWS)
Terraform code lives in `infra/terraform`.

### Required variables
- `env` => `qa` or `main`
- `dockerhub_user` => e.g. `erickkase`
- `db_password` => password for RDS

### Example
```bash
cd infra/terraform
terraform init
terraform apply -auto-approve \
  -var="env=qa" \
  -var="dockerhub_user=YOUR_DOCKERHUB_USER" \
  -var="frontend_image=diagnostico-frontend:qa" \
  -var="backend_image=diagnostico-backend:qa" \
  -var="db_password=YOUR_PASSWORD"
```

After apply, Terraform outputs `alb_dns_name`.

## Cloudflare (DNS)
Create a DNS record:
- Type: CNAME
- Name: `qa` (or `app`)
- Target: `<alb_dns_name>`
- Proxy: DNS only (recommended for demos)

## GitHub Actions
Workflows:
- `.github/workflows/deploy-qa.yml` on branch `qa`
- `.github/workflows/deploy-prod.yml` on branch `main`

Secrets needed:
- `DOCKERHUB_USER`
- `DOCKERHUB_TOKEN`
- `AWS_ACCESS_KEY_ID`
- `AWS_SECRET_ACCESS_KEY`
- `AWS_SESSION_TOKEN`
- `DB_PASSWORD_QA`
- `DB_PASSWORD_PROD`

> Tip: Use GitHub **Environments** to require approvals for production.
