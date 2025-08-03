# Input variables for the Google Cloud Terraform configuration
# These allow you to customize the deployment without modifying the main code

variable "project_id" {
  description = "Google Cloud Project ID"
  type        = string
  
  validation {
    condition = can(regex("^[a-z0-9-]+$", var.project_id))
    error_message = "Project ID can only contain lowercase letters, numbers, and hyphens."
  }
}

variable "gcp_region" {
  description = "Google Cloud region where resources will be created"
  type        = string
  default     = "us-central1"
  
  validation {
    condition = contains([
      "us-central1", "us-east1", "us-east4", "us-west1", "us-west2", "us-west3", "us-west4",
      "europe-west1", "europe-west2", "europe-west3", "europe-west4", "europe-west6",
      "europe-north1", "europe-central2", "asia-east1", "asia-east2", "asia-northeast1",
      "asia-northeast2", "asia-northeast3", "asia-south1", "asia-south2", "asia-southeast1",
      "asia-southeast2", "australia-southeast1", "australia-southeast2"
    ], var.gcp_region)
    error_message = "GCP region must be a valid Google Cloud region."
  }
}

variable "gcp_zone" {
  description = "Google Cloud zone where resources will be created"
  type        = string
  default     = "us-central1-a"
  
  validation {
    condition = can(regex("^[a-z0-9-]+$", var.gcp_zone))
    error_message = "GCP zone must be a valid Google Cloud zone."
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

variable "subnet_cidr" {
  description = "CIDR block for the subnet"
  type        = string
  default     = "10.0.1.0/24"
  
  validation {
    condition = can(cidrhost(var.subnet_cidr, 0))
    error_message = "Subnet CIDR must be a valid IPv4 CIDR block."
  }
}

variable "machine_type" {
  description = "Google Cloud machine type"
  type        = string
  default     = "e2-micro"
  
  validation {
    condition = contains([
      "e2-micro", "e2-small", "e2-medium", "e2-standard-2", "e2-standard-4",
      "n1-standard-1", "n1-standard-2", "n2-standard-2", "n2-standard-4"
    ], var.machine_type)
    error_message = "Machine type must be one of the allowed types for cost optimization."
  }
}

variable "ssh_username" {
  description = "SSH username for VM access"
  type        = string
  default     = "gceuser"
  
  validation {
    condition = can(regex("^[a-zA-Z][a-zA-Z0-9-]*$", var.ssh_username))
    error_message = "SSH username must start with a letter and contain only letters, numbers, and hyphens."
  }
}

variable "ssh_public_key" {
  description = "SSH public key for VM access (if null, will try to read from ~/.ssh/id_rsa.pub)"
  type        = string
  default     = null
  sensitive   = true
}

variable "ssh_cidr" {
  description = "CIDR block that can access the VM via SSH"
  type        = string
  default     = "0.0.0.0/0"  # WARNING: This allows SSH from anywhere - restrict in production!
  
  validation {
    condition = can(cidrhost(var.ssh_cidr, 0))
    error_message = "SSH CIDR must be a valid IPv4 CIDR block."
  }
}

# Local values for computed configurations
locals {
  # Common labels applied to all resources
  common_labels = {
    environment    = var.environment
    project        = var.project_name
    managed-by     = "terraform"
    cloud-provider = "gcp"
  }
  
  # Resource name prefix
  name_prefix = "${var.project_name}-${var.environment}"
}
