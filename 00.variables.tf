
variable "region" {
  description = "AWS region"
  default     = "us-east-1"
  type        = string
}

variable "project_name" {
  description = "Project name used in resource naming"
  type        = string
  default     = "aws-poc"
}

variable "app_image_identifier" {
  description = "Container image for App Runner (ECR or ECR Public URI)"
  type        = string
  default     = "public.ecr.aws/aws-containers/hello-app-runner:latest"
}

variable "db_name" {
  description = "RDS database name"
  type        = string
  default     = "myappdb"
}

variable "db_username" {
  description = "RDS master username"
  type        = string
  default     = "appuser"
}

variable "db_instance_class" {
  description = "RDS instance class"
  type        = string
  default     = "db.t4g.micro"
}

variable "db_allocated_storage" {
  description = "RDS allocated storage in GB"
  type        = number
  default     = 20
}

variable "db_engine_version" {
  description = "PostgreSQL engine version"
  type        = string
  default     = "15.7"
}

variable "apprunner_cpu" {
  description = "App Runner CPU configuration"
  type        = string
  default     = "1024"
}

variable "apprunner_memory" {
  description = "App Runner memory configuration"
  type        = string
  default     = "2048"
}

variable "enable_public_access" {
  description = "Whether App Runner service is publicly accessible"
  type        = bool
  default     = true
}

variable "db_password" {
  description = "Optional fixed DB password (leave null to auto-generate)"
  type        = string
  sensitive   = true
  default     = null
}

locals {
  common_labels = {
    purpose       = "poc"
    environnement = "dev"
    project       = var.project_name
  }
}