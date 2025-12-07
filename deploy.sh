#!/bin/bash

# AI Book Assistant Deployment Script

set -e  # Exit on any error

echo "==========================================="
echo "AI Book Assistant Deployment Script"
echo "==========================================="

# Function to check if a command exists
command_exists() {
    command -v "$1" >/dev/null 2>&1
}

# Function to install dependencies if needed
install_dependencies() {
    echo "Checking dependencies..."
    
    if ! command_exists npm; then
        echo "npm not found. Please install Node.js first."
        exit 1
    fi
    
    if ! command_exists python3; then
        echo "python3 not found. Please install Python 3.8+ first."
        exit 1
    fi
    
    if ! command_exists pip; then
        echo "pip not found. Please install pip first."
        exit 1
    fi
    
    echo "All required dependencies are installed."
}

# Function to setup backend
setup_backend() {
    echo "Setting up backend..."
    
    if [ ! -d "backend" ]; then
        echo "Backend directory not found, creating structure..."
        mkdir -p backend/{rag,utils,models,audio}
        # Backend files are already created
    fi
    
    if [ ! -f "backend/requirements.txt" ]; then
        echo "Creating backend requirements.txt..."
        cat > backend/requirements.txt << EOF
fastapi==0.104.1
uvicorn==0.24.0
pydantic==2.5.0
qdrant-client==1.8.0
openai==1.3.5
python-multipart==0.0.6
python-dotenv==1.0.0
torch==2.1.1
transformers==4.35.2
sentence-transformers==2.2.2
langchain==0.0.335
langchain-community==0.0.25
langchain-core==0.1.10
SpeechRecognition==3.10.0
pyttsx3==2.90
pydub==0.25.1
whisper==1.1.10
openai-whisper==20231117
tiktoken==0.5.1
python-magic==0.4.27
aiofiles==23.2.1
python-jose==3.3.0
passlib==1.7.4
bcrypt==4.0.1
python-multipart==0.0.6
EOF
    fi
    
    echo "Installing backend dependencies..."
    pip install -r backend/requirements.txt
    
    echo "Backend setup completed."
}

# Function to setup frontend
setup_frontend() {
    echo "Setting up frontend..."
    
    echo "Installing frontend dependencies..."
    npm install
    
    echo "Frontend setup completed."
}

# Function to build frontend
build_frontend() {
    echo "Building frontend..."
    npm run build
    echo "Frontend build completed."
}

# Function to start backend server
start_backend() {
    echo "Starting backend server..."
    
    # Set environment variables if needed
    if [ -f ".env" ]; then
        export $(cat .env | xargs)
    fi
    
    # Start the backend server in the background
    uvicorn backend.main:app --host 0.0.0.0 --port 8000 &
    BACKEND_PID=$!
    echo "Backend server started with PID: $BACKEND_PID"
    
    # Give the server time to start
    sleep 5
    
    # Check if the server is running
    if kill -0 $BACKEND_PID 2>/dev/null; then
        echo "Backend server is running on port 8000"
    else
        echo "Failed to start backend server"
        exit 1
    fi
}

# Function to start frontend development server
start_frontend() {
    echo "Starting frontend development server..."
    npm run start
}

# Function to run content ingestion
run_ingestion() {
    echo "Running content ingestion..."
    python scripts/auto_ingest.py
    echo "Content ingestion completed."
}

# Function to run full deployment
deploy() {
    echo "Starting full deployment..."
    
    setup_backend
    setup_frontend
    run_ingestion
    build_frontend
    
    echo "Deployment completed successfully!"
    echo "Frontend build is in the 'build' directory"
    echo "For production, serve the build directory with a web server"
}

# Parse command line arguments
case "${1:-all}" in
    "dependencies")
        install_dependencies
        ;;
    "backend")
        install_dependencies
        setup_backend
        ;;
    "frontend")
        install_dependencies
        setup_frontend
        ;;
    "ingest")
        run_ingestion
        ;;
    "build")
        install_dependencies
        setup_frontend
        build_frontend
        ;;
    "start")
        install_dependencies
        setup_backend
        start_backend
        ;;
    "dev")
        install_dependencies
        setup_backend
        setup_frontend
        start_backend
        start_frontend
        ;;
    "all"|"deploy")
        deploy
        ;;
    *)
        echo "Usage: $0 [dependencies|backend|frontend|ingest|build|start|dev|all]"
        echo "  dependencies - Check and install required dependencies"
        echo "  backend      - Setup backend services"
        echo "  frontend     - Setup frontend services"
        echo "  ingest       - Run content ingestion"
        echo "  build        - Build frontend for production"
        echo "  start        - Start backend server"
        echo "  dev          - Start development servers"
        echo "  all/deploy   - Run full deployment"
        exit 1
        ;;
esac

echo "==========================================="
echo "Deployment script completed!"
echo "==========================================="