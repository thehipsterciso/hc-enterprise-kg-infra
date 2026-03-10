# hc-enterprise-kg-infra — Terraform root module
#
# Cloud provider placeholder. Uncomment and configure the desired provider.
# Supports AWS (ECS/EKS) or GCP (Cloud Run/GKE).

terraform {
  required_version = ">= 1.5.0"

  required_providers {
    # Uncomment one:

    # aws = {
    #   source  = "hashicorp/aws"
    #   version = "~> 5.0"
    # }

    # google = {
    #   source  = "hashicorp/google"
    #   version = "~> 5.0"
    # }
  }

  # Remote state — uncomment and configure
  # backend "s3" {
  #   bucket = "hc-kg-terraform-state"
  #   key    = "infra/terraform.tfstate"
  #   region = "us-east-1"
  # }
}

# provider "aws" {
#   region = var.region
# }

# provider "google" {
#   project = var.gcp_project
#   region  = var.region
# }

# TODO: Add modules for:
# - VPC / networking
# - ECS/EKS or Cloud Run/GKE cluster
# - RDS/CloudSQL for persistent storage
# - Neo4j managed instance
# - Load balancer
# - IAM roles and policies
