#!/bin/bash

# container.sh
# RUN THIS SCRIPT FROM THE HOST
# EXAMPLE USAGE: ./container.sh
# DESCRIPTION: This script is a shortcut to ssh into the container for the refactor tool
# After running this script, you can run any command inside the container.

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

# runs the in the container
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

echo "You are now inside the container. You can run any command here."
echo "To exit the container, type 'exit' or press Ctrl+D."

docker exec -it "$PYTHON_CONTAINER" bash
