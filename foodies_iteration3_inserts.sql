USE railway;
-- ---------- University (20) ----------
-- Edge cases: apostrophe (19), '&' and en dash (20),
--             universities 17-20 have NO teams (partial participation in "has")
INSERT INTO University (university_name, city, state) VALUES
('University of Washington',           'Seattle',         'WA'),  -- 1
('Seattle University',                 'Seattle',         'WA'),  -- 2
('Washington State University',        'Pullman',         'WA'),  -- 3
('Gonzaga University',                 'Spokane',         'WA'),  -- 4
('University of Oregon',               'Eugene',          'OR'),  -- 5
('Oregon State University',            'Corvallis',       'OR'),  -- 6
('University of Portland',             'Portland',        'OR'),  -- 7
('Stanford University',                'Stanford',        'CA'),  -- 8
('UC Berkeley',                        'Berkeley',        'CA'),  -- 9
('UCLA',                               'Los Angeles',     'CA'),  -- 10
('University of Southern California',   'Los Angeles',     'CA'),  -- 11
('San Diego State University',         'San Diego',       'CA'),  -- 12
('University of Utah',                 'Salt Lake City',  'UT'),  -- 13
('Boise State University',             'Boise',           'ID'),  -- 14
('University of Colorado Boulder',     'Boulder',         'CO'),  -- 15
('University of Arizona',              'Tucson',          'AZ'),  -- 16
('Western Washington University',      'Bellingham',      'WA'),  -- 17 (no team)
('Central Washington University',      'Ellensburg',      'WA'),  -- 18 (no team)
('Saint Martin''s University',         'Lacey',           'WA'),  -- 19 (apostrophe, no team)
('Texas A&M University–Corpus Christi','Corpus Christi',  'TX');  -- 20 (special chars, no team)

-- ---------- Coach (20) ----------
-- 1-16 women's coaches, 17-19 men's coaches
-- Edge cases: NULL certification (13), apostrophe (4), accents (17), hyphen (18),
--   coach 4 coaches TWO teams (see Team 4 and 20),
--   coach 20 coaches NO team (partial participation in "coaches")
INSERT INTO Coach (university_id, first_name, last_name, email, certification_level) VALUES
(1,  'Jamie',   'Carter',      'jcarter@uw.edu',            'USSF A'),    -- 1
(2,  'Alex',    'Nguyen',      'anguyen@seattleu.edu',      'USSF B'),    -- 2
(3,  'Taylor',  'Brooks',      'tbrooks@wsu.edu',           'USSF A'),    -- 3
(4,  'Morgan',  'O''Brien',    'mobrien@gonzaga.edu',       'UEFA A'),    -- 4
(5,  'Casey',   'Rivera',      'crivera@uoregon.edu',       'USSF A'),    -- 5
(6,  'Jordan',  'Lee',         'jlee@oregonstate.edu',      'USSF B'),    -- 6
(7,  'Riley',   'Thompson',    'rthompson@up.edu',          'USSF A'),    -- 7
(8,  'Avery',   'Chen',        'achen@stanford.edu',        'USSF Pro'),  -- 8
(9,  'Quinn',   'Davis',       'qdavis@berkeley.edu',       'USSF A'),    -- 9
(10, 'Sydney',  'Hall',        'shall@ucla.edu',            'USSF Pro'),  -- 10
(11, 'Drew',    'Martinez',    'dmartinez@usc.edu',         'USSF A'),    -- 11
(12, 'Parker',  'Young',       'pyoung@sdsu.edu',           'USSF B'),    -- 12
(13, 'Reese',   'Walker',      'rwalker@utah.edu',          NULL),        -- 13 (NULL cert)
(14, 'Skyler',  'Adams',       'sadams@boisestate.edu',     'USSF C'),    -- 14
(15, 'Emerson', 'Clark',       'eclark@colorado.edu',       'USSF B'),    -- 15
(16, 'Rowan',   'Lewis',       'rlewis@arizona.edu',        'USSF A'),    -- 16
(1,  'José',    'Álvarez',     'jalvarez@uw.edu',           'USSF B'),    -- 17 (accents)
(2,  'Chris',   'Smith-Jones', 'csmithjones@seattleu.edu',  'USSF A'),    -- 18 (hyphen)
(3,  'Pat',     'Murphy',      'pmurphy@wsu.edu',           'USSF C'),    -- 19
(5,  'Dana',    'Whitfield',   'dwhitfield@uoregon.edu',    'USSF B');    -- 20 (no team)

-- ---------- Team (20) ----------
-- Edge cases: team 14 is D2; team 20 shares coach 4 with team 4 (one coach, two teams);
--   universities 1-4 field both a Women's and a Men's team
INSERT INTO Team (university_id, coach_id, team_name, division, gender) VALUES
(1,  1,  'Huskies Women',      'D1', 'Women'),  -- 1
(2,  2,  'Redhawks Women',     'D1', 'Women'),  -- 2
(3,  3,  'Cougars Women',      'D1', 'Women'),  -- 3
(4,  4,  'Bulldogs Women',     'D1', 'Women'),  -- 4
(5,  5,  'Ducks Women',        'D1', 'Women'),  -- 5
(6,  6,  'Beavers Women',      'D1', 'Women'),  -- 6
(7,  7,  'Pilots Women',       'D1', 'Women'),  -- 7
(8,  8,  'Cardinal Women',     'D1', 'Women'),  -- 8
(9,  9,  'Golden Bears Women', 'D1', 'Women'),  -- 9
(10, 10, 'Bruins Women',       'D1', 'Women'),  -- 10
(11, 11, 'Trojans Women',      'D1', 'Women'),  -- 11
(12, 12, 'Aztecs Women',       'D1', 'Women'),  -- 12
(13, 13, 'Utes Women',         'D1', 'Women'),  -- 13
(14, 14, 'Broncos Women',      'D2', 'Women'),  -- 14 (D2)
(15, 15, 'Buffaloes Women',    'D1', 'Women'),  -- 15
(16, 16, 'Wildcats Women',     'D1', 'Women'),  -- 16
(1,  17, 'Huskies Men',        'D1', 'Men'),    -- 17
(2,  18, 'Redhawks Men',       'D1', 'Men'),    -- 18
(3,  19, 'Cougars Men',        'D1', 'Men'),    -- 19
(4,  4,  'Bulldogs Men',       'D1', 'Men');    -- 20 (coach 4 coaches two teams)

-- ---------- Player (28) ----------
-- Edge cases: jersey 0 (18) and 99 (19), NULL position/jersey/year (27),
--   apostrophe (9), accents + hyphen (16), duplicate full name on different teams (1 & 28),
--   same jersey number on different teams, teams 14-16 and 17-20 men's depth have few/no players
INSERT INTO Player (team_id, first_name, last_name, position, jersey_number, academic_year) VALUES
(1,  'Maya',       'Lopez',     'Forward',    9,    'Junior'),     -- 1
(1,  'Emma',       'Carlson',   'Midfielder', 8,    'Senior'),     -- 2
(1,  'Olivia',     'Reed',      'Defender',   4,    'Sophomore'),  -- 3
(1,  'Chloe',      'Park',      'Goalkeeper', 1,    'Freshman'),   -- 4
(2,  'Sofia',      'Ramirez',   'Forward',    11,   'Senior'),     -- 5
(2,  'Ava',        'Bennett',   'Midfielder', 6,    'Junior'),     -- 6
(3,  'Mia',        'Torres',    'Forward',    10,   'Junior'),     -- 7
(3,  'Lily',       'Nguyen',    'Defender',   3,    'Graduate'),   -- 8
(4,  'Grace',      'O''Neil',   'Goalkeeper', 1,    'Senior'),     -- 9
(4,  'Zoe',        'Hartman',   'Midfielder', 7,    'Freshman'),   -- 10
(5,  'Hannah',     'Kim',       'Forward',    9,    'Senior'),     -- 11
(5,  'Isabella',   'Rossi',     'Midfielder', 14,   'Sophomore'),  -- 12
(6,  'Ella',       'Johansson', 'Forward',    20,   'Junior'),     -- 13
(7,  'Abby',       'Larson',    'Defender',   5,    'Sophomore'),  -- 14
(8,  'Nina',       'Patel',     'Forward',    17,   'Graduate'),   -- 15
(8,  'María-Elena','García',    'Midfielder', 21,   'Senior'),     -- 16
(9,  'Jada',       'Williams',  'Forward',    10,   'Freshman'),   -- 17
(10, 'Riley',      'Chen',      'Forward',    0,    'Junior'),     -- 18 (jersey 0)
(10, 'Skylar',     'Moore',     'Forward',    99,   'Freshman'),   -- 19 (jersey 99)
(11, 'Brooke',     'Daniels',   'Defender',   2,    'Sophomore'),  -- 20
(12, 'Kayla',      'Brown',     'Forward',    13,   'Senior'),     -- 21
(17, 'Ethan',      'Walker',    'Forward',    9,    'Junior'),     -- 22
(17, 'Noah',       'Kim',       'Midfielder', 8,    'Senior'),     -- 23
(18, 'Liam',       'Foster',    'Forward',    10,   'Sophomore'),  -- 24
(19, 'Mason',      'Reyes',     'Midfielder', 7,    'Graduate'),   -- 25
(20, 'Lucas',      'Dubois',    'Defender',   4,    'Freshman'),   -- 26
(13, 'Jordan',     'Blake',     NULL,         NULL, NULL),         -- 27 (walk-on, NULLs)
(12, 'Maya',       'Lopez',     'Defender',   15,   'Junior');     -- 28 (same name as player 1)

-- ---------- Stadium (20) ----------
-- Edge cases: capacity of 1 (20), a university with 2 stadiums (1),
--   stadiums owned by universities with no teams (18, 19), a Pullman stadium owned by Univ 3 but
--   reused as a neutral site in a match, all three field types
INSERT INTO Stadium (university_id, stadium_name, city, field_type, capacity) VALUES
(1,  'Husky Soccer Stadium',  'Seattle',        'Artificial Turf', 4000),  -- 1
(2,  'Redhawk Field',         'Seattle',        'Grass',           2000),  -- 2
(3,  'Cougar Pitch',          'Pullman',        'Grass',           3000),  -- 3
(4,  'Bulldog Stadium',       'Spokane',        'Hybrid',          5000),  -- 4
(5,  'Duck Field',            'Eugene',         'Artificial Turf', 6000),  -- 5
(6,  'Beaver Park',           'Corvallis',      'Grass',           3500),  -- 6
(7,  'Pilot Pitch',           'Portland',       'Grass',           4500),  -- 7
(8,  'Cardinal Field',        'Stanford',       'Grass',           7000),  -- 8
(9,  'Golden Bear Field',     'Berkeley',       'Artificial Turf', 5500),  -- 9
(10, 'Bruin Stadium',         'Los Angeles',    'Hybrid',          10000), -- 10
(11, 'Trojan Park',           'Los Angeles',    'Grass',           8000),  -- 11
(12, 'Aztec Field',           'San Diego',      'Artificial Turf', 4200),  -- 12
(13, 'Ute Pitch',             'Salt Lake City', 'Artificial Turf', 4800),  -- 13
(14, 'Bronco Field',          'Boise',          'Artificial Turf', 3800),  -- 14
(15, 'Buffalo Field',         'Boulder',        'Grass',           5200),  -- 15
(16, 'Wildcat Stadium',       'Tucson',         'Hybrid',          6100),  -- 16
(1,  'Husky Practice Field',  'Seattle',        'Grass',           500),   -- 17 (2nd stadium for Univ 1)
(17, 'Viking Field',          'Bellingham',     'Artificial Turf', 2500),  -- 18 (univ has no team)
(18, 'Wildcat Complex',       'Ellensburg',     'Grass',           1800),  -- 19 (univ has no team)
(3,  'Pop-Up Pitch',          'Pullman',        'Grass',           1);     -- 20 (capacity boundary)

-- ---------- Referee (20) ----------
-- Edge cases: NULL certification (12), apostrophe (7), accents (10, 11),
--   referee 20 has NO matches (partial participation in "officiates")
INSERT INTO Referee (first_name, last_name, email, certification_level) VALUES
('Chris',   'Patel',     'cpatel@refs.org',     'Grade 7'),  -- 1
('Dana',    'Okafor',    'dokafor@refs.org',    'Grade 6'),  -- 2
('Elena',   'Petrov',    'epetrov@refs.org',    'Grade 5'),  -- 3
('Marcus',  'Johnson',   'mjohnson@refs.org',   'Grade 8'),  -- 4
('Linh',    'Tran',      'ltran@refs.org',      'Grade 7'),  -- 5
('Omar',    'Haddad',    'ohaddad@refs.org',    'Grade 6'),  -- 6
('Sarah',   'O''Connell','soconnell@refs.org',  'Grade 7'),  -- 7
('Kenji',   'Tanaka',    'ktanaka@refs.org',    'Grade 5'),  -- 8
('Priya',   'Singh',     'psingh@refs.org',     'Grade 8'),  -- 9
('Luis',    'Hernández', 'lhernandez@refs.org', 'Grade 6'),  -- 10
('Hannah',  'Müller',    'hmuller@refs.org',    'Grade 7'),  -- 11
('Tom',     'Baker',     'tbaker@refs.org',     NULL),       -- 12 (NULL cert)
('Aisha',   'Bello',     'abello@refs.org',     'Grade 4'),  -- 13
('Greg',    'Foster',    'gfoster@refs.org',    'Grade 8'),  -- 14
('Mei',     'Zhang',     'mzhang@refs.org',     'Grade 7'),  -- 15
('Victor',  'Ramos',     'vramos@refs.org',     'Grade 6'),  -- 16
('Nora',    'Lindqvist', 'nlindqvist@refs.org', 'Grade 5'),  -- 17
('Paul',    'Dubois',    'pdubois@refs.org',    'Grade 7'),  -- 18
('Rachel',  'Green',     'rgreen@refs.org',     'Grade 6'),  -- 19
('Sam',     'Whitaker',  'swhitaker@refs.org',  'Grade 7');  -- 20 (no matches)

-- ---------- League (20) ----------
-- Edge cases: single-day leagues (10, 17: start = end), same name in different seasons,
--   season label spanning two years ('2026-27'), future leagues with no matches (14, 15, 18),
--   leagues with no Ranking rows (3-20 except 1-2), apostrophes in names
INSERT INTO League (league_name, season, start_date, end_date) VALUES
('Pacific Collegiate Women''s League', '2026',    '2026-08-28', '2026-11-15'),  -- 1
('Pacific Collegiate Men''s League',   '2026',    '2026-08-28', '2026-11-15'),  -- 2
('Pacific Collegiate Women''s League', '2025',    '2025-08-29', '2025-11-14'),  -- 3
('Pacific Collegiate Men''s League',   '2025',    '2025-08-29', '2025-11-14'),  -- 4
('Pacific Collegiate Women''s League', '2024',    '2024-08-30', '2024-11-15'),  -- 5
('Pacific Collegiate Men''s League',   '2024',    '2024-08-30', '2024-11-15'),  -- 6
('Women''s Spring Showcase',           '2026',    '2026-03-07', '2026-04-25'),  -- 7
('Men''s Spring Showcase',             '2026',    '2026-03-07', '2026-04-25'),  -- 8
('Northwest Invitational Tournament',  '2026',    '2026-09-05', '2026-09-07'),  -- 9
('Northwest Invitational Tournament',  '2025',    '2025-09-06', '2025-09-06'),  -- 10 (one day)
('Mountain West Conference Women',     '2026',    '2026-08-27', '2026-11-08'),  -- 11
('Mountain West Conference Men',       '2026',    '2026-08-27', '2026-11-08'),  -- 12
('Pac Women''s Cup',                   '2026-27', '2026-12-01', '2027-04-30'),  -- 13 (upcoming)
('Pacific Collegiate Women''s League', '2027',    '2027-08-27', '2027-11-14'),  -- 14 (future, empty)
('Pacific Collegiate Men''s League',   '2027',    '2027-08-27', '2027-11-14'),  -- 15 (future, empty)
('Fall Friendly Series',               '2026',    '2026-08-15', '2026-08-22'),  -- 16
('Alumni Classic',                     '2026',    '2026-10-10', '2026-10-10'),  -- 17 (one day)
('Winter Indoor Showcase',             '2026-27', '2026-12-05', '2027-02-27'),  -- 18 (future, empty)
('Rookie Cup',                         '2026',    '2026-09-12', '2026-10-31'),  -- 19
('Cross-Border Challenge',             '2026',    '2026-10-01', '2026-10-30');  -- 20

-- ---------- Match (25) ----------
-- Columns: league, home, away, stadium, referee, date, time, home_score, away_score, status
-- Edge cases: 0-0 draw (2), 9-0 blowout (13), rematch with home/away reversed (6 & 7, 8 & 4),
--   Postponed / Cancelled with NULL scores (11, 12), In Progress with partial score (15),
--   Scheduled with NULL scores (22, 23), match time 00:00:00 (12) and 23:30:00 (15),
--   neutral-site match where neither team owns the stadium (25), same referee used many times,
--   historical match from an old season (24)
INSERT INTO `Match` (league_id, home_team_id, away_team_id, stadium_id, referee_id,
                     match_date, match_time, home_score, away_score, status) VALUES
-- League 1: Pacific Collegiate Women's League 2026
(1, 1,  2,  1,  1,  '2026-08-28', '18:00:00', 2,    1,    'Completed'),    -- 1
(1, 3,  4,  3,  2,  '2026-08-28', '19:30:00', 0,    0,    'Completed'),    -- 2  (0-0 draw)
(1, 5,  6,  5,  3,  '2026-08-30', '14:00:00', 3,    0,    'Completed'),    -- 3
(1, 7,  8,  7,  4,  '2026-08-30', '16:00:00', 1,    1,    'Completed'),    -- 4
(1, 2,  3,  2,  5,  '2026-09-04', '18:00:00', 2,    2,    'Completed'),    -- 5
(1, 4,  1,  4,  1,  '2026-09-04', '20:00:00', 0,    1,    'Completed'),    -- 6
(1, 6,  5,  6,  6,  '2026-09-06', '13:00:00', 1,    2,    'Completed'),    -- 7  (reverse of match 3)
(1, 8,  7,  8,  7,  '2026-09-06', '15:00:00', 4,    0,    'Completed'),    -- 8  (reverse of match 4)
(1, 1,  3,  17, 8,  '2026-09-11', '17:00:00', 3,    1,    'Completed'),    -- 9  (practice field)
(1, 5,  8,  5,  9,  '2026-09-11', '19:00:00', 1,    0,    'Completed'),    -- 10
(1, 2,  4,  2,  10, '2026-09-13', '12:00:00', NULL, NULL, 'Postponed'),    -- 11
(1, 7,  6,  7,  11, '2026-09-18', '00:00:00', NULL, NULL, 'Cancelled'),    -- 12 (midnight)
(1, 10, 9,  10, 12, '2026-09-20', '15:00:00', 9,    0,    'Completed'),    -- 13 (9-0)
(1, 11, 12, 11, 13, '2026-09-20', '17:00:00', 2,    3,    'Completed'),    -- 14
(1, 13, 14, 13, 19, '2026-11-14', '23:30:00', 1,    0,    'In Progress'),  -- 15
-- League 2: Pacific Collegiate Men's League 2026
(2, 17, 18, 1,  14, '2026-08-29', '18:00:00', 2,    0,    'Completed'),    -- 16
(2, 19, 20, 3,  15, '2026-08-29', '20:00:00', 1,    1,    'Completed'),    -- 17
(2, 20, 17, 4,  16, '2026-09-05', '18:00:00', 0,    3,    'Completed'),    -- 18
(2, 18, 19, 2,  17, '2026-09-05', '20:00:00', 1,    0,    'Completed'),    -- 19
(2, 17, 19, 17, 14, '2026-09-12', '18:00:00', 2,    2,    'Completed'),    -- 20
(2, 20, 18, 4,  18, '2026-09-12', '20:00:00', 0,    0,    'Completed'),    -- 21
-- Other leagues
(13, 1, 5,  1,  1,  '2026-12-05', '18:00:00', NULL, NULL, 'Scheduled'),    -- 22 (upcoming)
(13, 2, 6,  2,  2,  '2026-12-05', '20:00:00', NULL, NULL, 'Scheduled'),    -- 23 (upcoming)
(3,  1, 2,  1,  3,  '2025-08-29', '18:00:00', 3,    2,    'Completed'),    -- 24 (last season)
(9,  4, 8,  7,  18, '2026-09-05', '11:00:00', 2,    1,    'Completed');    -- 25 (neutral site: Pilot Pitch)

-- ---------- Ranking (20) ----------
-- Matches the Completed results above for leagues 1 and 2. "points" is generated (3*W + D).
-- Edge cases: all-zero rows (13-16), perfect record (1, 5, 10, 12),
--   teams 1 and 5 TIED on 9 points (tiebreak on goal difference: +4 vs +5),
--   one-sided goals (9 against, 9 for), draw-only teams (19, 20 have 2 draws each)
INSERT INTO Ranking (league_id, team_id, wins, draws, losses, goals_for, goals_against) VALUES
(1, 1,  3, 0, 0, 6, 2),
(1, 2,  0, 1, 1, 3, 4),
(1, 3,  0, 2, 1, 3, 5),
(1, 4,  0, 1, 1, 0, 1),
(1, 5,  3, 0, 0, 6, 1),
(1, 6,  0, 0, 2, 1, 5),
(1, 7,  0, 1, 1, 1, 5),
(1, 8,  1, 1, 1, 5, 2),
(1, 9,  0, 0, 1, 0, 9),
(1, 10, 1, 0, 0, 9, 0),
(1, 11, 0, 0, 1, 2, 3),
(1, 12, 1, 0, 0, 3, 2),
(1, 13, 0, 0, 0, 0, 0),
(1, 14, 0, 0, 0, 0, 0),
(1, 15, 0, 0, 0, 0, 0),
(1, 16, 0, 0, 0, 0, 0),
(2, 17, 2, 1, 0, 7, 2),
(2, 18, 1, 1, 1, 1, 2),
(2, 19, 0, 2, 1, 3, 4),
(2, 20, 0, 2, 1, 1, 4);

-- ---------- PlayerMatchStats (35) ----------
-- Columns: match, player, goals, assists, minutes, yellow, red
-- Edge cases: bench player with 0 minutes (match 2, player 10), two yellows + red (match 3, player 13),
--   straight red (match 18, player 26), hat-trick (match 8), 5-goal game (match 13),
--   extra-time 120 minutes (match 25, player 10), in-progress partial minutes (match 15),
--   goalkeeper with 0/0/90 line (match 25 shows none; players without a row = did not play)
INSERT INTO PlayerMatchStats (match_id, player_id, goals, assists, minutes_played, yellow_cards, red_cards) VALUES
(1,  1,  2, 0, 90,  0, 0),
(1,  2,  0, 1, 90,  0, 0),
(1,  5,  1, 0, 90,  1, 0),
(2,  7,  0, 0, 90,  0, 0),
(2,  10, 0, 0, 0,   0, 0),   -- unused substitute, 0 minutes
(3,  11, 2, 0, 90,  0, 0),
(3,  13, 0, 0, 67,  2, 1),   -- second yellow -> red
(4,  14, 1, 0, 90,  0, 0),
(4,  15, 1, 0, 90,  0, 0),
(5,  5,  2, 0, 90,  0, 0),
(5,  7,  1, 0, 90,  0, 0),
(5,  8,  1, 0, 90,  1, 0),
(6,  1,  1, 0, 90,  0, 0),
(8,  15, 3, 1, 90,  0, 0),   -- hat-trick
(8,  16, 1, 2, 90,  0, 0),
(9,  1,  2, 0, 90,  0, 0),
(9,  7,  1, 0, 90,  0, 0),
(13, 18, 5, 2, 90,  0, 0),   -- 5-goal game
(13, 19, 4, 3, 75,  0, 0),
(13, 17, 0, 0, 90,  1, 0),
(14, 20, 0, 0, 90,  1, 0),
(14, 21, 3, 0, 90,  0, 0),   -- hat-trick
(15, 27, 1, 0, 62,  0, 0),   -- in-progress match, partial minutes
(16, 22, 2, 0, 90,  0, 0),
(16, 23, 0, 2, 90,  0, 0),
(17, 25, 1, 0, 90,  0, 0),
(17, 26, 1, 0, 90,  0, 0),
(18, 22, 2, 0, 90,  0, 0),
(18, 23, 1, 1, 90,  1, 0),
(18, 26, 0, 0, 55,  0, 1),   -- straight red
(20, 22, 1, 0, 90,  0, 0),
(20, 25, 2, 0, 90,  1, 0),
(24, 1,  3, 0, 90,  0, 0),   -- previous season hat-trick
(25, 10, 2, 0, 120, 0, 0),   -- extra time
(25, 15, 1, 0, 90,  0, 0);