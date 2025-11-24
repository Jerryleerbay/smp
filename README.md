# Community Media Matrix (Social CRM) - Infrastructure

This repository contains the **infrastructure code** to deploy the "Community Media Matrix" architecture. It combines **Chatwoot** (Unified Inbox) and **n8n** (Workflow Automation) into a single, self-hosted stack using Docker Compose.

## Architecture Overview

Based on the architectural blueprint:

1.  **The Base (Chatwoot):** A unified inbox for managing customer conversations.
2.  **The Glue (n8n):** A workflow automation tool to fetch data from custom sources (like Douyin comments, Craigslist emails) and push them into Chatwoot via its API.

## Prerequisites

- Docker & Docker Compose installed on your machine/server.
- Git.

## Quick Start

1.  **Clone the repository**

2.  **Run the setup script**
    This script creates your configuration file (`.env`) and necessary data directories.
    ```bash
    ./scripts/setup.sh
    ```

3.  **Configure Environment**
    Edit the `.env` file. **Crucial:** Change `POSTGRES_PASSWORD` and `SECRET_KEY_BASE`.
    ```bash
    nano .env
    ```

4.  **Initialize Database (First Time Only)**
    Run this command to set up the Chatwoot database schema:
    ```bash
    docker-compose run --rm base bundle exec rails db:chatwoot_prepare
    ```

5.  **Start the Stack**
    ```bash
    docker-compose up -d
    ```

## Accessing the Services

- **Chatwoot:** [http://localhost:3000](http://localhost:3000)
    - Default login credentials will be printed in the logs or created during the `db:chatwoot_prepare` step.
- **n8n:** [http://localhost:5678](http://localhost:5678)

## Connecting n8n to Chatwoot ("The API Channel")

To implement the "Composite Social CRM" logic described in the blueprint:

1.  **In Chatwoot:**
    - Go to Settings -> Inboxes -> "Add Inbox".
    - Select **"API Channel"**.
    - Name it (e.g., "Douyin Comments").
    - Copy the **Inbox Identifier** and **API Access Token**.

2.  **In n8n:**
    - Create a workflow.
    - Use the **HTTP Request** node to POST data to Chatwoot's API.
    - Endpoint: `http://chatwoot:3000/api/v1/accounts/{account_id}/conversations` (Use the internal docker hostname `chatwoot` or `base` if using the network alias).

## Maintenance

- **Logs:** `docker-compose logs -f`
- **Stop:** `docker-compose down`
