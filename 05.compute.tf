resource "aws_iam_role" "apprunner_instance" {
  name = "${var.project_name}-apprunner-instance-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Principal = {
          Service = "tasks.apprunner.amazonaws.com"
        }
        Action = "sts:AssumeRole"
      }
    ]
  })
}

resource "aws_iam_role_policy" "apprunner_s3_access" {
  name = "${var.project_name}-apprunner-s3-access"
  role = aws_iam_role.apprunner_instance.id

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Action = [
          "s3:GetObject",
          "s3:PutObject",
          "s3:DeleteObject",
          "s3:ListBucket"
        ]
        Resource = [
          aws_s3_bucket.static_assets.arn,
          "${aws_s3_bucket.static_assets.arn}/*"
        ]
      }
    ]
  })
}

resource "aws_apprunner_service" "app_service" {
  service_name = "${var.project_name}-service"

  source_configuration {
    auto_deployments_enabled = false

    image_repository {
      image_configuration {
        port = "8080"

        runtime_environment_variables = {
          DB_HOST     = aws_db_instance.main.address
          DB_USER     = var.db_username
          DB_NAME     = var.db_name
          BUCKET_NAME = aws_s3_bucket.static_assets.bucket
        }

        runtime_environment_secrets = {
          DB_PASS = aws_secretsmanager_secret.db_password.arn
        }
      }

      image_identifier      = var.app_image_identifier
      image_repository_type = "ECR_PUBLIC"
    }
  }

  instance_configuration {
    cpu               = var.apprunner_cpu
    memory            = var.apprunner_memory
    instance_role_arn = aws_iam_role.apprunner_instance.arn
  }

  network_configuration {
    egress_configuration {
      egress_type = "DEFAULT"
    }

    ingress_configuration {
      is_publicly_accessible = var.enable_public_access
    }
  }

  tags = {
    Name = "${var.project_name}-service"
  }
}
