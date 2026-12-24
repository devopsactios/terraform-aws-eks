variable "project" {
  description = "Project name used for resource naming and tagging (e.g. roboshop)"
  type        = string
}

variable "environment" {
  description = "Deployment environment. Must be one of: dev, qa, uat, prod"
  type        = string
  validation {
    condition     = contains(["dev", "qa", "uat", "prod"], var.environment)
    error_message = "Environment must be one of: dev, qa, uat, prod."
  }
}

variable "vpc_id" {
  description = "ID of the VPC where the EKS cluster will be created"
  type        = string
}

variable "private_subnet_ids" {
  description = "List of private subnet IDs for the EKS control plane and node groups"
  type        = list(string)
}

variable "cluster_version" {
  description = "Kubernetes version for the EKS cluster control plane (e.g. 1.30)"
  type        = string
  default     = "1.34"
}

variable "cluster_tags" {
  description = "Additional tags to merge onto the EKS cluster resource"
  type        = map(string)
  default     = {}
}