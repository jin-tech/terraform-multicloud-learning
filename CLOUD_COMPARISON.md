# Multi-Cloud Terraform Resource Comparison

This document provides a side-by-side comparison of equivalent resources across AWS, Azure, and Google Cloud Platform.

## Quick Reference Table

| Concept | AWS | Azure | GCP |
|---------|-----|-------|-----|
| **Provider** | `hashicorp/aws` | `hashicorp/azurerm` | `hashicorp/google` |
| **Authentication** | AWS CLI | Azure CLI | Google Cloud CLI |
| **Resource Container** | Region/AZ | Resource Group | Project |
| **Virtual Network** | VPC | Virtual Network | VPC Network |
| **Network Segment** | Subnet | Subnet | Subnetwork |
| **Internet Gateway** | Internet Gateway | Auto-created | Auto-created |
| **Firewall** | Security Group | Network Security Group | Firewall Rules |
| **Virtual Machine** | EC2 Instance | Virtual Machine | Compute Instance |
| **VM Image** | AMI | Platform Image | Machine Image |
| **Object Storage** | S3 Bucket | Storage Account | Cloud Storage Bucket |
| **Public IP** | Elastic IP | Public IP | External IP Address |

## Detailed Resource Comparison

### 1. Provider Configuration

#### AWS
```hcl
terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = var.aws_region
}
```

#### Azure
```hcl
terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 3.0"
    }
  }
}

provider "azurerm" {
  features {}
}
```

#### GCP
```hcl
terraform {
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "~> 4.0"
    }
  }
}

provider "google" {
  project = var.project_id
  region  = var.gcp_region
  zone    = var.gcp_zone
}
```

### 2. Virtual Networking

#### AWS - VPC with Internet Gateway
```hcl
resource "aws_vpc" "main" {
  cidr_block = "10.0.0.0/16"
}

resource "aws_internet_gateway" "main" {
  vpc_id = aws_vpc.main.id
}

resource "aws_subnet" "public" {
  vpc_id     = aws_vpc.main.id
  cidr_block = "10.0.1.0/24"
}
```

#### Azure - Virtual Network (No IGW needed)
```hcl
resource "azurerm_virtual_network" "main" {
  name          = "main-vnet"
  address_space = ["10.0.0.0/16"]
  location      = azurerm_resource_group.main.location
  resource_group_name = azurerm_resource_group.main.name
}

resource "azurerm_subnet" "public" {
  name                 = "public-subnet"
  resource_group_name  = azurerm_resource_group.main.name
  virtual_network_name = azurerm_virtual_network.main.name
  address_prefixes     = ["10.0.1.0/24"]
}
```

#### GCP - VPC Network (Global, no IGW needed)
```hcl
resource "google_compute_network" "main" {
  name                    = "main-vpc"
  auto_create_subnetworks = false
}

resource "google_compute_subnetwork" "public" {
  name          = "public-subnet"
  ip_cidr_range = "10.0.1.0/24"
  region        = var.gcp_region
  network       = google_compute_network.main.id
}
```

### 3. Security Groups/Firewalls

#### AWS - Security Group (Instance-level)
```hcl
resource "aws_security_group" "web_server" {
  name   = "web-server-sg"
  vpc_id = aws_vpc.main.id

  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
}
```

#### Azure - Network Security Group (Subnet or NIC level)
```hcl
resource "azurerm_network_security_group" "web_server" {
  name                = "web-server-nsg"
  location            = azurerm_resource_group.main.location
  resource_group_name = azurerm_resource_group.main.name

  security_rule {
    name                       = "HTTP"
    priority                   = 1001
    direction                  = "Inbound"
    access                     = "Allow"
    protocol                   = "Tcp"
    source_port_range          = "*"
    destination_port_range     = "80"
    source_address_prefix      = "*"
    destination_address_prefix = "*"
  }
}
```

#### GCP - Firewall Rules (Network-level, tag-based)
```hcl
resource "google_compute_firewall" "allow_http" {
  name    = "allow-http"
  network = google_compute_network.main.name

  allow {
    protocol = "tcp"
    ports    = ["80"]
  }

  source_ranges = ["0.0.0.0/0"]
  target_tags   = ["web-server"]
}
```

### 4. Virtual Machines

#### AWS - EC2 Instance
```hcl
resource "aws_instance" "web_server" {
  ami                    = data.aws_ami.amazon_linux.id
  instance_type          = "t2.micro"
  subnet_id              = aws_subnet.public.id
  vpc_security_group_ids = [aws_security_group.web_server.id]
  
  user_data = "#!/bin/bash\nyum install -y httpd"
}
```

#### Azure - Linux Virtual Machine
```hcl
resource "azurerm_linux_virtual_machine" "web_server" {
  name                = "web-server-vm"
  location            = azurerm_resource_group.main.location
  resource_group_name = azurerm_resource_group.main.name
  size                = "Standard_B1s"
  admin_username      = "azureuser"

  network_interface_ids = [azurerm_network_interface.main.id]

  admin_ssh_key {
    username   = "azureuser"
    public_key = file("~/.ssh/id_rsa.pub")
  }

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }

  source_image_reference {
    publisher = "Canonical"
    offer     = "0001-com-ubuntu-server-jammy"
    sku       = "22_04-lts-gen2"
    version   = "latest"
  }

  custom_data = base64encode("#!/bin/bash\napt-get install -y nginx")
}
```

#### GCP - Compute Instance
```hcl
resource "google_compute_instance" "web_server" {
  name         = "web-server"
  machine_type = "e2-micro"
  zone         = var.gcp_zone

  tags = ["web-server"]

  boot_disk {
    initialize_params {
      image = "ubuntu-os-cloud/ubuntu-2204-lts"
    }
  }

  network_interface {
    network    = google_compute_network.main.id
    subnetwork = google_compute_subnetwork.public.id
    
    access_config {
      nat_ip = google_compute_address.static_ip.address
    }
  }

  metadata_startup_script = "#!/bin/bash\napt-get install -y nginx"
}
```

### 5. Object Storage

#### AWS - S3 Bucket
```hcl
resource "aws_s3_bucket" "static_files" {
  bucket = "my-bucket-${random_id.suffix.hex}"
}

resource "aws_s3_bucket_versioning" "static_files_versioning" {
  bucket = aws_s3_bucket.static_files.id
  versioning_configuration {
    status = "Enabled"
  }
}
```

#### Azure - Storage Account + Container
```hcl
resource "azurerm_storage_account" "static_files" {
  name                     = "mystorageaccount"
  resource_group_name      = azurerm_resource_group.main.name
  location                 = azurerm_resource_group.main.location
  account_tier             = "Standard"
  account_replication_type = "LRS"

  blob_properties {
    versioning_enabled = true
  }
}

resource "azurerm_storage_container" "static_files" {
  name                  = "static-files"
  storage_account_name  = azurerm_storage_account.static_files.name
  container_access_type = "private"
}
```

#### GCP - Cloud Storage Bucket
```hcl
resource "google_storage_bucket" "static_files" {
  name     = "my-bucket-${random_id.suffix.hex}"
  location = var.gcp_region

  versioning {
    enabled = true
  }

  uniform_bucket_level_access = true
}
```

## Key Differences Summary

### Authentication
- **AWS**: Uses access keys or IAM roles
- **Azure**: Uses service principals or managed identities  
- **GCP**: Uses service accounts or ADC

### Networking Philosophy
- **AWS**: Explicit internet gateway required
- **Azure**: Internet access automatic for public subnets
- **GCP**: Global VPC, internet access automatic

### Security Model
- **AWS**: Security groups (instance-level, stateful)
- **Azure**: Network security groups (subnet/NIC-level)
- **GCP**: Firewall rules (network-level, tag-based)

### VM Configuration
- **AWS**: User data script, key pairs optional
- **Azure**: Custom data script, SSH keys required for Linux
- **GCP**: Startup script, SSH keys via metadata

### Resource Organization
- **AWS**: Regions and Availability Zones
- **Azure**: Resource Groups and Regions
- **GCP**: Projects, Regions, and Zones

### Free Tier Highlights
- **AWS**: t2.micro (1 vCPU, 1GB RAM)
- **Azure**: B1s (1 vCPU, 1GB RAM)
- **GCP**: e2-micro (2 vCPU, 1GB RAM, shared-core)
