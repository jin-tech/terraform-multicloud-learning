#!/bin/bash

# Terraform Learning Project Setup Script
# This script helps you get started with the Terraform learning project

echo "🚀 Terraform Learning Project Setup"
echo "=================================="

# Check if Terraform is installed
if ! command -v terraform &> /dev/null; then
    echo "❌ Terraform is not installed."
    echo "Please install Terraform from: https://www.terraform.io/downloads.html"
    exit 1
fi

echo "✅ Terraform is installed: $(terraform --version | head -n1)"

# Check if AWS CLI is installed
if ! command -v aws &> /dev/null; then
    echo "❌ AWS CLI is not installed."
    echo "Please install AWS CLI from: https://aws.amazon.com/cli/"
    exit 1
fi

echo "✅ AWS CLI is installed: $(aws --version 2>&1 | head -n1)"

# Check AWS credentials
if ! aws sts get-caller-identity &> /dev/null; then
    echo "❌ AWS credentials are not configured."
    echo "Please run: aws configure"
    exit 1
fi

echo "✅ AWS credentials are configured"
aws sts get-caller-identity --query 'Account' --output text | sed 's/^/   Account: /'

# Create terraform.tfvars if it doesn't exist
if [ ! -f "terraform.tfvars" ]; then
    echo "📝 Creating terraform.tfvars from example..."
    cp terraform.tfvars.example terraform.tfvars
    echo "✅ Created terraform.tfvars"
    echo "💡 Please edit terraform.tfvars to customize your deployment"
else
    echo "✅ terraform.tfvars already exists"
fi

echo ""
echo "🎯 Next Steps:"
echo "1. Edit terraform.tfvars to customize your deployment"
echo "2. Run: terraform init"
echo "3. Run: terraform plan"
echo "4. Run: terraform apply"
echo ""
echo "📚 Read the README.md for detailed instructions"
echo "🔒 Remember to run 'terraform destroy' when finished to avoid charges"
