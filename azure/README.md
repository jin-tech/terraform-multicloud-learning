# Azure Terraform Learning Project

This project demonstrates Terraform Infrastructure as Code using Microsoft Azure.

## What This Creates

- **Resource Group**: Container for all resources
- **Virtual Network**: Isolated network environment
- **Public Subnet**: Network segment with internet access
- **Network Security Group**: Firewall rules for web server
- **Public IP**: Static external IP address
- **Virtual Machine**: Ubuntu 22.04 LTS with Nginx web server
- **Storage Account**: Blob storage with versioning

## Prerequisites

1. **Azure Account**: Active Azure subscription
2. **Azure CLI**: Installed and authenticated
3. **Terraform**: Version 1.0 or later
4. **SSH Keys**: For secure VM access (required)

## Setup

### 1. Authenticate with Azure
```bash
az login
```

### 2. Run Setup Script
```bash
setup.bat
```

### 3. Generate SSH Keys (if needed)
```bash
ssh-keygen -t rsa -b 4096 -f ~/.ssh/id_rsa
```

### 4. Customize Variables
Edit `terraform.tfvars`:
```hcl
azure_region = "East US"
project_name = "my-terraform-project"
vm_size = "Standard_B1s"
admin_username = "azureuser"
# Add your IP for SSH access
ssh_cidr = "YOUR.IP.ADDRESS/32"
```

### 5. Deploy Infrastructure
```bash
terraform init
terraform plan
terraform apply
```

## Key Azure Resources

### Resource Management
- **Resource Group**: Logical container for resources
- **Tags**: Metadata for resource organization

### Networking
- **Virtual Network**: Isolated network environment
- **Subnet**: Network segment within VNet
- **Network Security Group**: Layer 4 firewall
- **Public IP**: Static external IP address
- **Network Interface**: VM network connection

### Compute
- **Linux Virtual Machine**: Ubuntu 22.04 LTS
- **Managed Disk**: OS disk with local redundancy
- **SSH Key Authentication**: Secure access method

### Storage
- **Storage Account**: Blob storage service
- **Storage Container**: Blob container

## Free Tier Considerations

Azure offers free credits for new accounts:
- **Standard_B1s** VM size (low cost)
- **Standard_LRS** storage (locally redundant)
- **5GB** of blob storage included

## Azure-Specific Features

### Data Sources
- **azurerm_locations**: Get available Azure regions
- **azurerm_platform_image**: Ubuntu image information

### Custom Data
The VM runs a startup script that:
- Updates package manager
- Installs Nginx web server
- Creates a welcome page with VM metadata

### Security Best Practices
- SSH key authentication (no passwords)
- Network Security Group with minimal ports
- Private container access
- Blob versioning enabled

### Unique Azure Concepts
- **Resource Groups**: All resources must belong to a group
- **Managed Identities**: Azure-native service authentication
- **ARM Templates**: Azure's native IaC format (Terraform alternative)

## Outputs

After deployment, you'll see:
- **Resource Group** name and location
- **VM public IP** and SSH connection command
- **Web server URL** to test the deployment
- **Storage Account** name and endpoint

## SSH Connection

```bash
ssh azureuser@<public-ip>
```

Or use the output command:
```bash
# Check terraform outputs for the exact command
terraform output ssh_connection_command
```

## Clean Up

```bash
terraform destroy
```

## Learning Resources

- [Azure Documentation](https://docs.microsoft.com/en-us/azure/)
- [Azure Free Account](https://azure.microsoft.com/en-us/free/)
- [Azure Terraform Provider](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs)
- [Azure Architecture Center](https://docs.microsoft.com/en-us/azure/architecture/)

## Next Steps

1. Add Azure Load Balancer
2. Create VM Scale Set
3. Add Azure Database for MySQL/PostgreSQL
4. Implement Azure Monitor
5. Add Azure Functions
