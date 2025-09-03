#!/bin/bash

# Exit immediately on failure
set -e

# PostgreSQL Config
PG_HOST="${PG_HOST:-db-postgres}"
PG_PORT="${PG_CONTAINER_PORT:-5432}"
PG_USER="${PG_USER:-pgdb}"
PG_PASS="${PG_PASSWORD:-pgdb}"
PG_DB="${PG_DATABASE:-pgdb}"

# Clear PostgreSQL database
echo "Clearing PostgreSQL database..."

# Set PGPASSWORD environment variable to avoid password prompt
export PGPASSWORD="$PG_PASS"

# Drop and recreate the database
psql -h "$PG_HOST" -p "$PG_PORT" -U "$PG_USER" -d postgres -c "DROP DATABASE IF EXISTS \"$PG_DB\";"
psql -h "$PG_HOST" -p "$PG_PORT" -U "$PG_USER" -d postgres -c "CREATE DATABASE \"$PG_DB\" OWNER \"$PG_USER\";"

unset PGPASSWORD
echo "✅ PostgreSQL database reset successfully."
