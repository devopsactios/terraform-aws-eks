locals {
  common_tags = {
    Project     = var.project
    Environment = var.environment
    Terraform   = "true"
  }

  resource_name = "${var.project}-${var.environment}"
}