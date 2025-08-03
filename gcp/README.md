# Google Cloud Platform Terraform Learning Project

This project demonstrates Terraform Infrastructure as Code using Google Cloud Platform (GCP).

## What This Creates

- **VPC Network**: Global virtual network
- **Subnet**: Regional network segment
- **Firewall Rules**: Network security rules for HTTP, HTTPS, and SSH
- **Static External IP**: Reserved public IP address
- **Compute Instance**: Ubuntu 22.04 LTS with Nginx web server
- **Cloud Storage Bucket**: Object storage with versioning
- **Service Account**: IAM identity for the VM

## Prerequisites

1. **Google Cloud Account**: Active GCP project
2. **Google Cloud CLI**: Installed and authenticated
3. **Terraform**: Version 1.0 or later
4. **SSH Keys**: For secure VM access (optional)
5. **Project ID**: Your GCP project identifier

## Setup

### 1. Authenticate with Google Cloud
```bash
gcloud auth login
gcloud auth application-default login
```

### 2. Set Default Project (Optional)
```bash
gcloud config set project YOUR-PROJECT-ID
```

### 3. Enable Required APIs
```bash
gcloud services enable compute.googleapis.com
gcloud services enable storage.googleapis.com
```

### 4. Run Setup Script
```bash
setup.bat
```

### 5. Generate SSH Keys (if needed)
```bash
ssh-keygen -t rsa -b 4096 -f ~/.ssh/id_rsa
```

### 6. Customize Variables
Edit `terraform.tfvars`:
```hcl
project_id = "your-project-id"  # REQUIRED
gcp_region = "us-central1"
gcp_zone = "us-central1-a"
project_name = "my-terraform-project"
machine_type = "e2-micro"
ssh_username = "gceuser"
# Add your IP for SSH access
ssh_cidr = "YOUR.IP.ADDRESS/32"
```

### 7. Deploy Infrastructure
```bash
terraform init
terraform plan
terraform apply
```

## Key GCP Resources

### Networking
- **VPC Network**: Global virtual network (no subnets by default)
- **Subnet**: Regional network segment
- **Firewall Rules**: Tag-based network security
- **External IP**: Static public IP reservation

### Compute
- **Compute Instance**: Virtual machine
- **Persistent Disk**: VM boot disk
- **Machine Type**: Hardware configuration
- **Instance Template**: VM configuration template

### Storage
- **Cloud Storage Bucket**: Object storage
- **Bucket Lifecycle**: Automatic object management

### IAM
- **Service Account**: VM identity for API access
- **IAM Roles**: Permissions for logging and monitoring

## Free Tier Considerations

GCP offers generous free tier:
- **e2-micro** instances (1 per month in specific regions)
- **30GB** persistent disk
- **5GB** Cloud Storage
- **1GB** network egress per month

## GCP-Specific Features

### Data Sources
- **google_compute_zones**: Get available zones
- **google_compute_image**: Ubuntu image information

### Startup Script
The VM runs a startup script that:
- Updates package manager
- Installs Nginx web server
- Creates a welcome page with instance metadata
- Uses GCP metadata service for instance info

### Security Best Practices
- Service account with minimal permissions
- Tag-based firewall rules
- SSH key metadata authentication
- Uniform bucket-level access

### Unique GCP Concepts
- **Global Resources**: Networks span regions automatically
- **Zones**: Specific data center locations
- **Labels**: Key-value metadata for organization
- **Metadata Service**: Instance information API

## Outputs

After deployment, you'll see:
- **Project ID** and zone information
- **VM external IP** and SSH connection commands
- **Web server URL** to test the deployment
- **Storage bucket** name and URL

## SSH Connection

### Using gcloud (Recommended)
```bash
gcloud compute ssh gceuser@terraform-learning-web-server --zone=us-central1-a
```

### Using standard SSH
```bash
ssh gceuser@<external-ip>
```

## Clean Up

```bash
terraform destroy
```

## Learning Resources

- [Google Cloud Documentation](https://cloud.google.com/docs)
- [Google Cloud Free Tier](https://cloud.google.com/free)
- [Google Terraform Provider](https://registry.terraform.io/providers/hashicorp/google/latest/docs)
- [Google Cloud Architecture Center](https://cloud.google.com/architecture)

## GCP CLI Useful Commands

```bash
# List projects
gcloud projects list

# Set active project
gcloud config set project PROJECT-ID

# List compute instances
gcloud compute instances list

# List storage buckets
gcloud storage buckets list

# Check current configuration
gcloud config list
```

## Next Steps

1. Add Cloud Load Balancer
2. Create Managed Instance Group
3. Add Cloud SQL database
4. Implement Cloud Monitoring
5. Add Cloud Functions
6. Set up Cloud Build for CI/CD
