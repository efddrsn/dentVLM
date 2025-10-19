# DentVLM Testing Setup (Minimal Version)

This is a **minimal version** of DentVLM for testing purposes. It excludes large files to make the repository lightweight and easy to clone.

## What's Included (Essential Files Only)

✅ **Core Scripts**
- `inference.py` - Model inference script
- `get_score.py` - Evaluation script
- `run.sh` - Main execution script

✅ **Configuration Files**
- `requirement.txt` - Python dependencies
- `train_script/` - Training configurations
- `data/dataset_info.json` - Dataset configuration

✅ **Documentation**
- `README.md` - Project documentation
- `TESTING_SETUP.md` - This file

## What's Excluded (Large Files)

❌ **Dental Images** (`data/imgs/`) - ~2-3GB of X-ray images
❌ **LLaMA-Factory Package** (`packages/`) - ~500MB training framework
❌ **Model Checkpoints** (`checkpoints/`) - Trained model weights
❌ **Tokenized Data** (`tokenized_data/`) - Preprocessed training data

## For Testing the Model

### Option 1: Use Pre-trained Model
If you have access to a pre-trained DentVLM model:

```bash
# Clone the minimal repository
git clone https://github.com/efddrsn/dentVLM.git
cd dentVLM

# Install dependencies
pip install -r requirement.txt

# Run inference with your model
python inference.py \
    --model_dir /path/to/your/model \
    --test_file data/test_set.json \
    --output_path answer/answer.json \
    --proc_total 1 \
    --proc_id 0
```

### Option 2: Download Full Dataset
To get the complete dataset with images:

```bash
# Download the full dataset (if available)
# This would be provided as a separate download link
wget https://example.com/dentvlm-dataset.zip
unzip dentvlm-dataset.zip
```

### Option 3: Use Your Own Images
Replace the test data with your own dental images:

```bash
# Create your own test_set.json
# Format: [{"id": "test_1", "question": "What do you see?", "images": ["path/to/your/image.jpg"]}]
```

## Repository Size Comparison

| Version | Size | Contents |
|---------|------|----------|
| **Minimal (Testing)** | ~5MB | Code + configs only |
| **Full (Complete)** | ~3-5GB | Everything including images |

## Getting the Full Version

If you need the complete dataset with images:

1. **Contact the authors** for the full dataset
2. **Use Git LFS** to download large files (if available)
3. **Download separately** from a file hosting service

## Benefits of Minimal Version

✅ **Fast cloning** - Downloads in seconds  
✅ **Easy testing** - Focus on code functionality  
✅ **CI/CD friendly** - Works in automated testing  
✅ **Bandwidth efficient** - No large file downloads  

## Next Steps

1. **Test the code** with the minimal version
2. **Verify functionality** with your own images
3. **Request full dataset** if needed for complete testing
4. **Contribute improvements** to the codebase

This approach lets you test the model's functionality without dealing with large file uploads!
