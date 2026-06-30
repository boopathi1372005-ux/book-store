# BookHaven — AI-Powered Online Book Store

A full-stack bookstore built with Python Django, Bootstrap 5, and Google Gemini AI.

## Run & Operate

- `bash start_django.sh` — install deps, migrate, seed data, and start the Django server on port 8000
- **Admin panel**: `/admin/` — login with `admin` / `admin123`
- **Analytics dashboard**: `/dashboard/`

## Stack

- **Backend**: Python 3.12 + Django 5.0.6
- **Database**: SQLite (at `bookstore/db.sqlite3`)
- **Frontend**: Bootstrap 5.3, Google Fonts (Playfair Display), Font Awesome, Chart.js
- **AI**: Google Gemini (`gemini-2.5-flash`) via `google-generativeai` package — set `GEMINI_API_KEY` secret to enable
- **Server**: Django dev server (`0.0.0.0:8000`)

## Where Things Live

```
bookstore/              ← Django project root
├── bookstore/          ← Project settings (settings.py, urls.py)
├── books/              ← Main app (models, views, admin, urls)
│   └── management/commands/seed_data.py
├── templates/
│   ├── base.html
│   └── books/         ← All page templates
├── static/
│   └── js/main.js
└── db.sqlite3          ← SQLite database (auto-created)
start_django.sh         ← Startup script (repo root)
```

## Features

- Book catalog with featured, bestseller, and new-arrival sections
- 6 categories with cover images, 15 seeded books
- Session-based shopping cart (no login required)
- Checkout → order creation with stock decrement
- AI book summaries via Gemini (requires `GEMINI_API_KEY` secret)
- Search with category filter and sort
- Analytics dashboard with Chart.js (orders, revenue, category distribution)
- Newsletter subscription
- Contact form
- Django admin panel at `/admin/`

## Enabling AI Summaries

1. Go to your Replit project secrets
2. Add a secret named `GEMINI_API_KEY` with your Google AI Studio API key
3. Restart the workflow — AI summaries will appear on each book detail page

## Admin Credentials

- Username: `admin`
- Password: `admin123`

## User Preferences

- Python Django stack (explicitly requested — do NOT convert to Node.js/React)
- SQLite database
- Bootstrap 5 UI with warm bookstore color scheme (dark brown + amber/gold)
