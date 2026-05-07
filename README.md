# AWS POC: App Runner + S3 + SQL (RDS PostgreSQL)

This Terraform project deploys a serverless container application on AWS with:

- AWS App Runner for the application runtime
- Amazon S3 for static files/uploads
- Amazon RDS PostgreSQL as managed SQL database
- AWS Secrets Manager for DB password injection
- A private VPC path between App Runner and RDS

## Architecture

1. App Runner runs a container image (`app_image_identifier`).
2. App Runner egress is attached to a VPC connector.
3. The app connects to RDS PostgreSQL on private subnets.
4. The app reads/writes files to an S3 bucket.
5. `DB_PASS` is injected from Secrets Manager.

## Files

- `main.tf`: Terraform + AWS provider setup
- `00.variables.tf`: input variables
- `02.network.tf`: VPC, subnets, and security groups
- `03.database.tf`: RDS + Secrets Manager
- `04.storage.tf`: S3 bucket + CORS
- `05.cloud_run.tf`: App Runner service and IAM

## Usage

```bash
terraform init
terraform plan
terraform apply
```

## Important Variables

- `region`: AWS region (default `us-east-1`)
- `project_name`: resource naming prefix
- `app_image_identifier`: container image used by App Runner
- `db_name`, `db_username`, `db_instance_class`, `db_engine_version`
- `db_password`: optional fixed password; if null, Terraform generates one

## Notes

- The current App Runner image repository type is `ECR_PUBLIC`.
- If you use private ECR, switch `image_repository_type` and add an access role.
- S3 bucket name is auto-suffixed for global uniqueness.
