# PostgreSQL Installation and Setup Guide for Windows

## Step 1: Install PostgreSQL

1. **Download PostgreSQL:**
   - Visit https://www.postgresql.org/download/windows/
   - Download the Windows installer (latest version, e.g., PostgreSQL 16)
   - Or use the direct link: https://www.enterprisedb.com/downloads/postgres-postgresql-downloads

2. **Run the installer:**
   - Double-click the downloaded .exe file
   - Click "Next" through the setup wizard
   - Choose installation directory (default is fine: C:\Program Files\PostgreSQL\16)
   - Select components: PostgreSQL Server, pgAdmin 4, Command Line Tools
   - Choose data directory (default is fine)
   - **IMPORTANT:** Set a password for the postgres superuser (remember this password!)
   - Port: 5432 (default)
   - Locale: Default locale
   - Click "Next" and wait for installation to complete

## Step 2: Verify PostgreSQL Installation

Open PowerShell and test the connection:

```powershell
# Add PostgreSQL to PATH (adjust version number if different)
$env:PATH += ";C:\Program Files\PostgreSQL\16\bin"

# Test connection (you'll be prompted for password)
psql -U postgres -h localhost
```

If successful, you'll see the PostgreSQL prompt: `postgres=#`

## Step 3: Create Database

In the PostgreSQL prompt (psql), run:

```sql
-- Create the database
CREATE DATABASE stock25_db;

-- Verify it was created
\l

-- Connect to the database
\c stock25_db

-- Exit
\q
```

## Step 4: Install pgvector Extension

### Option A: Using pgAdmin 4 (GUI)

1. Open pgAdmin 4 (installed with PostgreSQL)
2. Connect to your PostgreSQL server (enter postgres password)
3. Right-click "Extensions" under stock25_db
4. Click "Create" > "Extension"
5. Select "vector" from the dropdown
6. Click "Save"

### Option B: Using psql (Command Line)

```powershell
# Connect to the database
psql -U postgres -d stock25_db -h localhost

# In psql, run:
CREATE EXTENSION vector;

# Verify installation
\dx

# Exit
\q
```

**Note:** If pgvector is not available, you need to install it first:

1. Download pgvector from: https://github.com/pgvector/pgvector/releases
2. Or install via Stack Builder (included with PostgreSQL installer)
3. Or build from source (requires Visual Studio Build Tools)

### Option C: Install via Stack Builder (Easiest)

1. Open "Stack Builder" from Start Menu (PostgreSQL folder)
2. Select your PostgreSQL installation
3. Navigate to "Spatial Extensions"
4. Check "pgvector"
5. Follow the wizard to install

## Step 5: Configure Django

1. **Create .env file** in your project root (c:\Users\herb\VC\stock\):

```
DB_NAME=stock25_db
DB_USER=postgres
DB_PASSWORD=your_actual_password_here
DB_HOST=localhost
DB_PORT=5432
```

Replace `your_actual_password_here` with the password you set during PostgreSQL installation.

2. **Load environment variables** - Install python-decouple:

```powershell
pip install python-decouple
```

3. **Update settings.py** to read from .env file (I'll do this next)

## Step 6: Test Connection

```powershell
# In your project directory
python -c "import psycopg2; conn = psycopg2.connect(dbname='stock25_db', user='postgres', password='YOUR_PASSWORD', host='localhost'); print('Connection successful!'); conn.close()"
```

## Step 7: Run Migrations

```powershell
python manage.py migrate
```

## Troubleshooting

**Problem:** PostgreSQL service not running
```powershell
# Start PostgreSQL service
Start-Service postgresql-x64-16  # Adjust version number
```

**Problem:** Password authentication failed
- Double-check your password
- Update .env file with correct password
- Verify user exists: `psql -U postgres -c "\du"`

**Problem:** pgvector not found
- Ensure you installed the extension in the correct database
- Try installing via Stack Builder
- Check PostgreSQL version compatibility (pgvector requires PostgreSQL 11+)

**Problem:** Can't connect to localhost
- Check if PostgreSQL is running: `Get-Service postgresql-*`
- Check firewall settings
- Try 127.0.0.1 instead of localhost

---

Would you like me to:
1. Help you through any specific step?
2. Set up the .env file once you have your password?
3. Configure Django to use PostgreSQL with pgvector?
