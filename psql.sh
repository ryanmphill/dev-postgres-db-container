#!/bin/bash

# psql.sh
# RUN THIS SCRIPT FROM THE HOST
# EXAMPLE USAGE: ./psql.sh
# DESCRIPTION: This script checks if Docker and Docker Compose are installed,
# starts a PostgreSQL container and other project containers if not already running, 
# and connects to the PostgreSQL database client inside the container.

set -a
source .env
set +a

# Check if Docker is installed and docker compose is available
if ! command -v docker &> /dev/null; then
  echo "Docker is not installed. Please install Docker with Docker Compose to run this script."
  echo "If you prefer to use your own environment, you can install the dependencies from app/requirements.txt into 
  your Python environment (e.g., using pip install -r app/requirements.txt) and set up a local PostgreSQL database 
  with the same credentials as in the compose.yaml file (user 'pgdb', password 'pgdb', database 'pgdb', port 5432).
  Then you can run the script with: python app/refactor.py."
  exit 1
fi
if ! command -v docker compose &> /dev/null; then
  echo "Docker Compose is not installed. Please install Docker Compose to run this script."
  echo "If you prefer to use your own environment, you can install the dependencies from app/requirements.txt into 
  your Python environment (e.g., using pip install -r app/requirements.txt) and set up a local PostgreSQL database 
  with the same credentials as in the compose.yaml file (user 'pgdb', password 'pgdb', database 'pgdb', port 5432).
  Then you can run the script with: python app/refactor.py."
  exit 1
fi

# Connect to the PostgreSQL database
SERVICE_NAME="db-postgres"
POSTGRES_CONTAINER=$(docker compose ps -q "$SERVICE_NAME")

PG_HOST="localhost"  # Connect from inside the container
PG_PORT="${PG_DB_CONTAINER_PORT:-5432}"
PG_USER="${PG_DB_USER:-pgdb}"
PG_DATABASE="${PG_DB_NAME:-pgdb}"

if [ -z "$POSTGRES_CONTAINER" ]; then
  echo "Container not found. Starting the container..."
  docker compose up -d
  POSTGRES_CONTAINER=$(docker compose ps -q "$SERVICE_NAME")
  if [ -z "$POSTGRES_CONTAINER" ]; then
    echo "Failed to start the container."
    exit 1
  fi
else
  echo "Container is running."
fi

# Set PGPASSWORD environment variable for the container session
export PGPASSWORD="${PG_DB_PASSWORD:-pgdb}"

echo "Connecting to PostgreSQL database '$PG_DATABASE' as user '$PG_USER'..."
docker exec -it -e PGPASSWORD="$PGPASSWORD" "$POSTGRES_CONTAINER" psql -h "$PG_HOST" -p "$PG_PORT" -U "$PG_USER" -d "$PG_DATABASE"