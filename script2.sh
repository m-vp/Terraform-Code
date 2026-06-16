#!/bin/bash

# Update system
sudo apt update 

# Install required packages
sudo apt install -y python3 python3-pip python3-venv git curl wget

sudo apt install tesseract-ocr

    

# Clone repo
git clone https://github.com/m-vp/Intellimed
cd Intellimed/backend/intellimed-backend-v2/intellimed-backend-v2/

# Create virtual environment
python3 -m venv venv

# Activate venv
source venv/bin/activate

# Install dependencies
pip install --upgrade pip
pip install -r requirements.txt

# Update only the Gemini key inside the Flask app's existing .env file
if [ -f .env ] && grep -q '^GEMINI_API_KEY=' .env; then
	sed -i "s|^GEMINI_API_KEY=.*|GEMINI_API_KEY=__GEMINI_API_KEY__|" .env
else
	printf '\nGEMINI_API_KEY=__GEMINI_API_KEY__\n' >> .env
fi

# Run app in background
nohup python run.py > app.log 2>&1 &