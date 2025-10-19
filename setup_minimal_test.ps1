# Setup script for DentVLM minimal testing version (PowerShell)
# This script prepares a lightweight version for testing without large files

Write-Host "Setting up DentVLM minimal testing repository..." -ForegroundColor Green

# Initialize git repository if not already done
if (-not (Test-Path ".git")) {
    Write-Host "Initializing git repository..." -ForegroundColor Yellow
    git init
}

# Add remote repository
Write-Host "Adding GitHub remote..." -ForegroundColor Yellow
git remote add origin https://github.com/efddrsn/dentVLM.git

# Add only essential files (large files are excluded by .gitignore)
Write-Host "Adding essential files to git..." -ForegroundColor Yellow
git add .

# Commit minimal version
Write-Host "Creating minimal testing commit..." -ForegroundColor Yellow
git commit -m "Minimal testing version: DentVLM without large files

- Added core inference and evaluation scripts
- Added training configurations
- Added sample dataset structure (without images)
- Excluded large files for easy testing
- Repository size: ~5MB (vs ~3-5GB full version)

For full dataset with images, see TESTING_SETUP.md"

Write-Host "Minimal setup complete!" -ForegroundColor Green
Write-Host "Repository size: ~5MB (vs ~3-5GB full version)" -ForegroundColor Cyan
Write-Host "Next steps:" -ForegroundColor Green
Write-Host "1. Push to GitHub: git push -u origin main" -ForegroundColor Cyan
Write-Host "2. Test with your own images or request full dataset" -ForegroundColor Cyan
Write-Host "3. See TESTING_SETUP.md for detailed instructions" -ForegroundColor Cyan
