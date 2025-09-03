#!/bin/bash

set -e

# Required env vars:
#   PG_HOST, PG_CONTAINER_PORT, PG_USER, PG_PASSWORD, PG_DATABASE

EXPORT_DIR="/app/sql/seed"
TIMESTAMP_SUFFIX=$(date +%Y%m%d_%H%M%S)
EXPORT_FILE="$EXPORT_DIR/prod_postgres_dump_$TIMESTAMP_SUFFIX.sql"
SEED_FILE="$EXPORT_DIR/pg_seed.sql"

PG_HOST="${PROD_DB_HOST}"
PG_PORT="${PROD_DB_PORT:-5432}"
PG_USER="${PROD_DB_USER}"
PG_PASS="${PROD_DB_PASSWORD}"
PG_DB="${PROD_DB_NAME}"

mkdir -p "$EXPORT_DIR"

echo "----------------------------"
echo "🐘 Pulling PostgreSQL dump from remote database: $PG_DB"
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
echo "ℹ️ Access PostgreSQL database dump at: $EXPORT_FILE"

# Check if the --set-seed argument is provided
if [[ "$@" == *"--set-seed"* ]]; then
  echo "🧪 Creating seed file at: $SEED_FILE"
  # Copy the file that was just created to $SEED_FILE
  cp "$EXPORT_FILE" "$SEED_FILE"
  echo "✅ Seed file created at: $SEED_FILE"
  echo "ℹ️ Run command './clear-db.sh' followed by './seed-db.sh' to reset and seed the database."
fi
