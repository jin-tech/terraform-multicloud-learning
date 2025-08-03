# AWS Terraform Learning Project

This project demonstrates Terraform Infrastructure as Code using Amazon Web Services (AWS).

## What This Creates

- **VPC**: Virtual Private Cloud with DNS support
- **Internet Gateway**: Provides internet access
- **Public Subnet**: Network segment with internet connectivity
- **Route Table**: Directs network traffic
- **Security Group**: Firewall rules for web server
- **EC2 Instance**: Amazon Linux 2 virtual machine with Apache web server
- **S3 Bucket**: Object storage with versioning and encryption

## Prerequisites

1. **AWS Account**: Active AWS account
2. **AWS CLI**: Installed and configured
3. **Terraform**: Version 1.0 or later
4. **SSH Keys**: For secure instance access (optional)

## Setup

### 1. Configure AWS CLI
```bash
aws configure
```

### 2. Run Setup Script
```bash
setup.bat
```

### 3. Customize Variables
Edit `terraform.tfvars`:
```hcl
aws_region = "us-west-2"
project_name = "my-terraform-project"
instance_type = "t2.micro"
# Add your IP for SSH access
ssh_cidr = "YOUR.IP.ADDRESS/32"
```

### 4. Deploy Infrastructure
```bash
terraform init
terraform plan
terraform apply
```

## Key AWS Resources

### Networking
- **VPC**: Isolated virtual network
- **Internet Gateway**: Route to internet
- **Route Table**: Network routing rules
- **Security Group**: Instance-level firewall

### Compute
- **EC2 Instance**: Virtual machine
- **AMI**: Amazon Machine Image (Amazon Linux 2)
- **Key Pair**: SSH access (optional)

### Storage
- **S3 Bucket**: Object storage
- **EBS Volume**: Instance root volume

## Free Tier Considerations

This project uses AWS Free Tier eligible resources:
- **t2.micro** EC2 instance (750 hours/month)
- **S3** storage (5GB)
- **Data transfer** (15GB/month)

## AWS-Specific Features

### Data Sources
- **aws_availability_zones**: Get available AZs
- **aws_ami**: Find latest Amazon Linux 2 AMI

### User Data
The EC2 instance runs a startup script that:
- Updates system packages
- Installs Apache web server
- Creates a welcome page with instance metadata

### Security Best Practices
- Security group with minimal required ports
- Option to restrict SSH to specific IP
- S3 bucket with public access blocked
- Server-side encryption enabled

## Outputs

After deployment, you'll see:
- **VPC ID** and CIDR block
- **Instance public IP** and DNS name
- **Web server URL** to test the deployment
- **S3 bucket name** and ARN

## Clean Up

```bash
terraform destroy
```

## Learning Resources

- [AWS Documentation](https://docs.aws.amazon.com/)
- [AWS Free Tier](https://aws.amazon.com/free/)
- [AWS Terraform Provider](https://registry.terraform.io/providers/hashicorp/aws/latest/docs)
- [AWS Well-Architected Framework](https://aws.amazon.com/architecture/well-architected/)

## Next Steps

1. Add a load balancer
2. Create an Auto Scaling Group
3. Add RDS database
4. Implement CloudWatch monitoring
5. Add Lambda functions
