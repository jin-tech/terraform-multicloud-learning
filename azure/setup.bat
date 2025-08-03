@echo off
REM Azure Terraform Learning Project Setup Script for Windows

echo 🚀 Azure Terraform Learning Project Setup
echo =========================================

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

REM Check if Azure CLI is installed
az --version >nul 2>&1
if %errorlevel% neq 0 (
    echo ❌ Azure CLI is not installed.
    echo Please install Azure CLI from: https://docs.microsoft.com/en-us/cli/azure/install-azure-cli
    pause
    exit /b 1
)

echo ✅ Azure CLI is installed:
az --version | findstr /r "azure-cli"

REM Check Azure login status
az account show >nul 2>&1
if %errorlevel% neq 0 (
    echo ❌ Not logged in to Azure.
    echo Please run: az login
    pause
    exit /b 1
)

echo ✅ Azure credentials are configured
for /f "tokens=*" %%i in ('az account show --query "name" --output tsv') do echo    Subscription: %%i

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
echo 2. Generate SSH keys if you don't have them: ssh-keygen -t rsa
echo 3. Run: terraform init
echo 4. Run: terraform plan
echo 5. Run: terraform apply
echo.
echo 📚 Read the README.md for detailed instructions
echo 🔒 Remember to run 'terraform destroy' when finished to avoid charges
echo.
pause
