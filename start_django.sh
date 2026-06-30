#!/bin/bash
set -e

echo "=== BookHaven Django Server ==="
echo "Installing Python dependencies..."
pip install -r bookstore/requirements.txt --quiet --break-system-packages 2>&1 | grep -v "already satisfied" || true

cd bookstore

echo "Running migrations..."
python manage.py migrate --run-syncdb 2>&1

echo "Creating admin superuser (admin / admin123)..."
python manage.py shell -c "
from django.contrib.auth.models import User
if not User.objects.filter(username='admin').exists():
    User.objects.create_superuser('admin', 'admin@bookhaven.com', 'admin123')
    print('  Superuser created: admin / admin123')
else:
    print('  Superuser already exists.')
" 2>&1

echo "Seeding sample data..."
python manage.py seed_data 2>&1 || true

echo "Starting Django on port 8000..."
exec python manage.py runserver 0.0.0.0:8000
