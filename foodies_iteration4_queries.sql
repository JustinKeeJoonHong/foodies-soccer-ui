-- =====================================================================
-- Foodies - University Soccer League Management System
-- CSS 475 Iteration 4 - SQL queries used by the UI (fully commented)
-- DBMS: MySQL 8.0. Database: soccer_db (local) / railway (Railway cloud)
-- Every query below is implemented and accessible through the Flask UI.
-- Search values (league, team, status) are chosen by the user in the UI
-- and passed as parameters; nothing is hardcoded.
-- =====================================================================

-- ---------------------------------------------------------------------
-- SIMPLE QUERIES (2-3 tables, ORDER BY / GROUP BY)
-- ---------------------------------------------------------------------

-- S1. League ranking for a league chosen by the user.
-- Purpose: fan scenario - standings table with points (win=3, draw=1).
-- UI page: /rankings   Parameter: league_id from dropdown
SELECT r.team_id, t.team_name, u.university_name,
       r.wins, r.draws, r.losses, r.goals_for, r.goals_against,
       (CAST(r.goals_for AS SIGNED) - CAST(r.goals_against AS SIGNED)) AS goal_diff, r.points
FROM Ranking r
JOIN Team t       ON r.team_id = t.team_id
JOIN University u ON t.university_id = u.university_id
WHERE r.league_id = 1              -- UI passes the chosen league_id
ORDER BY r.points DESC, goal_diff DESC, r.goals_for DESC;

-- S2. Roster of a team chosen by the user.
-- Purpose: coach/fan scenario - who plays for this team.
-- UI page: /teams   Parameter: team_id from dropdown
SELECT p.player_id, p.jersey_number, p.first_name, p.last_name,
       p.position, p.academic_year
FROM Player p
JOIN Team t ON p.team_id = t.team_id
WHERE p.team_id = 1                -- UI passes the chosen team_id
ORDER BY p.jersey_number;

-- S3. Top 10 scorers (GROUP BY with aggregate SUM).
-- Purpose: fan scenario - best goal scorers across all matches.
-- UI page: /scorers
SELECT p.player_id, p.first_name, p.last_name, t.team_name,
       SUM(pms.goals)   AS total_goals,
       SUM(pms.assists) AS total_assists,
       COUNT(*)         AS matches_played
FROM PlayerMatchStats pms
JOIN Player p ON pms.player_id = p.player_id
JOIN Team t   ON p.team_id = t.team_id
GROUP BY p.player_id, p.first_name, p.last_name, t.team_name
ORDER BY total_goals DESC, total_assists DESC
LIMIT 10;

-- ---------------------------------------------------------------------
-- COMPLEX QUERIES (3-4+ table JOIN, GROUP BY + aggregate, nested)
-- ---------------------------------------------------------------------

-- C1. Completed match details (5-table JOIN: Match, Team x2, Stadium,
--     Referee).
-- Purpose: manager/fan scenario - full information for finished games.
-- UI page: /queries (Q1), also /matches with status filter
SELECT m.match_date, ht.team_name AS home_team,
       at.team_name AS away_team, m.home_score, m.away_score,
       s.stadium_name, r.last_name AS referee
FROM `Match` m
JOIN Team ht   ON m.home_team_id = ht.team_id
JOIN Team at   ON m.away_team_id = at.team_id
JOIN Stadium s ON m.stadium_id = s.stadium_id
JOIN Referee r ON m.referee_id = r.referee_id
WHERE m.status = 'Completed'
ORDER BY m.match_date;

-- C2. Goals per team (JOIN + GROUP BY + aggregate).
-- Purpose: coach scenario - which team's players produce the most goals.
-- UI page: /queries (Q2)
SELECT t.team_name, COUNT(DISTINCT p.player_id) AS players,
       SUM(pms.goals) AS team_goals,
       SUM(pms.assists) AS team_assists
FROM Team t
JOIN Player p             ON p.team_id = t.team_id
JOIN PlayerMatchStats pms ON pms.player_id = p.player_id
GROUP BY t.team_id, t.team_name
ORDER BY team_goals DESC;

-- C3. Players who scored in a completed match (nested IN subquery).
-- Purpose: fan scenario - proven scorers in finished games only.
-- UI page: /queries (Q3)
SELECT p.first_name, p.last_name, t.team_name
FROM Player p
JOIN Team t ON p.team_id = t.team_id
WHERE p.player_id IN (
    SELECT pms.player_id
    FROM PlayerMatchStats pms
    JOIN `Match` m ON pms.match_id = m.match_id
    WHERE pms.goals > 0 AND m.status = 'Completed'
)
ORDER BY t.team_name, p.last_name;

-- C4. Universities with no team (nested NOT EXISTS subquery).
-- Purpose: admin scenario - registered universities that field no team
--          yet (partial participation of University in "has").
-- UI page: /queries (Q4)
SELECT u.university_name, u.city, u.state
FROM University u
WHERE NOT EXISTS (
    SELECT *
    FROM Team t
    WHERE t.university_id = u.university_id
)
ORDER BY u.university_name;

-- C5. Coaches of more than one team (GROUP BY + HAVING).
-- Purpose: admin scenario - workload check for coaches.
-- UI page: /queries (Q5)
SELECT c.first_name, c.last_name, u.university_name,
       COUNT(t.team_id) AS team_count
FROM Coach c
JOIN University u ON c.university_id = u.university_id
JOIN Team t       ON t.coach_id = c.coach_id
GROUP BY c.coach_id, c.first_name, c.last_name, u.university_name
HAVING COUNT(t.team_id) > 1
ORDER BY team_count DESC;

-- ---------------------------------------------------------------------
-- CRUD QUERIES (Create / Read / Update / Delete through the UI)
-- ---------------------------------------------------------------------

-- CREATE: add a player. UI page: /players (Add player form)
INSERT INTO Player (team_id, first_name, last_name, position,
                    jersey_number, academic_year)
VALUES (1, 'Test', 'Player', 'Forward', 77, 'Junior');

-- READ: list players, optionally filtered by team. UI page: /players
SELECT p.player_id, p.team_id, t.team_name, p.jersey_number,
       p.first_name, p.last_name, p.position, p.academic_year
FROM Player p
JOIN Team t ON p.team_id = t.team_id
ORDER BY t.team_name, p.jersey_number;

-- UPDATE: edit a player. UI page: /players (Edit form per row)
UPDATE Player
SET team_id = 1, first_name = 'Test', last_name = 'Player',
    position = 'Midfielder', jersey_number = 78, academic_year = 'Senior'
WHERE player_id = 29;              -- UI passes the edited player_id

-- UPDATE: record a match result. UI page: /matches (score form per row)
UPDATE `Match`
SET home_score = 2, away_score = 1, status = 'Completed'
WHERE match_id = 1;                -- UI passes the edited match_id

-- DELETE: remove a player. UI page: /players (Delete button per row)
DELETE FROM Player WHERE player_id = 29;
