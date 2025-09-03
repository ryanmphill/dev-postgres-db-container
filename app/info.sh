#!/bin/bash

# Exit immediately on failure
set -e

# Config
PG_HOST="${PG_HOST:-db-postgres}"
PG_PORT="${PG_CONTAINER_PORT:-5432}"
PG_USER="${PG_USER:-pgdb}"
PG_PASS="${PG_PASSWORD:-pgdb}"
PG_DB="${PG_DATABASE:-pgdb}"
PG_HOST_PORT="${PG_HOST_PORT:-32753}"
PG_HOST_MACHINE_HOST="127.0.0.1"

# Display connection details

echo "----------------------------"
echo "🖥️ View PostgreSQL database at via Adminer GUI at"
echo "http://localhost:8080/?pgsql=$PG_HOST&username=$PG_USER&db=$PG_DB"
echo "Login with the following credentials:"
echo "----------------------------"
echo "ADMINER UI AND CONTAINER CONNECTION INFO"
echo "----------------------------"
echo "System: PostgreSQL"
echo "Server: $PG_HOST"
echo "Username: $PG_USER"
echo "Password: $PG_PASS"
echo "Database: $PG_DB"
echo "----------------------------"
echo " "
echo "Connect from your host machine using the following details:"
echo "----------------------------"
echo "EXTERNAL CONNECTION INFO (FROM HOST MACHINE)"
echo "----------------------------"
echo "Host: $PG_HOST_MACHINE_HOST"
echo "Port: $PG_HOST_PORT"
echo "Username: $PG_USER"
echo "Password: $PG_PASS"
echo "Database: $PG_DB"
echo "----------------------------"
echo "Connection String:"
echo "postgresql://$PG_USER:$PG_PASS@$PG_HOST_MACHINE_HOST:$PG_HOST_PORT/$PG_DB"
echo "----------------------------"
echo "Run 'docker compose down' to stop the services."