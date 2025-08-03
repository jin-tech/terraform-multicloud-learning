# Multi-Cloud Terraform Learning Project

This is a comprehensive Terraform learning project that demonstrates Infrastructure as Code (IaC) across three major cloud providers: **AWS**, **Azure**, and **Google Cloud Platform (GCP)**. Each cloud provider has its own dedicated folder with equivalent infrastructure configurations.

## Project Structure

This project is organized into separate folders for each cloud provider:

```
terraform/
├── aws/                        # Amazon Web Services
│   ├── main.tf                 # AWS Terraform configuration
│   ├── variables.tf            # AWS variables
│   ├── outputs.tf              # AWS outputs
│   ├── terraform.tfvars.example
│   └── setup.bat
├── azure/                      # Microsoft Azure
│   ├── main.tf                 # Azure Terraform configuration
│   ├── variables.tf            # Azure variables
│   ├── outputs.tf              # Azure outputs
│   ├── terraform.tfvars.example
│   └── setup.bat
├── gcp/                        # Google Cloud Platform
│   ├── main.tf                 # GCP Terraform configuration
│   ├── variables.tf            # GCP variables
│   ├── outputs.tf              # GCP outputs
│   ├── terraform.tfvars.example
│   └── setup.bat
├── .gitignore                  # Git ignore patterns
└── README.md                   # This file
```

## What Each Project Creates

Each cloud provider project creates equivalent infrastructure:

### Common Infrastructure Components
- **Virtual Network**: Isolated network environment
- **Public Subnet**: Network segment with internet access
- **Virtual Machine**: Linux server with web server
- **Storage**: Object storage solution
- **Security Groups/Firewalls**: Network access controls
- **Public IP**: Static external IP address

### Cloud-Specific Mappings

| Component | AWS | Azure | GCP |
|-----------|-----|-------|-----|
| **Network** | VPC | Virtual Network | VPC Network |
| **Compute** | EC2 Instance | Virtual Machine | Compute Instance |
| **Storage** | S3 Bucket | Storage Account | Cloud Storage |
| **Security** | Security Group | Network Security Group | Firewall Rules |
| **Image** | Amazon Linux 2 | Ubuntu 22.04 LTS | Ubuntu 22.04 LTS |

## Prerequisites

### Common Requirements
1. **Terraform**: Install Terraform (version 1.0 or later)
2. **Git**: For cloning and version control
3. **SSH Keys**: For secure VM access

### Cloud-Specific Requirements

#### For AWS (aws/ folder)
- **AWS Account**: Active AWS account
- **AWS CLI**: Install and configure with credentials
- Setup: `aws configure`

#### For Azure (azure/ folder)  
- **Azure Account**: Active Azure subscription
- **Azure CLI**: Install and authenticate
- Setup: `az login`

#### For Google Cloud (gcp/ folder)
- **Google Cloud Account**: Active GCP project
- **Google Cloud CLI**: Install and authenticate
- Setup: `gcloud auth login` and `gcloud auth application-default login`

### Installing Terraform on Windows

1. Download Terraform from https://www.terraform.io/downloads.html
2. Extract the ZIP file
3. Add terraform.exe to your PATH
4. Verify: `terraform --version`

## Getting Started

Choose your preferred cloud provider and follow the instructions:

### Option 1: AWS
```cmd
cd aws
setup.bat
```

### Option 2: Azure
```cmd
cd azure
setup.bat
```

### Option 3: Google Cloud
```cmd
cd gcp
setup.bat
```

### Universal Steps (for any cloud)
1. **Run the setup script** to verify prerequisites
2. **Edit terraform.tfvars** with your specific values
3. **Initialize**: `terraform init`
4. **Plan**: `terraform plan`
5. **Deploy**: `terraform apply`
6. **Access** your web server using the provided URL
7. **Clean up**: `terraform destroy`

## Learning Path Recommendations

### Beginner Path
1. **Start with one cloud** (AWS recommended for beginners)
2. **Deploy and explore** the infrastructure
3. **Modify variables** and redeploy
4. **Try the learning exercises**

### Intermediate Path
1. **Deploy to all three clouds**
2. **Compare the configurations** side by side
3. **Understand the differences** in resource types and concepts
4. **Experiment with multi-cloud strategies**

### Advanced Path
1. **Create modules** for reusable components
2. **Implement remote state management**
3. **Add CI/CD pipelines**
4. **Design multi-cloud architectures**

## Key Terraform Concepts Demonstrated

All three projects demonstrate the same core Terraform concepts:

### 1. **Providers**
- **AWS**: `hashicorp/aws` provider
- **Azure**: `hashicorp/azurerm` provider  
- **GCP**: `hashicorp/google` provider

### 2. **Resources**
- Each cloud has different resource types but similar functionality
- Learn how the same infrastructure concept is implemented differently

### 3. **Data Sources**
- Query existing cloud resources and information
- Examples: availability zones, VM images, regions

### 4. **Variables**
- Input validation and default values
- Cloud-specific parameter differences

### 5. **Outputs**
- Display important deployment information
- Access URLs, IP addresses, resource names

### 6. **Local Values**
- Computed values and common configurations
- Consistent tagging and labeling strategies

### 7. **Dependencies**
- Automatic resource dependency resolution
- Cross-resource references and relationships

## Multi-Cloud Learning Benefits

### Understanding Differences
- **Resource Naming**: AWS uses `aws_instance`, Azure uses `azurerm_linux_virtual_machine`
- **Concepts**: AWS VPC vs Azure VNet vs GCP VPC Network
- **Configuration**: Different parameter names and formats
- **Authentication**: Each cloud has different credential systems

### Recognizing Patterns
- **Similar Architecture**: All clouds support similar infrastructure patterns
- **Common Concepts**: Networks, compute, storage, security
- **Terraform Consistency**: Same workflow across all providers

### Professional Skills
- **Multi-cloud expertise** is highly valued
- **Cloud-agnostic thinking** improves architecture decisions
- **Vendor flexibility** reduces lock-in risks

## Learning Exercises

### Beginner Exercises
1. **Compare Outputs**: Deploy to two clouds and compare the output differences
2. **Modify Variables**: Change instance sizes, regions, and network CIDRs
3. **Add Tags/Labels**: Enhance resource tagging across all clouds

### Intermediate Exercises
1. **Add Load Balancers**:
   - AWS: Application Load Balancer
   - Azure: Load Balancer or Application Gateway
   - GCP: Load Balancer

2. **Implement Auto Scaling**:
   - AWS: Auto Scaling Groups
   - Azure: Virtual Machine Scale Sets
   - GCP: Managed Instance Groups

3. **Add Databases**:
   - AWS: RDS
   - Azure: Azure Database
   - GCP: Cloud SQL

### Advanced Exercises
1. **Create Terraform Modules**:
   - Abstract common patterns
   - Make reusable components
   - Support multiple clouds

2. **Multi-Cloud Deployment**:
   - Deploy the same application across all three clouds
   - Implement cross-cloud networking
   - Compare costs and performance

3. **CI/CD Integration**:
   - Automate deployments with GitHub Actions
   - Implement infrastructure testing
   - Add security scanning

### Comparison Exercises
1. **Cost Analysis**: Compare pricing across clouds for identical workloads
2. **Feature Comparison**: Document differences in networking, storage, compute
3. **Performance Testing**: Benchmark similar configurations across providers

## Important Security Notes

⚠️ **Universal Security Warnings**:
- Default SSH access allows connections from anywhere (`0.0.0.0/0`)
- **Always restrict SSH access** to your specific IP address in production
- **Never commit `terraform.tfvars`** to version control (contains sensitive data)
- **Use cloud-native IAM** instead of hardcoded credentials when possible

### Cloud-Specific Security Best Practices

#### AWS Security
- Use IAM roles for EC2 instances
- Enable CloudTrail for audit logging
- Use AWS Secrets Manager for sensitive data

#### Azure Security  
- Use Azure Key Vault for secrets
- Enable Azure Security Center
- Use Managed Identities for VMs

#### GCP Security
- Use Cloud IAM with service accounts
- Enable Cloud Audit Logs
- Use Secret Manager for sensitive data

## Cost Considerations

### Free Tier Eligible Resources
- **AWS**: t2.micro EC2 instances, limited S3 storage
- **Azure**: B1s VM size, limited storage
- **GCP**: e2-micro instances, limited storage

### Cost Management Tips
1. **Always run `terraform destroy`** after learning sessions
2. **Monitor usage** through cloud provider dashboards
3. **Set up billing alerts** to avoid unexpected charges
4. **Use smallest instance sizes** for learning purposes

## Terraform Commands Reference

| Command | Description | Works in |
|---------|-------------|----------|
| `terraform init` | Initialize working directory | All clouds |
| `terraform plan` | Show planned changes | All clouds |
| `terraform apply` | Create/update infrastructure | All clouds |
| `terraform destroy` | Delete all managed infrastructure | All clouds |
| `terraform show` | Show current state | All clouds |
| `terraform output` | Display output values | All clouds |
| `terraform fmt` | Format configuration files | All clouds |
| `terraform validate` | Validate configuration syntax | All clouds |
| `terraform workspace` | Manage multiple environments | All clouds |

## Troubleshooting

### Common Issues Across All Clouds

1. **Terraform Not Found**
   - Install Terraform and add to PATH
   - Verify with `terraform --version`

2. **Provider Authentication Failed**
   - **AWS**: Run `aws configure` or check credentials
   - **Azure**: Run `az login` to authenticate
   - **GCP**: Run `gcloud auth login` and set project

3. **Resource Quotas Exceeded**
   - Check cloud provider quotas and limits
   - Request quota increases if needed
   - Use smaller resource sizes

4. **SSH Key Issues**
   - Generate SSH keys: `ssh-keygen -t rsa`
   - Verify public key path in terraform.tfvars
   - Check file permissions on SSH keys

### Cloud-Specific Issues

#### AWS Troubleshooting
- **Region not available**: Change aws_region variable
- **Key pair not found**: Create in EC2 console or set to null
- **Permission denied**: Check IAM permissions

#### Azure Troubleshooting
- **Subscription not found**: Verify with `az account show`
- **Resource group conflicts**: Use unique project names
- **VM size unavailable**: Check region availability

#### GCP Troubleshooting
- **Project ID required**: Set project_id in terraform.tfvars
- **APIs not enabled**: Enable required APIs with gcloud
- **Service account issues**: Check IAM permissions

## Next Steps

### Immediate Next Steps
1. **Choose a cloud provider** and deploy your first infrastructure
2. **Explore the web server** that gets created
3. **Modify configurations** and redeploy
4. **Compare different clouds** by deploying to multiple providers

### Intermediate Learning
- **Terraform Modules**: Create reusable infrastructure components
- **Remote State Management**: Use cloud storage for Terraform state
- **Multi-Environment Setup**: Separate dev, staging, and prod configurations
- **Infrastructure Testing**: Validate your Terraform code

### Advanced Topics
- **Multi-Cloud Architecture**: Design applications that span multiple clouds
- **Terraform Cloud/Enterprise**: Team collaboration and governance
- **Policy as Code**: Implement security and compliance policies
- **GitOps with Terraform**: Automate infrastructure through Git workflows

### Career Development
- **Cloud Certifications**: AWS Solutions Architect, Azure Administrator, GCP Associate
- **DevOps Practices**: CI/CD, Infrastructure as Code, Monitoring
- **Site Reliability Engineering**: Building reliable, scalable systems

## Additional Resources

### Documentation
- [Terraform Documentation](https://www.terraform.io/docs)
- [AWS Provider Documentation](https://registry.terraform.io/providers/hashicorp/aws/latest/docs)
- [Azure Provider Documentation](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs)
- [Google Provider Documentation](https://registry.terraform.io/providers/hashicorp/google/latest/docs)

### Learning Resources
- [HashiCorp Learn](https://learn.hashicorp.com/terraform)
- [AWS Training](https://aws.amazon.com/training/)
- [Azure Learning](https://docs.microsoft.com/en-us/learn/azure/)
- [Google Cloud Skills](https://cloud.google.com/training)

### Community
- [Terraform Community Forum](https://discuss.hashicorp.com/c/terraform-core)
- [r/Terraform on Reddit](https://www.reddit.com/r/Terraform/)
- [Terraform GitHub](https://github.com/hashicorp/terraform)

Happy multi-cloud learning! 🚀☁️
