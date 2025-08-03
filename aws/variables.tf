# Input variables for the Terraform configuration
# These allow you to customize the deployment without modifying the main code

variable "aws_region" {
  description = "AWS region where resources will be created"
  type        = string
  default     = "us-west-2"
  
  validation {
    condition = can(regex("^[a-z]{2}-[a-z]+-[0-9]$", var.aws_region))
    error_message = "AWS region must be in the format like 'us-west-2'."
  }
}

variable "environment" {
  description = "Environment name (dev, staging, prod)"
  type        = string
  default     = "dev"
  
  validation {
    condition = contains(["dev", "staging", "prod"], var.environment)
    error_message = "Environment must be one of: dev, staging, prod."
  }
}

variable "project_name" {
  description = "Name of the project, used for resource naming"
  type        = string
  default     = "terraform-learning"
  
  validation {
    condition = can(regex("^[a-z0-9-]+$", var.project_name))
    error_message = "Project name can only contain lowercase letters, numbers, and hyphens."
  }
}

variable "vpc_cidr" {
  description = "CIDR block for the VPC"
  type        = string
  default     = "10.0.0.0/16"
  
  validation {
    condition = can(cidrhost(var.vpc_cidr, 0))
    error_message = "VPC CIDR must be a valid IPv4 CIDR block."
  }
}

variable "public_subnet_cidr" {
  description = "CIDR block for the public subnet"
  type        = string
  default     = "10.0.1.0/24"
  
  validation {
    condition = can(cidrhost(var.public_subnet_cidr, 0))
    error_message = "Public subnet CIDR must be a valid IPv4 CIDR block."
  }
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t2.micro"
  
  validation {
    condition = contains([
      "t2.micro", "t2.small", "t2.medium", 
      "t3.micro", "t3.small", "t3.medium",
      "t3a.micro", "t3a.small", "t3a.medium"
    ], var.instance_type)
    error_message = "Instance type must be one of the allowed types for cost optimization."
  }
}

variable "key_pair_name" {
  description = "Name of the AWS key pair to use for EC2 instance access"
  type        = string
  default     = null
  
  validation {
    condition = var.key_pair_name == null || can(regex("^[a-zA-Z0-9-_]+$", var.key_pair_name))
    error_message = "Key pair name can only contain letters, numbers, hyphens, and underscores."
  }
}

variable "ssh_cidr" {
  description = "CIDR block that can access the instance via SSH"
  type        = string
  default     = "0.0.0.0/0"  # WARNING: This allows SSH from anywhere - restrict in production!
  
  validation {
    condition = can(cidrhost(var.ssh_cidr, 0))
    error_message = "SSH CIDR must be a valid IPv4 CIDR block."
  }
}

# Local values for computed configurations
locals {
  # Common tags applied to all resources
  common_tags = {
    Environment = var.environment
    Project     = var.project_name
    ManagedBy   = "terraform"
    CreatedAt   = timestamp()
  }
  
  # Availability zone count
  az_count = length(data.aws_availability_zones.available.names)
  
  # Resource name prefix
  name_prefix = "${var.project_name}-${var.environment}"
}
