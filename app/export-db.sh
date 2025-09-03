#!/bin/bash

set -e

# Required env vars:
#   PG_HOST, PG_CONTAINER_PORT, PG_USER, PG_PASSWORD, PG_DATABASE

EXPORT_DIR="/app/sql/exports"
TIMESTAMP_SUFFIX=$(date +%Y%m%d_%H%M%S)
EXPORT_FILE="$EXPORT_DIR/postgres_dump_$TIMESTAMP_SUFFIX.sql"
SEED_FILE="/app/sql/seed/pg_seed.sql"

PG_HOST="${PG_HOST:-db-postgres}"
PG_PORT="${PG_CONTAINER_PORT:-5432}"
PG_HOST_PORT="${PG_DB_HOST_PORT:-32963}"
PG_USER="${PG_USER:-pgdb}"
PG_PASS="${PG_PASSWORD:-pgdb}"
PG_DB="${PG_DATABASE:-pgdb}"

mkdir -p "$EXPORT_DIR"

echo "----------------------------"
echo "🐘 Exporting PostgreSQL database: $PG_DB"
echo "📡 Host: $PG_HOST:$PG_PORT"
echo "🔌 Port (Container): $PG_PORT"
echo "🔌 Port (Host): $PG_HOST_PORT"
echo "👤 User: $PG_USER"
echo "----------------------------"

# Set PGPASSWORD environment variable to avoid password prompt
export PGPASSWORD="$PG_PASS"

# Run pg_dump for the complete database
pg_dump \
  -h "$PG_HOST" \
  -p "$PG_PORT" \
  -U "$PG_USER" \
  -d "$PG_DB" \
  --clean \
  --create \
  --if-exists \
  --encoding=UTF8 \
  --no-owner \
  --no-privileges \
  --no-comments \
  > "$EXPORT_FILE"

# Unset PGPASSWORD for security
unset PGPASSWORD


echo "✅ Export completed to $EXPORT_DIR"
if [[ "$@" == *"--set-seed"* ]]; then
  echo "🧪 Overwriting seed file at: $SEED_FILE"
  cp "$EXPORT_FILE" "$SEED_FILE"
  echo "✅ Seed file created at: $SEED_FILE"
fi
echo "ℹ️ Access PostgreSQL database dump at: $EXPORT_FILE"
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
