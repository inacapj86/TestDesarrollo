#!/usr/bin/env bash
set -euo pipefail
python manage.py migrate --noinput
python scripts/bootstrap_admin.py
exec gunicorn core.wsgi:application \
    --bind "0.0.0.0:${PORT:-10000}" \
    --workers 1 --timeout 90
