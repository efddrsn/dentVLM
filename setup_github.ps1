# Setup script for DentVLM GitHub repository (PowerShell version)
# This script helps prepare the repository for GitHub upload

Write-Host "Setting up DentVLM repository for GitHub..." -ForegroundColor Green

# Initialize git repository if not already done
if (-not (Test-Path ".git")) {
    Write-Host "Initializing git repository..." -ForegroundColor Yellow
    git init
}

# Check if Git LFS is installed
try {
    git lfs version | Out-Null
    Write-Host "Git LFS is installed." -ForegroundColor Green
} catch {
    Write-Host "Git LFS not found. Please install Git LFS first:" -ForegroundColor Red
    Write-Host "  Download from: https://git-lfs.github.io/" -ForegroundColor Yellow
    Write-Host "  Or use: winget install Git.Git-LFS" -ForegroundColor Yellow
    exit 1
}

# Set up Git LFS
Write-Host "Setting up Git LFS..." -ForegroundColor Yellow
git lfs install

# Add LFS tracking for large files
Write-Host "Configuring LFS tracking for large files..." -ForegroundColor Yellow
git lfs track "*.jpg"
git lfs track "*.jpeg"
git lfs track "*.png"
git lfs track "*.bin"
git lfs track "*.safetensors"
git lfs track "*.ckpt"
git lfs track "*.pth"

# Add remote repository
Write-Host "Adding GitHub remote..." -ForegroundColor Yellow
git remote add origin https://github.com/efddrsn/dentVLM.git

# Add all files
Write-Host "Adding files to git..." -ForegroundColor Yellow
git add .

# Commit initial files
Write-Host "Creating initial commit..." -ForegroundColor Yellow
git commit -m "Initial commit: DentVLM multimodal vision-language model for dental diagnosis

- Added core inference and evaluation scripts
- Added training configurations for 2-stage fine-tuning
- Added sample dental images and datasets
- Added LLaMA-Factory integration for training
- Added comprehensive documentation and setup instructions"

Write-Host "Setup complete! Next steps:" -ForegroundColor Green
Write-Host "1. Push to GitHub: git push -u origin main" -ForegroundColor Cyan
Write-Host "2. Note: Large files will be uploaded via Git LFS" -ForegroundColor Cyan
Write-Host "3. Model checkpoints should be uploaded separately or made available via download links" -ForegroundColor Cyan
