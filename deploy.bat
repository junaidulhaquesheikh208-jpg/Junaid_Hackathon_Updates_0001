@echo off
setlocal enabledelayedexpansion

echo ===========================================
echo AI Book Assistant Deployment Script (Windows)
echo ===========================================

REM Function to install backend dependencies
:install_backend
echo Setting up backend...
if not exist "backend" mkdir backend
if not exist "backend\requirements.txt" (
    echo fastapi==0.104.1> backend\requirements.txt
    echo uvicorn==0.24.0>> backend\requirements.txt
    echo pydantic==2.5.0>> backend\requirements.txt
    echo qdrant-client==1.8.0>> backend\requirements.txt
    echo openai==1.3.5>> backend\requirements.txt
    echo python-multipart==0.0.6>> backend\requirements.txt
    echo python-dotenv==1.0.0>> backend\requirements.txt
    echo torch==2.1.1>> backend\requirements.txt
    echo transformers==4.35.2>> backend\requirements.txt
    echo sentence-transformers==2.2.2>> backend\requirements.txt
    echo langchain==0.0.335>> backend\requirements.txt
    echo langchain-community==0.0.25>> backend\requirements.txt
    echo langchain-core==0.1.10>> backend\requirements.txt
    echo SpeechRecognition==3.10.0>> backend\requirements.txt
    echo pyttsx3==2.90>> backend\requirements.txt
    echo pydub==0.25.1>> backend\requirements.txt
    echo whisper==1.1.10>> backend\requirements.txt
    echo openai-whisper==20231117>> backend\requirements.txt
    echo tiktoken==0.5.1>> backend\requirements.txt
    echo python-magic==0.4.27>> backend\requirements.txt
    echo aiofiles==23.2.1>> backend\requirements.txt
    echo python-jose==3.3.0>> backend\requirements.txt
    echo passlib==1.7.4>> backend\requirements.txt
    echo bcrypt==4.0.1>> backend\requirements.txt
    echo python-multipart==0.0.6>> backend\requirements.txt
)

echo Installing backend dependencies...
pip install -r backend\requirements.txt
if errorlevel 1 (
    echo Failed to install backend dependencies
    exit /b 1
)
echo Backend setup completed.
goto :eof

REM Function to install frontend dependencies
:install_frontend
echo Installing frontend dependencies...
call npm install
if errorlevel 1 (
    echo Failed to install frontend dependencies
    exit /b 1
)
echo Frontend setup completed.
goto :eof

REM Function to run content ingestion
:run_ingestion
echo Running content ingestion...
python scripts\auto_ingest.py
if errorlevel 1 (
    echo Failed to run content ingestion
    exit /b 1
)
echo Content ingestion completed.
goto :eof

REM Function to build frontend
:build_frontend
echo Building frontend...
call npm run build
if errorlevel 1 (
    echo Failed to build frontend
    exit /b 1
)
echo Frontend build completed.
goto :eof

REM Main script execution based on argument
if "%1"=="backend" (
    call :install_backend
) else if "%1"=="frontend" (
    call :install_frontend
) else if "%1"=="ingest" (
    call :run_ingestion
) else if "%1"=="build" (
    call :install_frontend
    call :build_frontend
) else if "%1"=="all" (
    call :install_backend
    call :install_frontend
    call :run_ingestion
    call :build_frontend
    echo.
    echo ===========================================
    echo Deployment completed successfully!
    echo ===========================================
) else (
    echo Usage: %0 [backend^|frontend^|ingest^|build^|all]
    echo   backend  - Setup backend services
    echo   frontend - Setup frontend services  
    echo   ingest   - Run content ingestion
    echo   build    - Build frontend for production
    echo   all      - Run full deployment
    exit /b 1
)