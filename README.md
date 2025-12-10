# Stock25 - Django Stock Management Application

A Django-based web application for stock management with user authentication using PostgreSQL.

## Features

- User registration and authentication
- PostgreSQL database backend
- Responsive HTML templates
- User profile management

## Setup Instructions

### Prerequisites

- Python 3.8+
- PostgreSQL 12+
- pip (Python package installer)

### Installation

1. **Clone the repository**
   ```powershell
   git clone <repository-url>
   cd stock
   ```

2. **Create and activate virtual environment**
   ```powershell
   python -m venv venv
   .\venv\Scripts\Activate.ps1
   ```

3. **Install dependencies**
   ```powershell
   pip install -r requirements.txt
   ```

4. **Set up PostgreSQL database**
   ```sql
   CREATE DATABASE stock25_db;
   CREATE USER postgres WITH PASSWORD 'your_password';
   GRANT ALL PRIVILEGES ON DATABASE stock25_db TO postgres;
   ```

5. **Configure environment variables**
   - Copy `.env.example` to `.env`
   - Update database credentials in `.env`

6. **Run migrations**
   ```powershell
   python manage.py migrate
   ```

7. **Create superuser** (optional)
   ```powershell
   python manage.py createsuperuser
   ```

8. **Run development server**
   ```powershell
   python manage.py runserver
   ```

9. Visit `http://127.0.0.1:8000/` in your browser

## Project Structure

```
stock/
├── accounts/           # User authentication app
├── stock25/           # Main project settings
├── templates/         # HTML templates
├── static/           # Static files (CSS, JS, images)
├── manage.py         # Django management script
└── requirements.txt  # Python dependencies
```

## URLs

- Home: `/`
- Sign Up: `/accounts/signup/`
- Login: `/accounts/login/`
- Logout: `/accounts/logout/`
- Profile: `/accounts/profile/`
- Admin: `/admin/`

## Development

### Database Settings

PostgreSQL configuration is in `stock25/settings.py`:
- Database: `stock25_db`
- Default user: `postgres`
- Port: `5432`

Update these in your `.env` file as needed.

### Running Tests

```powershell
python manage.py test
```

## License

[Add your license here]
