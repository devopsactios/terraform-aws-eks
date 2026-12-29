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

variable "cluster_security_group_ids" {
  description = "List of additional security group IDs to attach to the EKS control plane. Module consumer is responsible for creating these."
  type        = list(string)
  default     = []
}

variable "node_security_group_ids" {
  description = "List of security group IDs to attach to worker nodes via launch template. EKS cluster SG is always attached automatically."
  type        = list(string)
  default     = []
}


variable "node_instance_types" {
  type    = list(string)
  default = ["t3.medium"]
}

variable "node_capacity_type" {
  type    = string
  default = "ON_DEMAND"
}

variable "node_desired_size" {
  type    = number
  default = 2
}

variable "node_min_size" {
  type    = number
  default = 2
}

variable "node_max_size" {
  type    = number
  default = 4
}

variable "public_access_cidrs" {
  description = "Allowed CIDR blocks for EKS public API access"
  type        = list(string)
}
