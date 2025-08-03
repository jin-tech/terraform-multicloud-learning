@echo off
REM Terraform Learning Project Setup Script for Windows
REM This script helps you get started with the Terraform learning project

echo 🚀 Terraform Learning Project Setup
echo ==================================

REM Check if Terraform is installed
terraform --version >nul 2>&1
if %errorlevel% neq 0 (
    echo ❌ Terraform is not installed.
    echo Please install Terraform from: https://www.terraform.io/downloads.html
    pause
    exit /b 1
)

echo ✅ Terraform is installed:
terraform --version | findstr /r "^Terraform"

REM Check if AWS CLI is installed
aws --version >nul 2>&1
if %errorlevel% neq 0 (
    echo ❌ AWS CLI is not installed.
    echo Please install AWS CLI from: https://aws.amazon.com/cli/
    pause
    exit /b 1
)

echo ✅ AWS CLI is installed:
aws --version 2>&1 | findstr /r "aws-cli"

REM Check AWS credentials
aws sts get-caller-identity >nul 2>&1
if %errorlevel% neq 0 (
    echo ❌ AWS credentials are not configured.
    echo Please run: aws configure
    pause
    exit /b 1
)

echo ✅ AWS credentials are configured
for /f "tokens=*" %%i in ('aws sts get-caller-identity --query "Account" --output text') do echo    Account: %%i

REM Create terraform.tfvars if it doesn't exist
if not exist "terraform.tfvars" (
    echo 📝 Creating terraform.tfvars from example...
    copy terraform.tfvars.example terraform.tfvars >nul
    echo ✅ Created terraform.tfvars
    echo 💡 Please edit terraform.tfvars to customize your deployment
) else (
    echo ✅ terraform.tfvars already exists
)

echo.
echo 🎯 Next Steps:
echo 1. Edit terraform.tfvars to customize your deployment
echo 2. Run: terraform init
echo 3. Run: terraform plan
echo 4. Run: terraform apply
echo.
echo 📚 Read the README.md for detailed instructions
echo 🔒 Remember to run 'terraform destroy' when finished to avoid charges
echo.
pause
