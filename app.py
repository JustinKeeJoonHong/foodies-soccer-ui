"""
Foodies - University Soccer League Management System
CSS 475 Iteration 4 - Minimal UI

Backend : Flask (Python)
Frontend: HTML / CSS / JavaScript (no React, by team decision 2026-11-13)
Database: MySQL 8.0 (local soccer_db, or Railway cloud `railway` database)

Pages (team plan):
  /           Dashboard (row counts for all 10 tables)
  /rankings   League ranking          (choose league - not hardcoded)
  /teams      Team roster             (choose team   - not hardcoded)
  /matches    Match schedule          (filter by league / status)
  /scorers    Top 10 scorers          (GROUP BY + aggregate)
  /queries    Complex queries demo    (3-4 table JOIN, GROUP BY/HAVING,
                                       nested IN, nested NOT EXISTS)
  /players    CRUD: add / edit / delete a player
  /matches/<id>/score  CRUD: update a match score and status

Configuration (environment variables, never hardcode the password):
  DB_HOST  default 127.0.0.1        Railway: roundhouse.proxy.rlwy.net
  DB_PORT  default 3306             Railway: 31020
  DB_USER  default root
  DB_PASSWORD  (required for MySQL) Railway: value of MYSQLPASSWORD variable
  DB_NAME  default soccer_db        Railway: railway

Offline demo fallback (only if MySQL is unreachable on demo day):
  DB_MODE=sqlite python3 app.py
  Seeds a local SQLite copy from foodies_iteration3_inserts.sql so the
  demo still runs. The graded database is MySQL; this is a safety net.
"""

import os
import sqlite3

from flask import Flask, redirect, render_template, request, url_for

app = Flask(__name__)

DB_MODE = os.environ.get("DB_MODE", "mysql").lower()
SQLITE_PATH = os.path.join(os.path.dirname(__file__), "demo_fallback.db")


# --------------------------------------------------------------------------
# Database layer: one query() helper for MySQL (primary) and SQLite (fallback)
# --------------------------------------------------------------------------
def get_mysql_connection():
    import mysql.connector  # imported lazily so SQLite mode needs no driver

    # Local run uses DB_* variables. On Railway, the MySQL service
    # provides MYSQLHOST / MYSQLPORT / MYSQLUSER / MYSQLPASSWORD /
    # MYSQLDATABASE, so the same code works in both places.
    return mysql.connector.connect(
        host=os.environ.get("DB_HOST") or os.environ.get("MYSQLHOST", "127.0.0.1"),
        port=int(os.environ.get("DB_PORT") or os.environ.get("MYSQLPORT", "3306")),
        user=os.environ.get("DB_USER") or os.environ.get("MYSQLUSER", "root"),
        password=os.environ.get("DB_PASSWORD") or os.environ.get("MYSQLPASSWORD", ""),
        database=os.environ.get("DB_NAME") or os.environ.get("MYSQLDATABASE", "soccer_db"),
    )


SQLITE_SCHEMA = """
CREATE TABLE University (university_id INTEGER PRIMARY KEY, university_name TEXT NOT NULL, city TEXT NOT NULL, state TEXT NOT NULL);
CREATE TABLE Coach (coach_id INTEGER PRIMARY KEY, university_id INT NOT NULL, first_name TEXT NOT NULL, last_name TEXT NOT NULL, email TEXT NOT NULL UNIQUE, certification_level TEXT);
CREATE TABLE Team (team_id INTEGER PRIMARY KEY, university_id INT NOT NULL, coach_id INT NOT NULL, team_name TEXT NOT NULL, division TEXT NOT NULL, gender TEXT NOT NULL);
CREATE TABLE Player (player_id INTEGER PRIMARY KEY, team_id INT NOT NULL, first_name TEXT NOT NULL, last_name TEXT NOT NULL, position TEXT, jersey_number INT, academic_year TEXT);
CREATE TABLE League (league_id INTEGER PRIMARY KEY, league_name TEXT NOT NULL, season TEXT NOT NULL, start_date TEXT NOT NULL, end_date TEXT NOT NULL);
CREATE TABLE Stadium (stadium_id INTEGER PRIMARY KEY, university_id INT NOT NULL, stadium_name TEXT NOT NULL, city TEXT NOT NULL, field_type TEXT NOT NULL, capacity INT NOT NULL);
CREATE TABLE Referee (referee_id INTEGER PRIMARY KEY, first_name TEXT NOT NULL, last_name TEXT NOT NULL, email TEXT NOT NULL UNIQUE, certification_level TEXT);
CREATE TABLE `Match` (match_id INTEGER PRIMARY KEY, league_id INT NOT NULL, home_team_id INT NOT NULL, away_team_id INT NOT NULL, stadium_id INT NOT NULL, referee_id INT NOT NULL, match_date TEXT NOT NULL, match_time TEXT NOT NULL, home_score INT, away_score INT, status TEXT NOT NULL DEFAULT 'Scheduled');
CREATE TABLE Ranking (league_id INT NOT NULL, team_id INT NOT NULL, wins INT NOT NULL DEFAULT 0, draws INT NOT NULL DEFAULT 0, losses INT NOT NULL DEFAULT 0, goals_for INT NOT NULL DEFAULT 0, goals_against INT NOT NULL DEFAULT 0, points INT GENERATED ALWAYS AS (wins*3+draws) STORED, PRIMARY KEY (league_id, team_id));
CREATE TABLE PlayerMatchStats (match_id INT NOT NULL, player_id INT NOT NULL, goals INT NOT NULL DEFAULT 0, assists INT NOT NULL DEFAULT 0, minutes_played INT NOT NULL DEFAULT 0, yellow_cards INT NOT NULL DEFAULT 0, red_cards INT NOT NULL DEFAULT 0, PRIMARY KEY (match_id, player_id));
"""


def get_sqlite_connection():
    fresh = not os.path.exists(SQLITE_PATH)
    conn = sqlite3.connect(SQLITE_PATH)
    conn.row_factory = sqlite3.Row
    if fresh:
        conn.executescript(SQLITE_SCHEMA)
        inserts = os.path.join(os.path.dirname(__file__),
                               "foodies_iteration3_inserts.sql")
        if os.path.exists(inserts):
            with open(inserts, encoding="utf-8") as f:
                # Remove SQL comments first: a ";" inside a comment would
                # otherwise split a statement in the wrong place.
                lines = []
                for ln in f.read().splitlines():
                    if "--" in ln:
                        ln = ln[:ln.index("--")]
                    lines.append(ln)
                for stmt in "\n".join(lines).split(";"):
                    stmt = stmt.strip()
                    if stmt.upper().startswith("INSERT"):
                        conn.execute(stmt)
        conn.commit()
    return conn


def query(sql, params=()):
    """Run a SELECT and return a list of dicts. %s placeholders (MySQL style)."""
    if DB_MODE == "sqlite":
        conn = get_sqlite_connection()
        try:
            cur = conn.execute(sql.replace("%s", "?"), params)
            return [dict(r) for r in cur.fetchall()]
        finally:
            conn.close()
    conn = get_mysql_connection()
    try:
        cur = conn.cursor(dictionary=True)
        cur.execute(sql, params)
        return cur.fetchall()
    finally:
        conn.close()


def execute(sql, params=()):
    """Run an INSERT / UPDATE / DELETE and commit. Returns last row id."""
    if DB_MODE == "sqlite":
        conn = get_sqlite_connection()
        try:
            cur = conn.execute(sql.replace("%s", "?"), params)
            conn.commit()
            return cur.lastrowid
        finally:
            conn.close()
    conn = get_mysql_connection()
    try:
        cur = conn.cursor()
        cur.execute(sql, params)
        conn.commit()
        return cur.lastrowid
    finally:
        conn.close()


TABLES = ["University", "Coach", "Team", "Player", "League", "Stadium",
          "Referee", "`Match`", "Ranking", "PlayerMatchStats"]


# --------------------------------------------------------------------------
# Pages
# --------------------------------------------------------------------------
@app.route("/")
def index():
    counts = []
    for t in TABLES:
        rows = query(f"SELECT COUNT(*) AS n FROM {t}")
        counts.append({"table": t.strip("`"), "n": rows[0]["n"]})
    return render_template("index.html", counts=counts, mode=DB_MODE)


@app.route("/rankings")
def rankings():
    # Leagues that actually have Ranking rows first, so the default
    # selection is never an empty standings table.
    leagues = query("""
        SELECT l.league_id, l.league_name, l.season,
               COUNT(r.team_id) AS ranked_teams
        FROM League l
        LEFT JOIN Ranking r ON r.league_id = l.league_id
        GROUP BY l.league_id, l.league_name, l.season
        HAVING COUNT(r.team_id) > 0
        ORDER BY ranked_teams DESC, l.league_name, l.season
    """)
    league_id = request.args.get("league_id", type=int)
    if league_id is None and leagues:
        league_id = leagues[0]["league_id"]
    sql = """
        SELECT r.team_id, t.team_name, u.university_name,
               r.wins, r.draws, r.losses, r.goals_for, r.goals_against,
               (CAST(r.goals_for AS SIGNED) - CAST(r.goals_against AS SIGNED)) AS goal_diff, r.points
        FROM Ranking r
        JOIN Team t       ON r.team_id = t.team_id
        JOIN University u ON t.university_id = u.university_id
        WHERE r.league_id = %s
        ORDER BY r.points DESC, goal_diff DESC, r.goals_for DESC
    """
    rows = query(sql, (league_id,)) if league_id else []
    return render_template("rankings.html", leagues=leagues,
                           league_id=league_id, rows=rows, sql=sql.strip())


@app.route("/teams")
def teams():
    all_teams = query("""
        SELECT t.team_id, t.team_name, u.university_name,
               c.first_name AS coach_first, c.last_name AS coach_last
        FROM Team t
        JOIN University u ON t.university_id = u.university_id
        JOIN Coach c      ON t.coach_id = c.coach_id
        ORDER BY u.university_name, t.team_name
    """)
    team_id = request.args.get("team_id", type=int)
    if team_id is None and all_teams:
        team_id = all_teams[0]["team_id"]
    sql = """
        SELECT p.player_id, p.jersey_number, p.first_name, p.last_name,
               p.position, p.academic_year
        FROM Player p
        JOIN Team t ON p.team_id = t.team_id
        WHERE p.team_id = %s
        ORDER BY p.jersey_number
    """
    roster = query(sql, (team_id,)) if team_id else []
    selected = next((t for t in all_teams if t["team_id"] == team_id), None)
    return render_template("teams.html", teams=all_teams, team_id=team_id,
                           selected=selected, roster=roster, sql=sql.strip())


@app.route("/matches")
def matches():
    leagues = query("SELECT league_id, league_name, season FROM League "
                    "ORDER BY league_name, season")
    league_id = request.args.get("league_id", type=int)
    status = request.args.get("status", "")
    sql = """
        SELECT m.match_id, m.match_date, m.match_time, m.status,
               ht.team_name AS home_team, at.team_name AS away_team,
               m.home_score, m.away_score,
               s.stadium_name, s.city,
               CONCAT(r.first_name, ' ', r.last_name) AS referee
        FROM `Match` m
        JOIN Team ht    ON m.home_team_id = ht.team_id
        JOIN Team at    ON m.away_team_id = at.team_id
        JOIN Stadium s  ON m.stadium_id = s.stadium_id
        JOIN Referee r  ON m.referee_id = r.referee_id
        WHERE (%s IS NULL OR m.league_id = %s)
          AND (%s = '' OR m.status = %s)
        ORDER BY m.match_date, m.match_time
    """
    if DB_MODE == "sqlite":  # SQLite has no CONCAT
        sql = sql.replace("CONCAT(r.first_name, ' ', r.last_name)",
                          "(r.first_name || ' ' || r.last_name)")
    rows = query(sql, (league_id, league_id, status, status))
    return render_template("matches.html", leagues=leagues,
                           league_id=league_id, status=status, rows=rows,
                           sql=sql.strip())


@app.route("/scorers")
def scorers():
    # How many scorers to show is chosen by the user, not hardcoded.
    try:
        limit = int(request.args.get("limit", 10))
    except ValueError:
        limit = 10
    if limit not in (5, 10, 20, 50):
        limit = 10
    sql = """
        SELECT p.player_id, p.first_name, p.last_name, t.team_name,
               SUM(pms.goals)   AS total_goals,
               SUM(pms.assists) AS total_assists,
               COUNT(*)         AS matches_played
        FROM PlayerMatchStats pms
        JOIN Player p ON pms.player_id = p.player_id
        JOIN Team t   ON p.team_id = t.team_id
        GROUP BY p.player_id, p.first_name, p.last_name, t.team_name
        ORDER BY total_goals DESC, total_assists DESC
        LIMIT %s
    """
    rows = query(sql, (limit,))
    return render_template("scorers.html", rows=rows, sql=sql.strip(),
                           limit=limit)


# --------------------------------------------------------------------------
# Complex queries demo page (Iteration 4 requirement: 4-5 complex queries)
# --------------------------------------------------------------------------
COMPLEX_QUERIES = [
    {
        "id": "q1",
        "title": "Q1. Completed match details (5-table JOIN)",
        "purpose": "Manager/fan scenario: for every completed match show both "
                   "teams, the stadium and the referee. Joins Match, Team "
                   "(twice), Stadium and Referee.",
        "sql": """
            SELECT m.match_date, ht.team_name AS home_team,
                   at.team_name AS away_team, m.home_score, m.away_score,
                   s.stadium_name, r.last_name AS referee
            FROM `Match` m
            JOIN Team ht   ON m.home_team_id = ht.team_id
            JOIN Team at   ON m.away_team_id = at.team_id
            JOIN Stadium s ON m.stadium_id = s.stadium_id
            JOIN Referee r ON m.referee_id = r.referee_id
            WHERE m.status = %s
            ORDER BY m.match_date
        """,
    },
    {
        "id": "q2",
        "title": "Q2. Goals per team (JOIN + GROUP BY + aggregate)",
        "purpose": "Coach scenario: total goals produced by each "
                   "team's players, best attacking team first.",
        "sql": """
            SELECT t.team_name,
                   SUM(pms.goals) AS team_goals
            FROM Team t
            JOIN Player p           ON p.team_id = t.team_id
            JOIN PlayerMatchStats pms ON pms.player_id = p.player_id
            GROUP BY t.team_id, t.team_name
            ORDER BY team_goals DESC
        """,
    },
    {
        "id": "q3",
        "title": "Q3. Players who scored in a completed match (nested IN)",
        "purpose": "Fan scenario: list players who have at least one goal in "
                   "a completed match, using a nested IN subquery.",
        "sql": """
            SELECT p.first_name, p.last_name, t.team_name
            FROM Player p
            JOIN Team t ON p.team_id = t.team_id
            WHERE p.player_id IN (
                SELECT pms.player_id
                FROM PlayerMatchStats pms
                JOIN `Match` m ON pms.match_id = m.match_id
                WHERE pms.goals >= %s AND m.status = 'Completed'
            )
            ORDER BY t.team_name, p.last_name
        """,
    },
    {
        "id": "q4",
        "title": "Q4. Universities with no team (nested NOT EXISTS)",
        "purpose": "Admin scenario: find universities that are registered but "
                   "field no team yet (partial participation in 'has').",
        "sql": """
            SELECT u.university_name, u.city, u.state
            FROM University u
            WHERE NOT EXISTS (
                SELECT *
                FROM Team t
                WHERE t.university_id = u.university_id
            )
            ORDER BY u.university_name
        """,
    },
    {
        "id": "q5",
        "title": "Q5. Coaches of more than one team (GROUP BY + HAVING)",
        "purpose": "Admin scenario: coaches responsible for multiple teams, "
                   "with their university. Uses GROUP BY with HAVING.",
        "sql": """
            SELECT c.first_name, c.last_name, u.university_name,
                   COUNT(t.team_id) AS team_count
            FROM Coach c
            JOIN University u ON c.university_id = u.university_id
            JOIN Team t       ON t.coach_id = c.coach_id
            GROUP BY c.coach_id, c.first_name, c.last_name, u.university_name
            HAVING COUNT(t.team_id) > 1
            ORDER BY team_count DESC
        """,
    },
]


@app.route("/queries")
def queries():
    # Search values are chosen by the user, never hardcoded:
    # Q1 match status and Q3 minimum goals come from the form.
    status = request.args.get("status", "Completed")
    min_goals = request.args.get("min_goals", 1, type=int)
    params = {"q1": (status,), "q3": (min_goals,)}
    results = []
    for q in COMPLEX_QUERIES:
        rows = query(q["sql"], params.get(q["id"], ()))
        results.append({**q, "rows": rows,
                        "cols": list(rows[0].keys()) if rows else []})
    return render_template("queries.html", results=results,
                           status=status, min_goals=min_goals)


# --------------------------------------------------------------------------
# CRUD: players (create / update / delete) and match score update
# --------------------------------------------------------------------------
@app.route("/players")
def players():
    all_teams = query("SELECT team_id, team_name FROM Team ORDER BY team_name")
    team_id = request.args.get("team_id", type=int)
    sql = """
        SELECT p.player_id, p.team_id, t.team_name, p.jersey_number,
               p.first_name, p.last_name, p.position, p.academic_year
        FROM Player p JOIN Team t ON p.team_id = t.team_id
        WHERE (%s IS NULL OR p.team_id = %s)
        ORDER BY t.team_name, p.jersey_number
    """
    rows = query(sql, (team_id, team_id))
    return render_template("players.html", teams=all_teams, team_id=team_id,
                           rows=rows, sql=sql.strip())


@app.route("/players/add", methods=["POST"])
def player_add():
    execute(
        "INSERT INTO Player (team_id, first_name, last_name, position, "
        "jersey_number, academic_year) VALUES (%s, %s, %s, %s, %s, %s)",
        (request.form["team_id"], request.form["first_name"],
         request.form["last_name"], request.form.get("position") or None,
         request.form.get("jersey_number") or None,
         request.form.get("academic_year") or None),
    )
    return redirect(url_for("players", team_id=request.form["team_id"]))


@app.route("/players/<int:player_id>/edit", methods=["POST"])
def player_edit(player_id):
    execute(
        "UPDATE Player SET team_id=%s, first_name=%s, last_name=%s, "
        "position=%s, jersey_number=%s, academic_year=%s WHERE player_id=%s",
        (request.form["team_id"], request.form["first_name"],
         request.form["last_name"], request.form.get("position") or None,
         request.form.get("jersey_number") or None,
         request.form.get("academic_year") or None, player_id),
    )
    return redirect(url_for("players", team_id=request.form["team_id"]))


@app.route("/players/<int:player_id>/delete", methods=["POST"])
def player_delete(player_id):
    execute("DELETE FROM Player WHERE player_id=%s", (player_id,))
    return redirect(url_for("players"))


def apply_ranking_delta(league_id, home_id, away_id,
                        old_home, old_away, old_status,
                        new_home, new_away, new_status):
    """Adjust Ranking for only the two teams of one edited match.

    The stored Ranking table is the baseline; a full recalculation
    from Match would also change teams unrelated to this edit,
    because the sample Ranking data does not exactly match the
    sample match results. So subtract the old result and add the
    new result for these two teams only. Points are a generated
    column (wins*3 + draws) and update automatically.
    """
    def outcome(home_score, away_score, status):
        if status != "Completed" or home_score is None or away_score is None:
            return None
        if home_score > away_score:
            return (1, 0, 0, home_score, away_score), (0, 0, 1, away_score, home_score)
        if home_score < away_score:
            return (0, 0, 1, home_score, away_score), (1, 0, 0, away_score, home_score)
        return (0, 1, 0, home_score, away_score), (0, 1, 0, away_score, home_score)

    deltas = {home_id: [0, 0, 0, 0, 0], away_id: [0, 0, 0, 0, 0]}
    for sign, result in ((-1, outcome(old_home, old_away, old_status)),
                         (1, outcome(new_home, new_away, new_status))):
        if result is None:
            continue
        for tid, values in zip((home_id, away_id), result):
            for i, v in enumerate(values):
                deltas[tid][i] += sign * v

    for tid, (dw, dd, dl, dgf, dga) in deltas.items():
        if not any((dw, dd, dl, dgf, dga)):
            continue
        existing = query(
            "SELECT team_id FROM Ranking WHERE league_id=%s AND team_id=%s",
            (league_id, tid),
        )
        if existing:
            execute(
                "UPDATE Ranking SET wins=wins+%s, draws=draws+%s, "
                "losses=losses+%s, goals_for=goals_for+%s, "
                "goals_against=goals_against+%s "
                "WHERE league_id=%s AND team_id=%s",
                (dw, dd, dl, dgf, dga, league_id, tid),
            )
        else:
            execute(
                "INSERT INTO Ranking (league_id, team_id, wins, draws, "
                "losses, goals_for, goals_against) "
                "VALUES (%s, %s, %s, %s, %s, %s, %s)",
                (league_id, tid, max(dw, 0), max(dd, 0), max(dl, 0),
                 max(dgf, 0), max(dga, 0)),
            )


@app.route("/matches/<int:match_id>/score", methods=["POST"])
def match_score(match_id):
    before = query(
        "SELECT league_id, home_team_id, away_team_id, home_score, "
        "away_score, status FROM `Match` WHERE match_id=%s",
        (match_id,),
    )
    new_home = request.form.get("home_score") or None
    new_away = request.form.get("away_score") or None
    new_status = request.form["status"]
    execute(
        "UPDATE `Match` SET home_score=%s, away_score=%s, status=%s "
        "WHERE match_id=%s",
        (new_home, new_away, new_status, match_id),
    )
    if before:
        b = before[0]
        apply_ranking_delta(
            b["league_id"], b["home_team_id"], b["away_team_id"],
            b["home_score"], b["away_score"], b["status"],
            int(new_home) if new_home is not None else None,
            int(new_away) if new_away is not None else None,
            new_status,
        )
    return redirect(url_for("matches"))




# --------------------------------------------------------------------------
# CRUD: teams and matches (admin / manager scenarios for the demo)
# --------------------------------------------------------------------------
@app.route("/admin")
def admin():
    universities = query("SELECT university_id, university_name FROM University "
                         "ORDER BY university_name")
    coaches = query("SELECT coach_id, first_name, last_name FROM Coach "
                    "ORDER BY last_name, first_name")
    teams = query("""
        SELECT t.team_id, t.team_name, t.division, t.gender, t.coach_id,
               u.university_name,
               CONCAT(c.first_name, ' ', c.last_name) AS coach
        FROM Team t
        JOIN University u ON t.university_id = u.university_id
        JOIN Coach c      ON t.coach_id = c.coach_id
        ORDER BY u.university_name, t.team_name
    """.replace("CONCAT(c.first_name, ' ', c.last_name)",
                "(c.first_name || ' ' || c.last_name)")
        if DB_MODE == "sqlite" else """
        SELECT t.team_id, t.team_name, t.division, t.gender, t.coach_id,
               u.university_name,
               CONCAT(c.first_name, ' ', c.last_name) AS coach
        FROM Team t
        JOIN University u ON t.university_id = u.university_id
        JOIN Coach c      ON t.coach_id = c.coach_id
        ORDER BY u.university_name, t.team_name
    """)
    leagues = query("SELECT league_id, league_name, season FROM League "
                    "ORDER BY league_name, season")
    stadiums = query("SELECT stadium_id, stadium_name, city FROM Stadium "
                     "ORDER BY stadium_name")
    referees = query("SELECT referee_id, first_name, last_name FROM Referee "
                     "ORDER BY last_name, first_name")
    return render_template("admin.html", universities=universities,
                           coaches=coaches, teams=teams, leagues=leagues,
                           stadiums=stadiums, referees=referees)


@app.route("/teams/add", methods=["POST"])
def team_add():
    execute(
        "INSERT INTO Team (university_id, coach_id, team_name, division, "
        "gender) VALUES (%s, %s, %s, %s, %s)",
        (request.form["university_id"], request.form["coach_id"],
         request.form["team_name"], request.form["division"],
         request.form["gender"]),
    )
    return redirect(url_for("admin"))


@app.route("/teams/<int:team_id>/delete", methods=["POST"])
def team_delete(team_id):
    # FK ON DELETE RESTRICT: a team with players/matches cannot be
    # deleted until those rows are removed. That is the database
    # protecting referential integrity, shown live in the demo.
    try:
        execute("DELETE FROM Team WHERE team_id=%s", (team_id,))
    except Exception:
        pass
    return redirect(url_for("admin"))


@app.route("/teams/<int:team_id>/coach", methods=["POST"])
def team_coach_update(team_id):
    # Admin scenario: reassign a team's coach. Team.coach_id is a
    # foreign key to Coach, so only an existing coach can be chosen.
    execute("UPDATE Team SET coach_id=%s WHERE team_id=%s",
            (request.form["coach_id"], team_id))
    return redirect(url_for("admin"))


@app.route("/matches/add", methods=["POST"])
def match_add():
    if request.form["home_team_id"] == request.form["away_team_id"]:
        # home <> away cannot be a MySQL CHECK (Error 3823, FK column),
        # so the application enforces it here.
        return redirect(url_for("admin"))
    execute(
        "INSERT INTO `Match` (league_id, home_team_id, away_team_id, "
        "stadium_id, referee_id, match_date, match_time, status) "
        "VALUES (%s, %s, %s, %s, %s, %s, %s, 'Scheduled')",
        (request.form["league_id"], request.form["home_team_id"],
         request.form["away_team_id"], request.form["stadium_id"],
         request.form["referee_id"], request.form["match_date"],
         request.form["match_time"]),
    )
    rows = query("SELECT MAX(match_id) AS match_id FROM `Match`")
    return redirect(url_for("match_detail",
                            match_id=rows[0]["match_id"]))


@app.route("/matches/<int:match_id>/delete", methods=["POST"])
def match_delete(match_id):
    execute("DELETE FROM `Match` WHERE match_id=%s", (match_id,))
    return redirect(url_for("matches"))


# --------------------------------------------------------------------------
# CRUD: player match stats (who scored) - feeds Top Scorers
# --------------------------------------------------------------------------
@app.route("/stats")
def stats():
    matches = query("""
        SELECT m.match_id, m.match_date,
               ht.team_name AS home_team, at.team_name AS away_team,
               m.home_score, m.away_score, m.status
        FROM `Match` m
        JOIN Team ht ON m.home_team_id = ht.team_id
        JOIN Team at ON m.away_team_id = at.team_id
        ORDER BY m.match_date DESC, m.match_id DESC
    """)
    players = query("""
        SELECT p.player_id, p.first_name, p.last_name, t.team_name
        FROM Player p
        JOIN Team t ON p.team_id = t.team_id
        ORDER BY t.team_name, p.last_name, p.first_name
    """)
    rows = query("""
        SELECT pms.match_id, pms.player_id, p.first_name, p.last_name,
               t.team_name, pms.goals, pms.assists, pms.minutes_played,
               pms.yellow_cards, pms.red_cards
        FROM PlayerMatchStats pms
        JOIN Player p ON pms.player_id = p.player_id
        JOIN Team t   ON p.team_id = t.team_id
        ORDER BY pms.goals DESC, pms.assists DESC
        LIMIT 30
    """)
    return render_template("stats.html", matches=matches,
                           players=players, rows=rows)


@app.route("/stats/add", methods=["POST"])
def stats_add():
    match_id = int(request.form["match_id"])
    player_id = int(request.form["player_id"])
    goals = int(request.form.get("goals", 0))
    match = query(
        "SELECT league_id, home_team_id, away_team_id, home_score, "
        "away_score, status FROM `Match` WHERE match_id=%s", (match_id,))
    player = query("SELECT team_id FROM Player WHERE player_id=%s",
                   (player_id,))
    if not match or not player:
        return "Match or player not found.", 400
    m = match[0]
    team_id = player[0]["team_id"]
    if team_id not in (m["home_team_id"], m["away_team_id"]):
        # A player can only record stats in a match their team played.
        return ("That player is not on either team in this match. "
                "Choose a player from the home or away team."), 400
    before = query(
        "SELECT goals FROM PlayerMatchStats "
        "WHERE match_id=%s AND player_id=%s", (match_id, player_id))
    old_goals = before[0]["goals"] if before else 0
    values = (
        match_id, player_id, goals,
        request.form.get("assists", 0),
        request.form.get("minutes_played", 90),
        request.form.get("yellow_cards", 0),
        request.form.get("red_cards", 0),
    )
    if DB_MODE == "sqlite":
        execute(
            "INSERT INTO PlayerMatchStats (match_id, player_id, goals, "
            "assists, minutes_played, yellow_cards, red_cards) "
            "VALUES (%s, %s, %s, %s, %s, %s, %s) "
            "ON CONFLICT(match_id, player_id) DO UPDATE SET "
            "goals=excluded.goals, assists=excluded.assists, "
            "minutes_played=excluded.minutes_played, "
            "yellow_cards=excluded.yellow_cards, "
            "red_cards=excluded.red_cards",
            values,
        )
    else:
        execute(
            "INSERT INTO PlayerMatchStats (match_id, player_id, goals, "
            "assists, minutes_played, yellow_cards, red_cards) "
            "VALUES (%s, %s, %s, %s, %s, %s, %s) "
            "ON DUPLICATE KEY UPDATE goals=VALUES(goals), "
            "assists=VALUES(assists), "
            "minutes_played=VALUES(minutes_played), "
            "yellow_cards=VALUES(yellow_cards), "
            "red_cards=VALUES(red_cards)",
            values,
        )
    # Keep the match score consistent: only the change in this
    # player's goals is added to their team's score, and Ranking
    # is adjusted for the two teams. Existing sample data is not
    # recalculated, so unrelated rows never move.
    delta = goals - old_goals
    if delta and m["status"] == "Completed" \
            and m["home_score"] is not None and m["away_score"] is not None:
        new_home = m["home_score"] + (delta if team_id == m["home_team_id"] else 0)
        new_away = m["away_score"] + (delta if team_id == m["away_team_id"] else 0)
        execute(
            "UPDATE `Match` SET home_score=%s, away_score=%s "
            "WHERE match_id=%s", (new_home, new_away, match_id))
        apply_ranking_delta(
            m["league_id"], m["home_team_id"], m["away_team_id"],
            m["home_score"], m["away_score"], m["status"],
            new_home, new_away, m["status"])
    if request.form.get("return_to") == "match":
        return redirect(url_for("match_detail", match_id=match_id))
    return redirect(url_for("stats"))


@app.route("/stats/<int:match_id>/<int:player_id>/delete", methods=["POST"])
def stats_delete(match_id, player_id):
    before = query(
        "SELECT pms.goals, p.team_id, m.league_id, m.home_team_id, "
        "m.away_team_id, m.home_score, m.away_score, m.status "
        "FROM PlayerMatchStats pms "
        "JOIN Player p ON pms.player_id = p.player_id "
        "JOIN `Match` m ON pms.match_id = m.match_id "
        "WHERE pms.match_id=%s AND pms.player_id=%s",
        (match_id, player_id),
    )
    execute(
        "DELETE FROM PlayerMatchStats WHERE match_id=%s AND player_id=%s",
        (match_id, player_id),
    )
    if before:
        b = before[0]
        if b["goals"] and b["status"] == "Completed" \
                and b["home_score"] is not None and b["away_score"] is not None:
            new_home = b["home_score"] - (b["goals"] if b["team_id"] == b["home_team_id"] else 0)
            new_away = b["away_score"] - (b["goals"] if b["team_id"] == b["away_team_id"] else 0)
            execute(
                "UPDATE `Match` SET home_score=%s, away_score=%s "
                "WHERE match_id=%s", (new_home, new_away, match_id))
            apply_ranking_delta(
                b["league_id"], b["home_team_id"], b["away_team_id"],
                b["home_score"], b["away_score"], b["status"],
                new_home, new_away, b["status"])
    if request.form.get("return_to") == "match":
        return redirect(url_for("match_detail", match_id=match_id))
    return redirect(url_for("stats"))


@app.route("/matches/<int:match_id>")
def match_detail(match_id):
    """One match, edited in one place: score, status, and who
    scored / assisted. The player list only contains players from
    the two teams in this match."""
    rows = query("""
        SELECT m.match_id, m.league_id, m.home_team_id, m.away_team_id,
               m.match_date, m.match_time, m.home_score, m.away_score,
               m.status, ht.team_name AS home_team,
               at.team_name AS away_team, s.stadium_name,
               r.first_name AS ref_first, r.last_name AS ref_last,
               l.league_name, l.season
        FROM `Match` m
        JOIN Team ht   ON m.home_team_id = ht.team_id
        JOIN Team at   ON m.away_team_id = at.team_id
        JOIN Stadium s ON m.stadium_id = s.stadium_id
        JOIN Referee r ON m.referee_id = r.referee_id
        JOIN League l  ON m.league_id = l.league_id
        WHERE m.match_id = %s
    """, (match_id,))
    if not rows:
        return "Match not found.", 404
    m = rows[0]
    players = query("""
        SELECT p.player_id, p.first_name, p.last_name, t.team_name
        FROM Player p
        JOIN Team t ON p.team_id = t.team_id
        WHERE p.team_id IN (%s, %s)
        ORDER BY t.team_name, p.last_name, p.first_name
    """, (m["home_team_id"], m["away_team_id"]))
    stats_rows = query("""
        SELECT pms.player_id, p.first_name, p.last_name, t.team_name,
               pms.goals, pms.assists, pms.minutes_played,
               pms.yellow_cards, pms.red_cards
        FROM PlayerMatchStats pms
        JOIN Player p ON pms.player_id = p.player_id
        JOIN Team t   ON p.team_id = t.team_id
        WHERE pms.match_id = %s
        ORDER BY t.team_name, pms.goals DESC, p.last_name
    """, (match_id,))
    return render_template("match_detail.html", m=m, players=players,
                           stats_rows=stats_rows)


@app.route("/coaches/add", methods=["POST"])
def coach_add():
    # Admin scenario: register a new coach for a university.
    # Coach.email is UNIQUE, so a duplicate email is rejected by
    # the database.
    try:
        execute(
            "INSERT INTO Coach (university_id, first_name, last_name, "
            "email, certification_level) VALUES (%s, %s, %s, %s, %s)",
            (request.form["university_id"], request.form["first_name"],
             request.form["last_name"], request.form["email"],
             request.form.get("certification_level") or None),
        )
    except Exception:
        return ("Could not add coach. The email may already be "
                "registered."), 400
    return redirect(url_for("admin"))


if __name__ == "__main__":
    # Railway sets PORT; local runs default to 5000.
    app.run(host="0.0.0.0", port=int(os.environ.get("PORT", "5000")))
