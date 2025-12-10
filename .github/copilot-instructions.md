# Copilot Instructions

## Project Overview
Stock25 is a Django web application for stock management with PostgreSQL database backend. The project features user registration, authentication, and profile management.

## Architecture
- **Framework**: Django 4.2
- **Database**: PostgreSQL (stock25_db)
- **Structure**:
  - `stock25/` - Main project configuration and settings
  - `accounts/` - User authentication and registration app
  - `templates/` - HTML templates (base.html, home.html, accounts/)
  - `static/` - Static files directory (CSS, JS, images)

## Developer Workflow

### Setup
```powershell
# Create virtual environment
python -m venv venv
.\venv\Scripts\Activate.ps1

# Install dependencies
pip install -r requirements.txt

# Set up database (run in PostgreSQL)
# CREATE DATABASE stock25_db;

# Run migrations
python manage.py migrate
```

### Build & Run
```powershell
# Activate virtual environment
.\venv\Scripts\Activate.ps1

# Run development server
python manage.py runserver

# Create superuser (admin access)
python manage.py createsuperuser
```

### Testing
```powershell
python manage.py test
```

## Project Conventions
- **Database**: PostgreSQL 17 (stock25_db) - credentials in `.env` file
- **Password**: Set via reset script if needed (reset_postgres_password.ps1)
- **Apps**: Each feature is a separate Django app (e.g., `accounts` for authentication)
- **Templates**: Extend `base.html` for consistent layout and navigation
- **URLs**: App-specific URLs defined in app's `urls.py`, included in main `stock25/urls.py`
- **Static files**: Place in `static/` directory, collected to `staticfiles/` for production
- **Environment Variables**: Database credentials stored in `.env` file (never commit)

## Key Integration Points
- **Database**: PostgreSQL on localhost:5432, database name `stock25_db`
- **Authentication**: Django's built-in auth system with custom signup form
- **Templates**: Template directory at project root level (`templates/`)

## Important Notes
- Database: PostgreSQL 17, database `stock25_db`, password: `postgres123`
- Environment variables loaded from `.env` file (see `.env.example`)
- If password authentication fails, run `reset_postgres_password.ps1` as administrator
- Login redirects to home page (`/`)
- User registration includes email, first name, and last name fields
- Profile page shows user information at `/accounts/profile/`
- Use `python manage.py makemigrations` after model changes
- Static files configuration includes `STATICFILES_DIRS` for development
- pgvector extension available but not yet installed (for future vector database features)
