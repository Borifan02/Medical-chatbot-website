# Quick Start Guide - Medical ChatBot

## Prerequisites

1. **Python 3.12** (already installed ✓)
2. **Ollama** - Download from: https://ollama.ai/download

## Setup Steps

### Option 1: Automated Setup (Recommended)

1. Double-click `setup_and_run.bat`
2. Wait for installation to complete
3. Open browser to http://127.0.0.1:8000

### Option 2: Manual Setup

1. **Install Dependencies**
   ```bash
   pip install -r requirements.txt
   ```

2. **Install Ollama Models**
   ```bash
   ollama pull llama3.2
   ollama pull nomic-embed-text
   ```

3. **Run the Application**
   ```bash
   python app.py
   ```

4. **Open Browser**
   Navigate to: http://127.0.0.1:8000

## Project Structure

- `app.py` - Main FastAPI backend with chatbot logic
- `agent.py` - Intent classification agent
- `medical_chatbot.py` - Standalone CLI version
- `src/` - Frontend files (HTML, CSS, JS, images)
- `medical_rules.txt` - Medical guidelines knowledge base
- `dataset.csv` - Training data for intent classifier
- `userIntents.pth` - Trained model weights
- `vectorizer.pkl` - TF-IDF vectorizer

## Features

1. **Medical Q&A** - Ask health questions, get info from MedlinePlus/PubMed
2. **Medicine Purchase** - "I want 2 Panadol" → Add to cart/Buy
3. **Intent Classification** - Automatically detects buy vs add-to-cart
4. **Confirmation Flow** - Confirms actions before executing

## Troubleshooting

### "No space left on device"
```bash
pip cache purge
```

### "Ollama not found"
Install from: https://ollama.ai/download

### "Port 8000 already in use"
```bash
# Kill existing process
taskkill /F /IM python.exe
# Or change port in app.py (last line)
```

### Missing torch
```bash
pip install torch --index-url https://download.pytorch.org/whl/cpu
```

### fuzzywuzzy error
```bash
pip uninstall fuzzywuzzy -y
pip install thefuzz[speedup]
# Update imports: from fuzzywuzzy → from thefuzz
```

## Usage Examples

**Medical Questions:**
- "What is diabetes?"
- "Tell me about high blood pressure"
- "Symptoms of flu"

**Medicine Purchase:**
- "I want 2 Panadol Extra"
- "Add 1 Aspirin to cart"
- "Buy 3 Metformin"

## Notes

- First run will index medical_rules.txt (takes ~30 seconds)
- Requires internet for MedlinePlus/PubMed lookups
- Not a substitute for professional medical advice
