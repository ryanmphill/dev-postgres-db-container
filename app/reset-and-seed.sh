#!/bin/bash

# Exit immediately on failure
set -e

./clear-db.sh
./seed-db.sh
echo "✅ Database reset and seeded successfully."
