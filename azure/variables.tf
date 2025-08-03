# Input variables for the Azure Terraform configuration
# These allow you to customize the deployment without modifying the main code

variable "azure_region" {
  description = "Azure region where resources will be created"
  type        = string
  default     = "East US"
  
  validation {
    condition = contains([
      "East US", "East US 2", "West US", "West US 2", "West US 3",
      "Central US", "North Central US", "South Central US", "West Central US",
      "Canada Central", "Canada East", "UK South", "UK West",
      "West Europe", "North Europe", "France Central", "Germany West Central",
      "Switzerland North", "Norway East", "Sweden Central"
    ], var.azure_region)
    error_message = "Azure region must be a valid Azure region."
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

variable "vnet_cidr" {
  description = "CIDR block for the Virtual Network"
  type        = string
  default     = "10.0.0.0/16"
  
  validation {
    condition = can(cidrhost(var.vnet_cidr, 0))
    error_message = "VNet CIDR must be a valid IPv4 CIDR block."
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

variable "vm_size" {
  description = "Azure VM size"
  type        = string
  default     = "Standard_B1s"
  
  validation {
    condition = contains([
      "Standard_B1s", "Standard_B1ms", "Standard_B2s", "Standard_B2ms",
      "Standard_D2s_v3", "Standard_D2s_v4", "Standard_D2s_v5"
    ], var.vm_size)
    error_message = "VM size must be one of the allowed types for cost optimization."
  }
}

variable "admin_username" {
  description = "Admin username for the VM"
  type        = string
  default     = "azureuser"
  
  validation {
    condition = can(regex("^[a-zA-Z][a-zA-Z0-9-]*$", var.admin_username))
    error_message = "Admin username must start with a letter and contain only letters, numbers, and hyphens."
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
  # Common tags applied to all resources
  common_tags = {
    Environment = var.environment
    Project     = var.project_name
    ManagedBy   = "terraform"
    CloudProvider = "azure"
    CreatedAt   = timestamp()
  }
  
  # Resource name prefix
  name_prefix = "${var.project_name}-${var.environment}"
}
