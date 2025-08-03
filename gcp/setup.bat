@echo off
REM Google Cloud Terraform Learning Project Setup Script for Windows

echo 🚀 Google Cloud Terraform Learning Project Setup
echo ================================================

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

REM Check if Google Cloud CLI is installed
gcloud --version >nul 2>&1
if %errorlevel% neq 0 (
    echo ❌ Google Cloud CLI is not installed.
    echo Please install Google Cloud CLI from: https://cloud.google.com/sdk/docs/install
    pause
    exit /b 1
)

echo ✅ Google Cloud CLI is installed:
gcloud --version | findstr /r "Google Cloud SDK"

REM Check Google Cloud authentication
gcloud auth list --filter=status:ACTIVE --format="value(account)" >nul 2>&1
if %errorlevel% neq 0 (
    echo ❌ Not authenticated with Google Cloud.
    echo Please run: gcloud auth login
    echo And then: gcloud auth application-default login
    pause
    exit /b 1
)

echo ✅ Google Cloud credentials are configured
for /f "tokens=*" %%i in ('gcloud config get-value project 2^>nul') do (
    if "%%i"=="(unset)" (
        echo ⚠️  No default project set. You'll need to specify project_id in terraform.tfvars
    ) else (
        echo    Project: %%i
    )
)

REM Create terraform.tfvars if it doesn't exist
if not exist "terraform.tfvars" (
    echo 📝 Creating terraform.tfvars from example...
    copy terraform.tfvars.example terraform.tfvars >nul
    echo ✅ Created terraform.tfvars
    echo 💡 Please edit terraform.tfvars and set your project_id
) else (
    echo ✅ terraform.tfvars already exists
)

echo.
echo 🎯 Next Steps:
echo 1. Edit terraform.tfvars and set your project_id
echo 2. Generate SSH keys if you don't have them: ssh-keygen -t rsa
echo 3. Enable required APIs: gcloud services enable compute.googleapis.com
echo 4. Run: terraform init
echo 5. Run: terraform plan
echo 6. Run: terraform apply
echo.
echo 📚 Read the README.md for detailed instructions
echo 🔒 Remember to run 'terraform destroy' when finished to avoid charges
echo.
pause
