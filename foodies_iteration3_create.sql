USE railway;

-- ---------- University ----------
CREATE TABLE University (
    university_id   INT AUTO_INCREMENT PRIMARY KEY,
    university_name VARCHAR(100) NOT NULL,
    city            VARCHAR(60)  NOT NULL,
    state           CHAR(2)      NOT NULL
);

-- ---------- Coach ----------
-- employs: University 1 --- N Coach (Coach has total participation)
CREATE TABLE Coach (
    coach_id            INT AUTO_INCREMENT PRIMARY KEY,
    university_id       INT          NOT NULL,
    first_name          VARCHAR(50)  NOT NULL,
    last_name           VARCHAR(50)  NOT NULL,
    email               VARCHAR(100) NOT NULL UNIQUE,
    certification_level VARCHAR(30),
    CONSTRAINT fk_coach_university
        FOREIGN KEY (university_id) REFERENCES University(university_id)
        ON UPDATE CASCADE ON DELETE RESTRICT
);

-- ---------- Team ----------
-- has:     University 1 --- N Team (Team total)
-- coaches: Coach 1 --- N Team      (Team total)
CREATE TABLE Team (
    team_id       INT AUTO_INCREMENT PRIMARY KEY,
    university_id INT         NOT NULL,
    coach_id      INT         NOT NULL,
    team_name     VARCHAR(80) NOT NULL,
    division      VARCHAR(20) NOT NULL,
    gender        ENUM('Men','Women') NOT NULL,
    CONSTRAINT fk_team_university
        FOREIGN KEY (university_id) REFERENCES University(university_id)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT fk_team_coach
        FOREIGN KEY (coach_id) REFERENCES Coach(coach_id)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    UNIQUE (university_id, team_name)
);

-- ---------- Player ----------
-- roster: Team 1 --- N Player (Player total)
CREATE TABLE Player (
    player_id     INT AUTO_INCREMENT PRIMARY KEY,
    team_id       INT         NOT NULL,
    first_name    VARCHAR(50) NOT NULL,
    last_name     VARCHAR(50) NOT NULL,
    position      VARCHAR(20),
    jersey_number TINYINT UNSIGNED,
    academic_year ENUM('Freshman','Sophomore','Junior','Senior','Graduate'),
    CONSTRAINT fk_player_team
        FOREIGN KEY (team_id) REFERENCES Team(team_id)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT chk_jersey CHECK (jersey_number IS NULL OR jersey_number BETWEEN 0 AND 99),
    UNIQUE (team_id, jersey_number)
);

-- ---------- League ----------
CREATE TABLE League (
    league_id   INT AUTO_INCREMENT PRIMARY KEY,
    league_name VARCHAR(100) NOT NULL,
    season      VARCHAR(20)  NOT NULL,
    start_date  DATE         NOT NULL,
    end_date    DATE         NOT NULL,
    CONSTRAINT chk_league_dates CHECK (end_date >= start_date),
    UNIQUE (league_name, season)
);

-- ---------- Stadium ----------
-- owns: University 1 --- N Stadium (Stadium total)
CREATE TABLE Stadium (
    stadium_id    INT AUTO_INCREMENT PRIMARY KEY,
    university_id INT          NOT NULL,
    stadium_name  VARCHAR(100) NOT NULL,
    city          VARCHAR(60)  NOT NULL,
    field_type    ENUM('Grass','Artificial Turf','Hybrid') NOT NULL,
    capacity      INT UNSIGNED NOT NULL,
    CONSTRAINT fk_stadium_university
        FOREIGN KEY (university_id) REFERENCES University(university_id)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT chk_capacity CHECK (capacity > 0)
);

-- ---------- Referee ----------
CREATE TABLE Referee (
    referee_id          INT AUTO_INCREMENT PRIMARY KEY,
    first_name          VARCHAR(50)  NOT NULL,
    last_name           VARCHAR(50)  NOT NULL,
    email               VARCHAR(100) NOT NULL UNIQUE,
    certification_level VARCHAR(30)
);

-- ---------- Match ----------
-- MATCH is a reserved word in MySQL, so it must be wrapped in backticks.
CREATE TABLE `Match` (
    match_id     INT AUTO_INCREMENT PRIMARY KEY,
    league_id    INT  NOT NULL,
    home_team_id INT  NOT NULL,
    away_team_id INT  NOT NULL,
    stadium_id   INT  NOT NULL,
    referee_id   INT  NOT NULL,
    match_date   DATE NOT NULL,
    match_time   TIME NOT NULL,
    home_score   TINYINT UNSIGNED,
    away_score   TINYINT UNSIGNED,
    status       ENUM('Scheduled','In Progress','Completed','Postponed','Cancelled')
                 NOT NULL DEFAULT 'Scheduled',
    CONSTRAINT fk_match_league
        FOREIGN KEY (league_id)    REFERENCES League(league_id)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT fk_match_home
        FOREIGN KEY (home_team_id) REFERENCES Team(team_id)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT fk_match_away
        FOREIGN KEY (away_team_id) REFERENCES Team(team_id)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT fk_match_stadium
        FOREIGN KEY (stadium_id)   REFERENCES Stadium(stadium_id)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT fk_match_referee
        FOREIGN KEY (referee_id)   REFERENCES Referee(referee_id)
        ON UPDATE CASCADE ON DELETE RESTRICT
    -- NOTE: CHECK (home_team_id <> away_team_id) was removed.
    -- MySQL Error 3823: a column used in a FOREIGN KEY cannot be used in a CHECK constraint.
    -- This rule is enforced in the application instead: home and away teams must be different.
);

-- ---------- Ranking (League M --- N Team, "ranks_in") ----------
CREATE TABLE Ranking (
    league_id     INT NOT NULL,
    team_id       INT NOT NULL,
    wins          INT UNSIGNED NOT NULL DEFAULT 0,
    draws         INT UNSIGNED NOT NULL DEFAULT 0,
    losses        INT UNSIGNED NOT NULL DEFAULT 0,
    goals_for     INT UNSIGNED NOT NULL DEFAULT 0,
    goals_against INT UNSIGNED NOT NULL DEFAULT 0,
    -- win = 3 points, draw = 1 point (computed automatically)
    points        INT UNSIGNED GENERATED ALWAYS AS (wins * 3 + draws) STORED,
    PRIMARY KEY (league_id, team_id),
    CONSTRAINT fk_ranking_league
        FOREIGN KEY (league_id) REFERENCES League(league_id)
        ON UPDATE CASCADE ON DELETE CASCADE,
    CONSTRAINT fk_ranking_team
        FOREIGN KEY (team_id)   REFERENCES Team(team_id)
        ON UPDATE CASCADE ON DELETE CASCADE
);

-- ---------- PlayerMatchStats (Player M --- N Match, "performs") ----------
CREATE TABLE PlayerMatchStats (
    match_id       INT NOT NULL,
    player_id      INT NOT NULL,
    goals          TINYINT UNSIGNED NOT NULL DEFAULT 0,
    assists        TINYINT UNSIGNED NOT NULL DEFAULT 0,
    minutes_played TINYINT UNSIGNED NOT NULL DEFAULT 0,
    yellow_cards   TINYINT UNSIGNED NOT NULL DEFAULT 0,
    red_cards      TINYINT UNSIGNED NOT NULL DEFAULT 0,
    PRIMARY KEY (match_id, player_id),
    CONSTRAINT fk_pms_match
        FOREIGN KEY (match_id)  REFERENCES `Match`(match_id)
        ON UPDATE CASCADE ON DELETE CASCADE,
    CONSTRAINT fk_pms_player
        FOREIGN KEY (player_id) REFERENCES Player(player_id)
        ON UPDATE CASCADE ON DELETE CASCADE,
    CONSTRAINT chk_minutes CHECK (minutes_played <= 130),
    CONSTRAINT chk_yellow  CHECK (yellow_cards <= 2),
    CONSTRAINT chk_red     CHECK (red_cards <= 1)
);
