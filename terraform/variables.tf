variable "region" {
  description = "Cloud provider region"
  type        = string
  default     = "us-east-1"
}

variable "environment" {
  description = "Deployment environment (dev, staging, prod)"
  type        = string
  default     = "dev"
}

variable "gcp_project" {
  description = "GCP project ID (only for GCP deployments)"
  type        = string
  default     = ""
}

variable "neo4j_password" {
  description = "Neo4j database password"
  type        = string
  sensitive   = true
  default     = "changeme"
}

variable "gateway_replicas" {
  description = "Number of gateway service replicas"
  type        = number
  default     = 2
}

variable "web_replicas" {
  description = "Number of web service replicas"
  type        = number
  default     = 2
}
