# DentVLM GitHub Upload Instructions

This document provides step-by-step instructions for uploading the DentVLM repository to GitHub while avoiding file size issues.

## Prerequisites

1. **Install Git LFS** (Large File Storage):
   - Windows: Download from [https://git-lfs.github.io/](https://git-lfs.github.io/)
   - macOS: `brew install git-lfs`
   - Ubuntu: `sudo apt install git-lfs`

2. **GitHub Account**: Ensure you have access to the repository at [https://github.com/efddrsn/dentVLM](https://github.com/efddrsn/dentVLM)

## Upload Process

### Step 1: Prepare the Repository

```bash
# Navigate to your project directory
cd "C:\Users\18572\Documents\Projects\DentVLM repository"

# Run the setup script
bash setup_github.sh
```

### Step 2: Handle Large Files

The following files/directories are large and will be handled by Git LFS:

- `data/imgs/` - Dental X-ray images (all .jpg files)
- `checkpoints/` - Model checkpoints (if present)
- `packages/LLaMA-Factory/` - Large package directory

### Step 3: Upload to GitHub

```bash
# Push to GitHub
git push -u origin main
```

## File Structure After Upload

```
dentVLM/
├── README.md                    # Project documentation
├── requirement.txt              # Python dependencies
├── inference.py                 # Model inference script
├── get_score.py                 # Evaluation script
├── run.sh                       # Main execution script
├── .gitignore                   # Git ignore rules
├── .gitattributes              # Git LFS configuration
├── setup_github.sh             # Setup script
├── UPLOAD_INSTRUCTIONS.md      # This file
├── train_script/               # Training configurations
│   ├── qwen2vl_full_sft_stage1.yaml
│   ├── qwen2vl_full_sft_stage2.yaml
│   ├── ds_z2_config.json
│   └── ds_z3_config.json
├── data/                       # Dataset files
│   ├── dataset_info.json
│   ├── inst_data_1st_train.json
│   ├── inst_data_2nd_train.json
│   ├── test_set.json
│   └── imgs/                   # Dental images (via LFS)
├── packages/                   # LLaMA-Factory package
│   └── LLaMA-Factory/
└── checkpoints/                # Model checkpoints (via LFS)
```

## Important Notes

1. **Large Files**: All image files and model checkpoints are tracked by Git LFS
2. **Model Checkpoints**: If you have trained models, consider uploading them separately or providing download links
3. **Repository Size**: The initial upload may take time due to large image files
4. **Bandwidth**: Ensure stable internet connection for the upload

## Troubleshooting

### If Git LFS is not working:
```bash
# Reinstall Git LFS
git lfs uninstall
git lfs install
git lfs track "*.jpg"
git add .gitattributes
git commit -m "Add LFS tracking"
```

### If upload fails due to file size:
```bash
# Check file sizes
git lfs ls-files
# Remove large files from git history if needed
git filter-branch --force --index-filter 'git rm --cached --ignore-unmatch *.jpg' --prune-empty --tag-name-filter cat -- --all
```

## Next Steps After Upload

1. Update the README.md with proper GitHub links
2. Add a LICENSE file if needed
3. Create GitHub releases for model checkpoints
4. Set up GitHub Actions for CI/CD if desired
5. Add proper documentation for contributors

## Support

For issues with the upload process, check:
- [Git LFS Documentation](https://git-lfs.github.io/)
- [GitHub Large File Storage](https://docs.github.com/en/repositories/working-with-files/managing-large-files)
