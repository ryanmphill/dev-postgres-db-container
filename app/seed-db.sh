#!/bin/bash

# Exit immediately on failure
set -e

# Config
SQL_FILE="/app/sql/seed/pg_seed.sql"
PG_HOST="${PG_HOST:-db-postgres}"
PG_PORT="${PG_CONTAINER_PORT:-5432}"
PG_USER="${PG_USER:-pgdb}"
PG_PASS="${PG_PASSWORD:-pgdb}"
PG_DB="${PG_DATABASE:-pgdb}"

echo "Seeding database '$PG_DB' from '$SQL_FILE'..."

# Check file exists
if [ ! -f "$SQL_FILE" ]; then
  echo "❌ SQL file not found: $SQL_FILE"
  exit 1
fi

# Run the SQL dump using psql
export PGPASSWORD="$PG_PASS"
psql -h "$PG_HOST" -p "$PG_PORT" -U "$PG_USER" -d "$PG_DB" -f "$SQL_FILE"
unset PGPASSWORD

echo "✅ Database seeded successfully."
echo "----------------------------"
echo "🖥️ View PostgreSQL database at via Adminer GUI at"
echo "http://localhost:8080/?pgsql=$PG_HOST&username=$PG_USER&db=$PG_DB"
echo "Login with the following credentials:"
echo "----------------------------"
echo "System: PostgreSQL"
echo "Server: $PG_HOST"
echo "Username: $PG_USER"
echo "Password: $PG_PASS"
echo "Database: $PG_DB"
echo "----------------------------"
