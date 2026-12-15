# Foodies - University Soccer League Management System

Team Foodies, CSS 475 Iteration 4.

Minimal UI for the University Soccer League database: Flask backend,
HTML/CSS/JavaScript frontend (no React), MySQL 8.0 database.

## Pages

- `/` Dashboard - row counts for all 10 tables
- `/rankings` League ranking (choose the league from a dropdown)
- `/teams` Team roster (choose the team; coach is shown)
- `/matches` Match schedule (filter by league and status; update a score)
- `/scorers` Top 10 scorers (GROUP BY + SUM aggregate)
- `/queries` Five complex queries: 5-table JOIN, JOIN + GROUP BY,
  nested IN, nested NOT EXISTS, GROUP BY + HAVING
- `/players` CRUD: add, edit and delete players

Every page shows the SQL it runs under "SQL used", so the UI, the query
and the result can be screenshotted together for the final report.
Search values are never hardcoded: league, team and status are chosen
by the user.

## How to run

```bash
pip3 install -r requirements.txt
```

### Option A: Railway cloud database (shared team demo)

The database is hosted on Railway (project `pacific-solace`, MySQL).
Get the password from Railway > MySQL service > Variables >
`MYSQLPASSWORD`. Never commit the password to GitHub.

```bash
export DB_HOST=roundhouse.proxy.rlwy.net
export DB_PORT=31020
export DB_USER=root
export DB_PASSWORD='<MYSQLPASSWORD from Railway>'
export DB_NAME=railway
python3 app.py
```

Open http://127.0.0.1:5000

### Option B: Local MySQL

```bash
brew services start mysql@8.0
mysql -u root -p < foodies_iteration3_create.sql
mysql -u root -p soccer_db < foodies_iteration3_inserts.sql
export DB_PASSWORD='<your local MySQL root password>'
python3 app.py
```

Defaults are host 127.0.0.1, port 3306, user root, database soccer_db.

### Option C: Offline demo fallback (no MySQL)

Only if MySQL is unreachable during the demo:

```bash
DB_MODE=sqlite python3 app.py
```

This seeds a local SQLite copy from `foodies_iteration3_inserts.sql`.
The graded database is MySQL; this is only a safety net so the demo
still runs.

## Files

- `app.py` - Flask application, all routes and SQL (fully commented)
- `templates/` - HTML pages
- `static/style.css` - styling
- `foodies_iteration3_create.sql` - CREATE TABLE statements (10 tables)
- `foodies_iteration3_inserts.sql` - sample data (228 rows)
- `requirements.txt` - Python dependencies

### Option D: Deploy the UI on Railway (one shared link for the team)

This is the easiest way for all three teammates to use the same UI:
nobody installs Python locally, everyone opens one public URL, and the
app connects to the Railway MySQL service in the same project.

1. Push this folder to a GitHub repository (no password in the repo).
2. Railway project `pacific-solace` > New > GitHub Repo > select it.
3. In the new service > Variables, add references to the MySQL service:
   `MYSQLHOST`, `MYSQLPORT`, `MYSQLUSER`, `MYSQLPASSWORD`,
   `MYSQLDATABASE` (Railway offers these from the MySQL service).
4. Settings > Networking > Generate Domain. Share that URL with the team.
5. Start command is in `Procfile`: `gunicorn app:app`.
