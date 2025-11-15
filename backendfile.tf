# terraform/backend.tf
# Configures the local backend for Terraform state.

terraform {
  required_version = ">= 1.0.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}
# AWS Provider configuration

provider "aws" {
  region = var.aws_region
}