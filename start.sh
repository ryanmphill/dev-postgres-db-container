#!/bin/bash

# Start services
echo "Starting services..."
# Check if Docker is installed and docer compose is available
if ! command -v docker &> /dev/null; then
  echo "Docker is not installed. Please install Docker with Docker Compose to run this script."
  echo "If you prefer to use your own environment, you install the dependencies from app/requirements.txt into 
  your Python environment (e.g., using pip install -r app/requirements.txt) and set up a local MySQL database 
  with the same credentials as in the compose.yaml file (user 'db', password 'db', database 'db', port 3306).
  Then you can run the script with: python app/refactor.py."
  exit 1
fi
if ! command -v docker compose &> /dev/null; then
  echo "Docker Compose is not installed. Please install Docker Compose to run this script."
  echo "If you prefer to use your own environment, you install the dependencies from app/requirements.txt into 
  your Python environment (e.g., using pip install -r app/requirements.txt) and set up a local MySQL database 
  with the same credentials as in the compose.yaml file (user 'db', password 'db', database 'db', port 3306).
  Then you can run the script with: python app/refactor.py."
  exit 1
fi


SERVICE_NAME="scripting-tool"
PYTHON_CONTAINER=$(docker compose ps -q "$SERVICE_NAME")
if [ -z "$PYTHON_CONTAINER" ]; then
  echo "Container not found. Starting the container..."
  docker compose up -d
  PYTHON_CONTAINER=$(docker compose ps -q "$SERVICE_NAME")
  if [ -z "$PYTHON_CONTAINER" ]; then
    echo "Failed to start the container."
    exit 1
  fi
else
  echo "Container is running."
fi

# Wait for services to be ready
echo "Waiting for services to be ready..."
sleep 3

# Display connection info
echo "Services started! Here's your connection info:"
docker exec -it "$PYTHON_CONTAINER" /app/info.sh