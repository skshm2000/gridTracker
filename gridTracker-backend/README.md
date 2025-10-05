# GridTracker Backend (Django + Postgres via Docker)

A minimal Django backend running in Docker with a Postgres 16 database.

## What each file does

- `Dockerfile`: Builds the Django app image (Python 3.12-slim, installs deps, sets up entrypoint).
- `requirements.txt`: Python dependencies (Django, DRF, Postgres driver, CORS, dotenv).
- `entrypoint.sh`: Container startup script. Waits for Postgres, scaffolds the Django project on first run, runs migrations, then starts the dev server on port 8000.
- `.env` (not committed by default): Environment variables for Django and Postgres (loaded by docker-compose into the `web` service).
- `docker-compose.yml` (in repo root): Orchestrates two services: `db` (Postgres) and `web` (Django). Maps ports 5432 and 8000 to your host.

## Prerequisites

- Docker Desktop (latest) with WSL2 integration on Windows
- Optional: DBeaver/TablePlus/pgAdmin for inspecting the database

## Quick start

From the repository root (`C:\projects\gridTracker`):

```bash
# 1) Start Postgres
docker compose up -d db

# 2) Build the Django image
docker compose build web

# 3) Run the Django container (shows logs in foreground)
docker compose up web
```

On first run, the app will:
- Create the Django project in this folder if missing
- Apply migrations
- Start the dev server at `http://localhost:8000/`

## Environment

Create `gridTracker-backend/.env` with:

```env
DJANGO_SECRET_KEY=dev-secret-change-me
DJANGO_DEBUG=True
DJANGO_ALLOWED_HOSTS=*

POSTGRES_DB=gridtracker
POSTGRES_USER=griduser
POSTGRES_PASSWORD=gridpass
POSTGRES_HOST=db
POSTGRES_PORT=5432
```

## Database access (from host)

- Host: `localhost`
- Port: `5432`
- Database: `gridtracker`
- User: `griduser`
- Password: `gridpass`

You can connect using DBeaver/pgAdmin or via CLI:

```bash
docker exec -it $(docker ps -qf name=_db_) psql -U griduser -d gridtracker
```

## Common maintenance

- Restart services: `docker compose restart`
- Rebuild after changing dependencies: `docker compose build web`
- View logs: `docker compose logs -f web` or `docker compose logs -f db`
- Stop all: `docker compose down` (add `-v` to remove volumes/data)

## Next steps

- Wire Django `DATABASES` and CORS in `core/settings.py`
- Create an app with models and run migrations
- Add DRF endpoints for month/day progress
