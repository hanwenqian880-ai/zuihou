#!/bin/bash
set -e

echo "=== Installing dependencies ==="
pip install -r requirements.txt

echo "=== Collecting static files ==="
python manage.py collectstatic --noinput

echo "=== Creating data directories ==="
mkdir -p "$DATA_DIR/logs"
mkdir -p "$DATA_DIR/media/literature"

echo "=== Running migrations ==="
python manage.py migrate --noinput

echo "=== Initializing system ==="
python manage.py init_system

echo "=== Build complete ==="
