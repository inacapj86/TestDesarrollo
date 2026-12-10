#!/usr/bin/env bash
set -euo pipefail
python -m pip install -r requirements-render.txt
python manage.py check --deploy
python manage.py tailwind build
test -f theme/static/css/dist/styles.css
python manage.py collectstatic --noinput
