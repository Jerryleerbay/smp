#!/bin/bash

# setup.sh - Initialize the Community CRM environment

set -e

echo "Starting setup for Community CRM..."

# 1. Check if .env exists
if [ ! -f .env ]; then
    echo "Creating .env from .env.example..."
    cp .env.example .env
    echo "WARNING: Please update .env with your own secure passwords and keys!"
else
    echo ".env file already exists. Skipping creation."
fi

# 2. Create data directories if they don't exist
echo "Ensuring storage directories exist..."
mkdir -p storage/chatwoot/data
mkdir -p storage/chatwoot/redis
mkdir -p storage/chatwoot/postgres
mkdir -p storage/n8n

# 3. Set permissions (optional, depends on host OS, but often needed for Postgres/Redis)
# chmod -R 777 storage # Use with caution in production

echo "Setup complete!"
echo ""
echo "To initialize the database for the first time, run:"
echo "  docker-compose run --rm base bundle exec rails db:chatwoot_prepare"
echo ""
echo "Then start the stack with:"
echo "  docker-compose up -d"
