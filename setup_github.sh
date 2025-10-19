#!/bin/bash
# Setup script for DentVLM GitHub repository
# This script helps prepare the repository for GitHub upload

echo "Setting up DentVLM repository for GitHub..."

# Initialize git repository if not already done
if [ ! -d ".git" ]; then
    echo "Initializing git repository..."
    git init
fi

# Install Git LFS if not already installed
if ! command -v git-lfs &> /dev/null; then
    echo "Git LFS not found. Please install Git LFS first:"
    echo "  Windows: Download from https://git-lfs.github.io/"
    echo "  macOS: brew install git-lfs"
    echo "  Ubuntu: sudo apt install git-lfs"
    exit 1
fi

# Set up Git LFS
echo "Setting up Git LFS..."
git lfs install

# Add LFS tracking for large files
git lfs track "*.jpg"
git lfs track "*.jpeg"
git lfs track "*.png"
git lfs track "*.bin"
git lfs track "*.safetensors"
git lfs track "*.ckpt"
git lfs track "*.pth"

# Add remote repository
echo "Adding GitHub remote..."
git remote add origin https://github.com/efddrsn/dentVLM.git

# Add all files
echo "Adding files to git..."
git add .

# Commit initial files
echo "Creating initial commit..."
git commit -m "Initial commit: DentVLM multimodal vision-language model for dental diagnosis

- Added core inference and evaluation scripts
- Added training configurations for 2-stage fine-tuning
- Added sample dental images and datasets
- Added LLaMA-Factory integration for training
- Added comprehensive documentation and setup instructions"

echo "Setup complete! Next steps:"
echo "1. Push to GitHub: git push -u origin main"
echo "2. Note: Large files will be uploaded via Git LFS"
echo "3. Model checkpoints should be uploaded separately or made available via download links"
