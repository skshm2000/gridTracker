#!/bin/sh
set -e

# Wait for Postgres
echo "Waiting for Postgres at $POSTGRES_HOST:$POSTGRES_PORT ..."
until python - <<'PY'
import os, time, psycopg
host=os.environ["POSTGRES_HOST"]; port=int(os.environ["POSTGRES_PORT"])
user=os.environ["POSTGRES_USER"]; pwd=os.environ["POSTGRES_PASSWORD"]; db=os.environ["POSTGRES_DB"]
for _ in range(50):
    try:
        with psycopg.connect(host=host, port=port, user=user, password=pwd, dbname=db, connect_timeout=3): pass
        print("Postgres is ready"); break
    except Exception as e:
        time.sleep(0.3)
else:
    raise SystemExit("Postgres not reachable")
PY

# Create project if missing
if [ ! -f "/app/manage.py" ]; then
  django-admin startproject core .
fi

# Apply migrations and run server (no apps yet)
python manage.py migrate --noinput
python manage.py runserver 0.0.0.0:8000