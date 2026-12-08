@echo off
echo ====================================================
echo Starting AI Supply Chain Control Tower - FastAPI API
echo Docs: http://localhost:8000/docs
echo ====================================================
cd /d "%~dp0backend"
python -m pip install -r requirements.txt
python -m uvicorn app:app --reload --port 8000
