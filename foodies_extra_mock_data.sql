-- Foodies extra mock data (Iteration 4)
-- Generated with AI assistance, then checked against the schema:
-- every team is filled to an 11-player roster (192 new players),
-- jersey numbers are unique within each team, positions cover
-- goalkeeper/defenders/midfielders/forwards, and one
-- PlayerMatchStats row is added for new players whose team has
-- a completed match. Run this file ONCE on the Railway database
-- (database `railway`) or local soccer_db. Running it twice will
-- fail on the UNIQUE(team_id, jersey_number) constraint, which
-- protects the database from duplicate mock data.

INSERT INTO Player (team_id, first_name, last_name, position, jersey_number, academic_year) VALUES
(1, 'Ava', 'Brown', 'Defender', 2, 'Sophomore'),
(1, 'Mia', 'Hernandez', 'Midfielder', 3, 'Junior'),
(1, 'Sophia', 'Moore', 'Midfielder', 5, 'Senior'),
(1, 'Isabella', 'Harris', 'Midfielder', 6, 'Graduate'),
(1, 'Charlotte', 'Young', 'Forward', 7, 'Freshman'),
(1, 'Amelia', 'Hill', 'Forward', 10, 'Sophomore'),
(1, 'Harper', 'Rivera', 'Forward', 11, 'Junior'),
(2, 'Evelyn', 'Parker', 'Defender', 1, 'Junior'),
(2, 'Abigail', 'Morales', 'Defender', 2, 'Senior'),
(2, 'Ella', 'Cooper', 'Defender', 3, 'Graduate'),
(2, 'Scarlett', 'Kim', 'Midfielder', 4, 'Freshman'),
(2, 'Grace', 'Wood', 'Midfielder', 5, 'Sophomore'),
(2, 'Chloe', 'Price', 'Midfielder', 7, 'Junior'),
(2, 'Victoria', 'Ross', 'Forward', 8, 'Senior'),
(2, 'Riley', 'Sullivan', 'Forward', 9, 'Graduate'),
(2, 'Aria', 'Fisher', 'Forward', 10, 'Freshman'),
(3, 'Lily', 'Griffin', 'Defender', 1, 'Senior'),
(3, 'Aubrey', 'Herrera', 'Defender', 2, 'Graduate'),
(3, 'Zoey', 'Murray', 'Defender', 4, 'Freshman'),
(3, 'Penelope', 'Kennedy', 'Midfielder', 5, 'Sophomore'),
(3, 'Hannah', 'Webb', 'Midfielder', 6, 'Junior'),
(3, 'Layla', 'Snyder', 'Midfielder', 7, 'Senior'),
(3, 'Nora', 'Bowman', 'Forward', 8, 'Graduate'),
(3, 'Camila', 'Lucas', 'Forward', 9, 'Freshman'),
(3, 'Aurora', 'Delgado', 'Forward', 11, 'Sophomore'),
(4, 'Savannah', 'Hale', 'Defender', 2, 'Graduate'),
(4, 'Brooklyn', 'Alvarado', 'Defender', 3, 'Freshman'),
(4, 'Bella', 'Payne', 'Defender', 4, 'Sophomore'),
(4, 'Claire', 'Ray', 'Midfielder', 5, 'Junior'),
(4, 'Skylar', 'Cunningham', 'Midfielder', 6, 'Senior'),
(4, 'Lucy', 'Armstrong', 'Midfielder', 8, 'Graduate'),
(4, 'Paisley', 'Perkins', 'Forward', 9, 'Freshman'),
(4, 'Everly', 'Berry', 'Forward', 10, 'Sophomore'),
(4, 'Anna', 'Brown', 'Forward', 11, 'Junior'),
(5, 'Caroline', 'Wilson', 'Defender', 1, 'Freshman'),
(5, 'Nova', 'Lee', 'Defender', 2, 'Sophomore'),
(5, 'Emilia', 'Ramirez', 'Defender', 3, 'Junior'),
(5, 'Stella', 'Wright', 'Midfielder', 4, 'Senior'),
(5, 'Maya', 'Adams', 'Midfielder', 5, 'Graduate'),
(5, 'Valentina', 'Carter', 'Midfielder', 6, 'Freshman'),
(5, 'Isla', 'Parker', 'Forward', 7, 'Sophomore'),
(5, 'Elena', 'Morales', 'Forward', 8, 'Junior'),
(5, 'Sofia', 'Cooper', 'Forward', 10, 'Senior'),
(6, 'Aaliyah', 'Richardson', 'Defender', 1, 'Sophomore'),
(6, 'Cora', 'Gray', 'Defender', 2, 'Junior'),
(6, 'Ruby', 'Sanders', 'Defender', 3, 'Senior'),
(6, 'Eva', 'Powell', 'Defender', 4, 'Graduate'),
(6, 'Serenity', 'Butler', 'Midfielder', 5, 'Freshman'),
(6, 'Autumn', 'Romero', 'Midfielder', 6, 'Sophomore'),
(6, 'Adeline', 'Griffin', 'Midfielder', 7, 'Junior'),
(6, 'Hailey', 'Herrera', 'Forward', 8, 'Senior'),
(6, 'Gianna', 'Murray', 'Forward', 9, 'Graduate'),
(6, 'Valeria', 'Kennedy', 'Forward', 10, 'Freshman'),
(7, 'Isabel', 'Freeman', 'Defender', 1, 'Junior'),
(7, 'Eliana', 'Vargas', 'Defender', 2, 'Senior'),
(7, 'Quinn', 'Day', 'Defender', 3, 'Graduate'),
(7, 'Nevaeh', 'Banks', 'Defender', 4, 'Freshman'),
(7, 'Ivy', 'Rios', 'Midfielder', 6, 'Sophomore'),
(7, 'Sadie', 'Hale', 'Midfielder', 7, 'Junior'),
(7, 'Piper', 'Alvarado', 'Midfielder', 8, 'Senior'),
(7, 'Lydia', 'Payne', 'Forward', 9, 'Graduate'),
(7, 'Alexa', 'Ray', 'Forward', 10, 'Freshman'),
(7, 'Josephine', 'Cunningham', 'Forward', 11, 'Sophomore'),
(8, 'Emery', 'Greene', 'Defender', 1, 'Senior'),
(8, 'Julia', 'Gardner', 'Defender', 2, 'Graduate'),
(8, 'Delilah', 'Wagner', 'Defender', 3, 'Freshman'),
(8, 'Arianna', 'Miller', 'Midfielder', 4, 'Sophomore'),
(8, 'Vivian', 'Wilson', 'Midfielder', 5, 'Junior'),
(8, 'Kaylee', 'Lee', 'Midfielder', 6, 'Senior'),
(8, 'Sophie', 'Ramirez', 'Forward', 7, 'Graduate'),
(8, 'Brielle', 'Wright', 'Forward', 8, 'Freshman'),
(8, 'Madeline', 'Adams', 'Forward', 9, 'Sophomore'),
(9, 'Peyton', 'Phillips', 'Defender', 1, 'Graduate'),
(9, 'Rylee', 'Collins', 'Defender', 2, 'Freshman'),
(9, 'Clara', 'Rogers', 'Defender', 3, 'Sophomore'),
(9, 'Hadley', 'Reed', 'Defender', 4, 'Junior'),
(9, 'Melanie', 'Richardson', 'Midfielder', 5, 'Senior'),
(9, 'Mackenzie', 'Gray', 'Midfielder', 6, 'Graduate'),
(9, 'Reese', 'Sanders', 'Midfielder', 7, 'Freshman'),
(9, 'Alina', 'Powell', 'Forward', 8, 'Sophomore'),
(9, 'Rose', 'Butler', 'Forward', 9, 'Junior'),
(9, 'Liliana', 'Romero', 'Forward', 11, 'Senior'),
(10, 'Alyssa', 'West', 'Defender', 1, 'Freshman'),
(10, 'Cecilia', 'Tran', 'Defender', 2, 'Sophomore'),
(10, 'Eliza', 'Owens', 'Defender', 3, 'Junior'),
(10, 'Alana', 'Woods', 'Midfielder', 4, 'Senior'),
(10, 'Athena', 'Freeman', 'Midfielder', 5, 'Graduate'),
(10, 'Kinsley', 'Vargas', 'Midfielder', 6, 'Freshman'),
(10, 'Molly', 'Day', 'Forward', 7, 'Sophomore'),
(10, 'Jasmine', 'Banks', 'Forward', 8, 'Junior'),
(10, 'Lena', 'Rios', 'Forward', 9, 'Senior'),
(11, 'Margaret', 'Carpenter', 'Defender', 1, 'Sophomore'),
(11, 'Alaya', 'Hudson', 'Defender', 3, 'Junior'),
(11, 'Adalynn', 'Matthews', 'Defender', 4, 'Senior'),
(11, 'Arya', 'Carroll', 'Defender', 5, 'Graduate'),
(11, 'Norah', 'Andrews', 'Midfielder', 6, 'Freshman'),
(11, 'Khloe', 'Greene', 'Midfielder', 7, 'Sophomore'),
(11, 'Kayla', 'Gardner', 'Midfielder', 8, 'Junior'),
(11, 'Eden', 'Wagner', 'Forward', 9, 'Senior'),
(11, 'Elsie', 'Miller', 'Forward', 10, 'Graduate'),
(11, 'Sienna', 'Wilson', 'Forward', 11, 'Freshman'),
(12, 'Freya', 'White', 'Defender', 1, 'Junior'),
(12, 'Diana', 'Walker', 'Defender', 2, 'Senior'),
(12, 'Ada', 'Nguyen', 'Defender', 3, 'Graduate'),
(12, 'Juniper', 'Hall', 'Midfielder', 4, 'Freshman'),
(12, 'Valerie', 'Phillips', 'Midfielder', 5, 'Sophomore'),
(12, 'Ximena', 'Collins', 'Midfielder', 6, 'Junior'),
(12, 'Anaya', 'Rogers', 'Forward', 7, 'Senior'),
(12, 'Iris', 'Reed', 'Forward', 8, 'Graduate'),
(12, 'Brianna', 'Richardson', 'Forward', 9, 'Freshman'),
(13, 'Athena', 'Hughes', 'Defender', 1, 'Senior'),
(13, 'Amina', 'Long', 'Defender', 2, 'Graduate'),
(13, 'Luna', 'Russell', 'Defender', 3, 'Freshman'),
(13, 'Parker', 'Gonzales', 'Defender', 4, 'Sophomore'),
(13, 'Willow', 'Alexander', 'Midfielder', 5, 'Junior'),
(13, 'Jade', 'West', 'Midfielder', 6, 'Senior'),
(13, 'Catherine', 'Tran', 'Midfielder', 7, 'Graduate'),
(13, 'Maria', 'Owens', 'Forward', 8, 'Freshman'),
(13, 'Alina', 'Woods', 'Forward', 9, 'Sophomore'),
(13, 'Sage', 'Freeman', 'Forward', 10, 'Junior'),
(14, 'Gemma', 'Fowler', 'Goalkeeper', 1, 'Graduate'),
(14, 'Emerson', 'Brewer', 'Defender', 2, 'Freshman'),
(14, 'Vera', 'Pearson', 'Defender', 3, 'Sophomore'),
(14, 'Daisy', 'Barrett', 'Defender', 4, 'Junior'),
(14, 'Alaina', 'Carpenter', 'Defender', 5, 'Senior'),
(14, 'Laila', 'Hudson', 'Midfielder', 6, 'Graduate'),
(14, 'Magnolia', 'Matthews', 'Midfielder', 7, 'Freshman'),
(14, 'Thea', 'Carroll', 'Midfielder', 8, 'Sophomore'),
(14, 'Alayah', 'Andrews', 'Forward', 9, 'Junior'),
(14, 'June', 'Greene', 'Forward', 10, 'Senior'),
(14, 'Leah', 'Gardner', 'Forward', 11, 'Graduate'),
(15, 'Amara', 'Williams', 'Goalkeeper', 1, 'Freshman'),
(15, 'Mckenna', 'Martinez', 'Defender', 2, 'Sophomore'),
(15, 'Jayla', 'Taylor', 'Defender', 3, 'Junior'),
(15, 'Kira', 'White', 'Defender', 4, 'Senior'),
(15, 'Freya', 'Walker', 'Defender', 5, 'Graduate'),
(15, 'Tessa', 'Nguyen', 'Midfielder', 6, 'Freshman'),
(15, 'Zara', 'Hall', 'Midfielder', 7, 'Sophomore'),
(15, 'Nina', 'Phillips', 'Midfielder', 8, 'Junior'),
(15, 'Opal', 'Collins', 'Forward', 9, 'Senior'),
(15, 'Alina', 'Rogers', 'Forward', 10, 'Graduate'),
(15, 'Rosa', 'Reed', 'Forward', 11, 'Freshman'),
(16, 'Mira', 'Chavez', 'Goalkeeper', 1, 'Sophomore'),
(16, 'Tara', 'Hughes', 'Defender', 2, 'Junior'),
(16, 'Lina', 'Long', 'Defender', 3, 'Senior'),
(16, 'Noor', 'Russell', 'Defender', 4, 'Graduate'),
(16, 'Sana', 'Gonzales', 'Defender', 5, 'Freshman'),
(16, 'Priya', 'Alexander', 'Midfielder', 6, 'Sophomore'),
(16, 'Anika', 'West', 'Midfielder', 7, 'Junior'),
(16, 'Mei', 'Tran', 'Midfielder', 8, 'Senior'),
(16, 'Yuna', 'Owens', 'Forward', 9, 'Graduate'),
(16, 'Hana', 'Woods', 'Forward', 10, 'Freshman'),
(16, 'Sora', 'Freeman', 'Forward', 11, 'Sophomore'),
(17, 'Liam', 'Fowler', 'Defender', 1, 'Junior'),
(17, 'Noah', 'Brewer', 'Defender', 2, 'Senior'),
(17, 'Oliver', 'Pearson', 'Defender', 3, 'Graduate'),
(17, 'Elijah', 'Barrett', 'Midfielder', 4, 'Freshman'),
(17, 'Mateo', 'Carpenter', 'Midfielder', 5, 'Sophomore'),
(17, 'Theodore', 'Hudson', 'Midfielder', 6, 'Junior'),
(17, 'Levi', 'Matthews', 'Forward', 7, 'Senior'),
(17, 'Lucas', 'Carroll', 'Forward', 10, 'Graduate'),
(17, 'Jackson', 'Andrews', 'Forward', 11, 'Freshman'),
(18, 'Ezra', 'Bryan', 'Defender', 1, 'Senior'),
(18, 'Asher', 'Pierce', 'Defender', 2, 'Graduate'),
(18, 'James', 'Williams', 'Defender', 3, 'Freshman'),
(18, 'Benjamin', 'Martinez', 'Defender', 4, 'Sophomore'),
(18, 'Henry', 'Taylor', 'Midfielder', 5, 'Junior'),
(18, 'Leo', 'White', 'Midfielder', 6, 'Senior'),
(18, 'Jack', 'Walker', 'Midfielder', 7, 'Graduate'),
(18, 'Owen', 'Nguyen', 'Forward', 8, 'Freshman'),
(18, 'Daniel', 'Hall', 'Forward', 9, 'Sophomore'),
(18, 'Ethan', 'Phillips', 'Forward', 11, 'Junior'),
(19, 'Alexander', 'Morris', 'Defender', 1, 'Graduate'),
(19, 'Aiden', 'Morgan', 'Defender', 2, 'Freshman'),
(19, 'Joseph', 'Ramos', 'Defender', 3, 'Sophomore'),
(19, 'Samuel', 'Chavez', 'Defender', 4, 'Junior'),
(19, 'David', 'Hughes', 'Midfielder', 5, 'Senior'),
(19, 'Wyatt', 'Long', 'Midfielder', 6, 'Graduate'),
(19, 'John', 'Russell', 'Midfielder', 8, 'Freshman'),
(19, 'Gabriel', 'Gonzales', 'Forward', 9, 'Sophomore'),
(19, 'Luke', 'Alexander', 'Forward', 10, 'Junior'),
(19, 'Julian', 'West', 'Forward', 11, 'Senior'),
(20, 'Levi', 'Stevens', 'Defender', 1, 'Freshman'),
(20, 'Isaac', 'Ruiz', 'Defender', 2, 'Sophomore'),
(20, 'Ryan', 'Olson', 'Defender', 3, 'Junior'),
(20, 'Luke', 'Vasquez', 'Defender', 5, 'Senior'),
(20, 'Nathan', 'Fowler', 'Midfielder', 6, 'Graduate'),
(20, 'Caleb', 'Brewer', 'Midfielder', 7, 'Freshman'),
(20, 'Hunter', 'Pearson', 'Midfielder', 8, 'Sophomore'),
(20, 'Christian', 'Barrett', 'Forward', 9, 'Junior'),
(20, 'Jonathan', 'Carpenter', 'Forward', 10, 'Senior'),
(20, 'Levi', 'Hudson', 'Forward', 11, 'Graduate');

-- One stats row per new player on a team with a completed match.
-- The player is looked up by name+team, so no auto-increment id
-- has to be assumed.
INSERT INTO PlayerMatchStats (match_id, player_id, goals, assists, minutes_played, yellow_cards, red_cards) SELECT 1, player_id, 0, 0, 90, 0, 0 FROM Player WHERE team_id=1 AND first_name='Ava' AND last_name='Brown';
INSERT INTO PlayerMatchStats (match_id, player_id, goals, assists, minutes_played, yellow_cards, red_cards) SELECT 1, player_id, 0, 0, 90, 0, 0 FROM Player WHERE team_id=1 AND first_name='Mia' AND last_name='Hernandez';
INSERT INTO PlayerMatchStats (match_id, player_id, goals, assists, minutes_played, yellow_cards, red_cards) SELECT 1, player_id, 0, 0, 75, 0, 0 FROM Player WHERE team_id=1 AND first_name='Sophia' AND last_name='Moore';
INSERT INTO PlayerMatchStats (match_id, player_id, goals, assists, minutes_played, yellow_cards, red_cards) SELECT 1, player_id, 0, 0, 60, 0, 0 FROM Player WHERE team_id=1 AND first_name='Isabella' AND last_name='Harris';
INSERT INTO PlayerMatchStats (match_id, player_id, goals, assists, minutes_played, yellow_cards, red_cards) SELECT 1, player_id, 0, 0, 45, 0, 0 FROM Player WHERE team_id=1 AND first_name='Charlotte' AND last_name='Young';
INSERT INTO PlayerMatchStats (match_id, player_id, goals, assists, minutes_played, yellow_cards, red_cards) SELECT 1, player_id, 1, 0, 90, 0, 0 FROM Player WHERE team_id=1 AND first_name='Amelia' AND last_name='Hill';
INSERT INTO PlayerMatchStats (match_id, player_id, goals, assists, minutes_played, yellow_cards, red_cards) SELECT 1, player_id, 0, 0, 90, 0, 0 FROM Player WHERE team_id=1 AND first_name='Harper' AND last_name='Rivera';
INSERT INTO PlayerMatchStats (match_id, player_id, goals, assists, minutes_played, yellow_cards, red_cards) SELECT 1, player_id, 0, 0, 90, 0, 0 FROM Player WHERE team_id=2 AND first_name='Evelyn' AND last_name='Parker';
INSERT INTO PlayerMatchStats (match_id, player_id, goals, assists, minutes_played, yellow_cards, red_cards) SELECT 1, player_id, 0, 0, 90, 0, 0 FROM Player WHERE team_id=2 AND first_name='Abigail' AND last_name='Morales';
INSERT INTO PlayerMatchStats (match_id, player_id, goals, assists, minutes_played, yellow_cards, red_cards) SELECT 1, player_id, 0, 0, 75, 0, 0 FROM Player WHERE team_id=2 AND first_name='Ella' AND last_name='Cooper';
INSERT INTO PlayerMatchStats (match_id, player_id, goals, assists, minutes_played, yellow_cards, red_cards) SELECT 1, player_id, 0, 0, 60, 0, 0 FROM Player WHERE team_id=2 AND first_name='Scarlett' AND last_name='Kim';
INSERT INTO PlayerMatchStats (match_id, player_id, goals, assists, minutes_played, yellow_cards, red_cards) SELECT 1, player_id, 0, 1, 45, 0, 0 FROM Player WHERE team_id=2 AND first_name='Grace' AND last_name='Wood';
INSERT INTO PlayerMatchStats (match_id, player_id, goals, assists, minutes_played, yellow_cards, red_cards) SELECT 1, player_id, 0, 0, 90, 0, 0 FROM Player WHERE team_id=2 AND first_name='Chloe' AND last_name='Price';
INSERT INTO PlayerMatchStats (match_id, player_id, goals, assists, minutes_played, yellow_cards, red_cards) SELECT 1, player_id, 0, 0, 90, 0, 0 FROM Player WHERE team_id=2 AND first_name='Victoria' AND last_name='Ross';
INSERT INTO PlayerMatchStats (match_id, player_id, goals, assists, minutes_played, yellow_cards, red_cards) SELECT 1, player_id, 0, 0, 75, 0, 0 FROM Player WHERE team_id=2 AND first_name='Riley' AND last_name='Sullivan';
INSERT INTO PlayerMatchStats (match_id, player_id, goals, assists, minutes_played, yellow_cards, red_cards) SELECT 1, player_id, 0, 0, 60, 0, 0 FROM Player WHERE team_id=2 AND first_name='Aria' AND last_name='Fisher';
INSERT INTO PlayerMatchStats (match_id, player_id, goals, assists, minutes_played, yellow_cards, red_cards) SELECT 2, player_id, 0, 0, 90, 0, 0 FROM Player WHERE team_id=3 AND first_name='Lily' AND last_name='Griffin';
INSERT INTO PlayerMatchStats (match_id, player_id, goals, assists, minutes_played, yellow_cards, red_cards) SELECT 2, player_id, 0, 0, 90, 0, 0 FROM Player WHERE team_id=3 AND first_name='Aubrey' AND last_name='Herrera';
INSERT INTO PlayerMatchStats (match_id, player_id, goals, assists, minutes_played, yellow_cards, red_cards) SELECT 2, player_id, 0, 0, 75, 0, 0 FROM Player WHERE team_id=3 AND first_name='Zoey' AND last_name='Murray';
INSERT INTO PlayerMatchStats (match_id, player_id, goals, assists, minutes_played, yellow_cards, red_cards) SELECT 2, player_id, 0, 0, 60, 0, 0 FROM Player WHERE team_id=3 AND first_name='Penelope' AND last_name='Kennedy';
INSERT INTO PlayerMatchStats (match_id, player_id, goals, assists, minutes_played, yellow_cards, red_cards) SELECT 2, player_id, 0, 1, 45, 0, 0 FROM Player WHERE team_id=3 AND first_name='Hannah' AND last_name='Webb';
INSERT INTO PlayerMatchStats (match_id, player_id, goals, assists, minutes_played, yellow_cards, red_cards) SELECT 2, player_id, 0, 0, 90, 0, 0 FROM Player WHERE team_id=3 AND first_name='Layla' AND last_name='Snyder';
INSERT INTO PlayerMatchStats (match_id, player_id, goals, assists, minutes_played, yellow_cards, red_cards) SELECT 2, player_id, 0, 0, 90, 0, 0 FROM Player WHERE team_id=3 AND first_name='Nora' AND last_name='Bowman';
INSERT INTO PlayerMatchStats (match_id, player_id, goals, assists, minutes_played, yellow_cards, red_cards) SELECT 2, player_id, 0, 0, 75, 0, 0 FROM Player WHERE team_id=3 AND first_name='Camila' AND last_name='Lucas';
INSERT INTO PlayerMatchStats (match_id, player_id, goals, assists, minutes_played, yellow_cards, red_cards) SELECT 2, player_id, 0, 0, 60, 0, 0 FROM Player WHERE team_id=3 AND first_name='Aurora' AND last_name='Delgado';
INSERT INTO PlayerMatchStats (match_id, player_id, goals, assists, minutes_played, yellow_cards, red_cards) SELECT 2, player_id, 0, 0, 90, 0, 0 FROM Player WHERE team_id=4 AND first_name='Savannah' AND last_name='Hale';
INSERT INTO PlayerMatchStats (match_id, player_id, goals, assists, minutes_played, yellow_cards, red_cards) SELECT 2, player_id, 0, 0, 90, 0, 0 FROM Player WHERE team_id=4 AND first_name='Brooklyn' AND last_name='Alvarado';
INSERT INTO PlayerMatchStats (match_id, player_id, goals, assists, minutes_played, yellow_cards, red_cards) SELECT 2, player_id, 0, 0, 75, 0, 0 FROM Player WHERE team_id=4 AND first_name='Bella' AND last_name='Payne';
INSERT INTO PlayerMatchStats (match_id, player_id, goals, assists, minutes_played, yellow_cards, red_cards) SELECT 2, player_id, 0, 0, 60, 0, 0 FROM Player WHERE team_id=4 AND first_name='Claire' AND last_name='Ray';
INSERT INTO PlayerMatchStats (match_id, player_id, goals, assists, minutes_played, yellow_cards, red_cards) SELECT 2, player_id, 0, 1, 45, 0, 0 FROM Player WHERE team_id=4 AND first_name='Skylar' AND last_name='Cunningham';
INSERT INTO PlayerMatchStats (match_id, player_id, goals, assists, minutes_played, yellow_cards, red_cards) SELECT 2, player_id, 0, 0, 90, 0, 0 FROM Player WHERE team_id=4 AND first_name='Lucy' AND last_name='Armstrong';
INSERT INTO PlayerMatchStats (match_id, player_id, goals, assists, minutes_played, yellow_cards, red_cards) SELECT 2, player_id, 0, 0, 90, 0, 0 FROM Player WHERE team_id=4 AND first_name='Paisley' AND last_name='Perkins';
INSERT INTO PlayerMatchStats (match_id, player_id, goals, assists, minutes_played, yellow_cards, red_cards) SELECT 2, player_id, 0, 0, 75, 0, 0 FROM Player WHERE team_id=4 AND first_name='Everly' AND last_name='Berry';
INSERT INTO PlayerMatchStats (match_id, player_id, goals, assists, minutes_played, yellow_cards, red_cards) SELECT 2, player_id, 0, 0, 60, 0, 0 FROM Player WHERE team_id=4 AND first_name='Anna' AND last_name='Brown';
INSERT INTO PlayerMatchStats (match_id, player_id, goals, assists, minutes_played, yellow_cards, red_cards) SELECT 3, player_id, 0, 0, 90, 0, 0 FROM Player WHERE team_id=5 AND first_name='Caroline' AND last_name='Wilson';
INSERT INTO PlayerMatchStats (match_id, player_id, goals, assists, minutes_played, yellow_cards, red_cards) SELECT 3, player_id, 0, 0, 90, 0, 0 FROM Player WHERE team_id=5 AND first_name='Nova' AND last_name='Lee';
INSERT INTO PlayerMatchStats (match_id, player_id, goals, assists, minutes_played, yellow_cards, red_cards) SELECT 3, player_id, 0, 0, 75, 0, 0 FROM Player WHERE team_id=5 AND first_name='Emilia' AND last_name='Ramirez';
INSERT INTO PlayerMatchStats (match_id, player_id, goals, assists, minutes_played, yellow_cards, red_cards) SELECT 3, player_id, 0, 0, 60, 0, 0 FROM Player WHERE team_id=5 AND first_name='Stella' AND last_name='Wright';
INSERT INTO PlayerMatchStats (match_id, player_id, goals, assists, minutes_played, yellow_cards, red_cards) SELECT 3, player_id, 0, 1, 45, 0, 0 FROM Player WHERE team_id=5 AND first_name='Maya' AND last_name='Adams';
INSERT INTO PlayerMatchStats (match_id, player_id, goals, assists, minutes_played, yellow_cards, red_cards) SELECT 3, player_id, 0, 0, 90, 0, 0 FROM Player WHERE team_id=5 AND first_name='Valentina' AND last_name='Carter';
INSERT INTO PlayerMatchStats (match_id, player_id, goals, assists, minutes_played, yellow_cards, red_cards) SELECT 3, player_id, 0, 0, 90, 0, 0 FROM Player WHERE team_id=5 AND first_name='Isla' AND last_name='Parker';
INSERT INTO PlayerMatchStats (match_id, player_id, goals, assists, minutes_played, yellow_cards, red_cards) SELECT 3, player_id, 0, 0, 75, 0, 0 FROM Player WHERE team_id=5 AND first_name='Elena' AND last_name='Morales';
INSERT INTO PlayerMatchStats (match_id, player_id, goals, assists, minutes_played, yellow_cards, red_cards) SELECT 3, player_id, 0, 0, 60, 0, 0 FROM Player WHERE team_id=5 AND first_name='Sofia' AND last_name='Cooper';
INSERT INTO PlayerMatchStats (match_id, player_id, goals, assists, minutes_played, yellow_cards, red_cards) SELECT 3, player_id, 0, 0, 90, 0, 0 FROM Player WHERE team_id=6 AND first_name='Aaliyah' AND last_name='Richardson';
INSERT INTO PlayerMatchStats (match_id, player_id, goals, assists, minutes_played, yellow_cards, red_cards) SELECT 3, player_id, 0, 0, 90, 0, 0 FROM Player WHERE team_id=6 AND first_name='Cora' AND last_name='Gray';
INSERT INTO PlayerMatchStats (match_id, player_id, goals, assists, minutes_played, yellow_cards, red_cards) SELECT 3, player_id, 0, 0, 75, 0, 0 FROM Player WHERE team_id=6 AND first_name='Ruby' AND last_name='Sanders';
INSERT INTO PlayerMatchStats (match_id, player_id, goals, assists, minutes_played, yellow_cards, red_cards) SELECT 3, player_id, 0, 0, 60, 0, 0 FROM Player WHERE team_id=6 AND first_name='Eva' AND last_name='Powell';
INSERT INTO PlayerMatchStats (match_id, player_id, goals, assists, minutes_played, yellow_cards, red_cards) SELECT 3, player_id, 0, 1, 45, 0, 0 FROM Player WHERE team_id=6 AND first_name='Serenity' AND last_name='Butler';
INSERT INTO PlayerMatchStats (match_id, player_id, goals, assists, minutes_played, yellow_cards, red_cards) SELECT 3, player_id, 0, 0, 90, 0, 0 FROM Player WHERE team_id=6 AND first_name='Autumn' AND last_name='Romero';
INSERT INTO PlayerMatchStats (match_id, player_id, goals, assists, minutes_played, yellow_cards, red_cards) SELECT 3, player_id, 0, 0, 90, 0, 0 FROM Player WHERE team_id=6 AND first_name='Adeline' AND last_name='Griffin';
INSERT INTO PlayerMatchStats (match_id, player_id, goals, assists, minutes_played, yellow_cards, red_cards) SELECT 3, player_id, 0, 0, 75, 0, 0 FROM Player WHERE team_id=6 AND first_name='Hailey' AND last_name='Herrera';
INSERT INTO PlayerMatchStats (match_id, player_id, goals, assists, minutes_played, yellow_cards, red_cards) SELECT 3, player_id, 0, 0, 60, 0, 0 FROM Player WHERE team_id=6 AND first_name='Gianna' AND last_name='Murray';
INSERT INTO PlayerMatchStats (match_id, player_id, goals, assists, minutes_played, yellow_cards, red_cards) SELECT 3, player_id, 0, 0, 45, 0, 0 FROM Player WHERE team_id=6 AND first_name='Valeria' AND last_name='Kennedy';
INSERT INTO PlayerMatchStats (match_id, player_id, goals, assists, minutes_played, yellow_cards, red_cards) SELECT 4, player_id, 0, 0, 90, 0, 0 FROM Player WHERE team_id=7 AND first_name='Isabel' AND last_name='Freeman';
INSERT INTO PlayerMatchStats (match_id, player_id, goals, assists, minutes_played, yellow_cards, red_cards) SELECT 4, player_id, 0, 0, 90, 0, 0 FROM Player WHERE team_id=7 AND first_name='Eliana' AND last_name='Vargas';
INSERT INTO PlayerMatchStats (match_id, player_id, goals, assists, minutes_played, yellow_cards, red_cards) SELECT 4, player_id, 0, 0, 75, 0, 0 FROM Player WHERE team_id=7 AND first_name='Quinn' AND last_name='Day';
INSERT INTO PlayerMatchStats (match_id, player_id, goals, assists, minutes_played, yellow_cards, red_cards) SELECT 4, player_id, 0, 0, 60, 0, 0 FROM Player WHERE team_id=7 AND first_name='Nevaeh' AND last_name='Banks';
INSERT INTO PlayerMatchStats (match_id, player_id, goals, assists, minutes_played, yellow_cards, red_cards) SELECT 4, player_id, 0, 1, 45, 0, 0 FROM Player WHERE team_id=7 AND first_name='Ivy' AND last_name='Rios';
INSERT INTO PlayerMatchStats (match_id, player_id, goals, assists, minutes_played, yellow_cards, red_cards) SELECT 4, player_id, 0, 0, 90, 0, 0 FROM Player WHERE team_id=7 AND first_name='Sadie' AND last_name='Hale';
INSERT INTO PlayerMatchStats (match_id, player_id, goals, assists, minutes_played, yellow_cards, red_cards) SELECT 4, player_id, 0, 0, 90, 0, 0 FROM Player WHERE team_id=7 AND first_name='Piper' AND last_name='Alvarado';
INSERT INTO PlayerMatchStats (match_id, player_id, goals, assists, minutes_played, yellow_cards, red_cards) SELECT 4, player_id, 0, 0, 75, 0, 0 FROM Player WHERE team_id=7 AND first_name='Lydia' AND last_name='Payne';
INSERT INTO PlayerMatchStats (match_id, player_id, goals, assists, minutes_played, yellow_cards, red_cards) SELECT 4, player_id, 0, 0, 60, 0, 0 FROM Player WHERE team_id=7 AND first_name='Alexa' AND last_name='Ray';
INSERT INTO PlayerMatchStats (match_id, player_id, goals, assists, minutes_played, yellow_cards, red_cards) SELECT 4, player_id, 0, 0, 45, 0, 0 FROM Player WHERE team_id=7 AND first_name='Josephine' AND last_name='Cunningham';
INSERT INTO PlayerMatchStats (match_id, player_id, goals, assists, minutes_played, yellow_cards, red_cards) SELECT 4, player_id, 0, 0, 90, 0, 0 FROM Player WHERE team_id=8 AND first_name='Emery' AND last_name='Greene';
INSERT INTO PlayerMatchStats (match_id, player_id, goals, assists, minutes_played, yellow_cards, red_cards) SELECT 4, player_id, 0, 0, 90, 0, 0 FROM Player WHERE team_id=8 AND first_name='Julia' AND last_name='Gardner';
INSERT INTO PlayerMatchStats (match_id, player_id, goals, assists, minutes_played, yellow_cards, red_cards) SELECT 4, player_id, 0, 0, 75, 0, 0 FROM Player WHERE team_id=8 AND first_name='Delilah' AND last_name='Wagner';
INSERT INTO PlayerMatchStats (match_id, player_id, goals, assists, minutes_played, yellow_cards, red_cards) SELECT 4, player_id, 0, 0, 60, 0, 0 FROM Player WHERE team_id=8 AND first_name='Arianna' AND last_name='Miller';
INSERT INTO PlayerMatchStats (match_id, player_id, goals, assists, minutes_played, yellow_cards, red_cards) SELECT 4, player_id, 0, 1, 45, 0, 0 FROM Player WHERE team_id=8 AND first_name='Vivian' AND last_name='Wilson';
INSERT INTO PlayerMatchStats (match_id, player_id, goals, assists, minutes_played, yellow_cards, red_cards) SELECT 4, player_id, 0, 0, 90, 0, 0 FROM Player WHERE team_id=8 AND first_name='Kaylee' AND last_name='Lee';
INSERT INTO PlayerMatchStats (match_id, player_id, goals, assists, minutes_played, yellow_cards, red_cards) SELECT 4, player_id, 0, 0, 90, 0, 0 FROM Player WHERE team_id=8 AND first_name='Sophie' AND last_name='Ramirez';
INSERT INTO PlayerMatchStats (match_id, player_id, goals, assists, minutes_played, yellow_cards, red_cards) SELECT 4, player_id, 0, 0, 75, 0, 0 FROM Player WHERE team_id=8 AND first_name='Brielle' AND last_name='Wright';
INSERT INTO PlayerMatchStats (match_id, player_id, goals, assists, minutes_played, yellow_cards, red_cards) SELECT 4, player_id, 0, 0, 60, 0, 0 FROM Player WHERE team_id=8 AND first_name='Madeline' AND last_name='Adams';
INSERT INTO PlayerMatchStats (match_id, player_id, goals, assists, minutes_played, yellow_cards, red_cards) SELECT 13, player_id, 0, 0, 90, 0, 0 FROM Player WHERE team_id=9 AND first_name='Peyton' AND last_name='Phillips';
INSERT INTO PlayerMatchStats (match_id, player_id, goals, assists, minutes_played, yellow_cards, red_cards) SELECT 13, player_id, 0, 0, 90, 0, 0 FROM Player WHERE team_id=9 AND first_name='Rylee' AND last_name='Collins';
INSERT INTO PlayerMatchStats (match_id, player_id, goals, assists, minutes_played, yellow_cards, red_cards) SELECT 13, player_id, 0, 0, 75, 0, 0 FROM Player WHERE team_id=9 AND first_name='Clara' AND last_name='Rogers';
INSERT INTO PlayerMatchStats (match_id, player_id, goals, assists, minutes_played, yellow_cards, red_cards) SELECT 13, player_id, 0, 0, 60, 0, 0 FROM Player WHERE team_id=9 AND first_name='Hadley' AND last_name='Reed';
INSERT INTO PlayerMatchStats (match_id, player_id, goals, assists, minutes_played, yellow_cards, red_cards) SELECT 13, player_id, 0, 1, 45, 0, 0 FROM Player WHERE team_id=9 AND first_name='Melanie' AND last_name='Richardson';
INSERT INTO PlayerMatchStats (match_id, player_id, goals, assists, minutes_played, yellow_cards, red_cards) SELECT 13, player_id, 0, 0, 90, 0, 0 FROM Player WHERE team_id=9 AND first_name='Mackenzie' AND last_name='Gray';
INSERT INTO PlayerMatchStats (match_id, player_id, goals, assists, minutes_played, yellow_cards, red_cards) SELECT 13, player_id, 0, 0, 90, 0, 0 FROM Player WHERE team_id=9 AND first_name='Reese' AND last_name='Sanders';
INSERT INTO PlayerMatchStats (match_id, player_id, goals, assists, minutes_played, yellow_cards, red_cards) SELECT 13, player_id, 0, 0, 75, 0, 0 FROM Player WHERE team_id=9 AND first_name='Alina' AND last_name='Powell';
INSERT INTO PlayerMatchStats (match_id, player_id, goals, assists, minutes_played, yellow_cards, red_cards) SELECT 13, player_id, 0, 0, 60, 0, 0 FROM Player WHERE team_id=9 AND first_name='Rose' AND last_name='Butler';
INSERT INTO PlayerMatchStats (match_id, player_id, goals, assists, minutes_played, yellow_cards, red_cards) SELECT 13, player_id, 0, 0, 45, 0, 0 FROM Player WHERE team_id=9 AND first_name='Liliana' AND last_name='Romero';
INSERT INTO PlayerMatchStats (match_id, player_id, goals, assists, minutes_played, yellow_cards, red_cards) SELECT 13, player_id, 0, 0, 90, 0, 0 FROM Player WHERE team_id=10 AND first_name='Alyssa' AND last_name='West';
INSERT INTO PlayerMatchStats (match_id, player_id, goals, assists, minutes_played, yellow_cards, red_cards) SELECT 13, player_id, 0, 0, 90, 0, 0 FROM Player WHERE team_id=10 AND first_name='Cecilia' AND last_name='Tran';
INSERT INTO PlayerMatchStats (match_id, player_id, goals, assists, minutes_played, yellow_cards, red_cards) SELECT 13, player_id, 0, 0, 75, 0, 0 FROM Player WHERE team_id=10 AND first_name='Eliza' AND last_name='Owens';
INSERT INTO PlayerMatchStats (match_id, player_id, goals, assists, minutes_played, yellow_cards, red_cards) SELECT 13, player_id, 0, 0, 60, 0, 0 FROM Player WHERE team_id=10 AND first_name='Alana' AND last_name='Woods';
INSERT INTO PlayerMatchStats (match_id, player_id, goals, assists, minutes_played, yellow_cards, red_cards) SELECT 13, player_id, 0, 1, 45, 0, 0 FROM Player WHERE team_id=10 AND first_name='Athena' AND last_name='Freeman';
INSERT INTO PlayerMatchStats (match_id, player_id, goals, assists, minutes_played, yellow_cards, red_cards) SELECT 13, player_id, 0, 0, 90, 0, 0 FROM Player WHERE team_id=10 AND first_name='Kinsley' AND last_name='Vargas';
INSERT INTO PlayerMatchStats (match_id, player_id, goals, assists, minutes_played, yellow_cards, red_cards) SELECT 13, player_id, 0, 0, 90, 0, 0 FROM Player WHERE team_id=10 AND first_name='Molly' AND last_name='Day';
INSERT INTO PlayerMatchStats (match_id, player_id, goals, assists, minutes_played, yellow_cards, red_cards) SELECT 13, player_id, 0, 0, 75, 0, 0 FROM Player WHERE team_id=10 AND first_name='Jasmine' AND last_name='Banks';
INSERT INTO PlayerMatchStats (match_id, player_id, goals, assists, minutes_played, yellow_cards, red_cards) SELECT 13, player_id, 0, 0, 60, 0, 0 FROM Player WHERE team_id=10 AND first_name='Lena' AND last_name='Rios';
INSERT INTO PlayerMatchStats (match_id, player_id, goals, assists, minutes_played, yellow_cards, red_cards) SELECT 14, player_id, 0, 0, 90, 0, 0 FROM Player WHERE team_id=11 AND first_name='Margaret' AND last_name='Carpenter';
INSERT INTO PlayerMatchStats (match_id, player_id, goals, assists, minutes_played, yellow_cards, red_cards) SELECT 14, player_id, 0, 0, 90, 0, 0 FROM Player WHERE team_id=11 AND first_name='Alaya' AND last_name='Hudson';
INSERT INTO PlayerMatchStats (match_id, player_id, goals, assists, minutes_played, yellow_cards, red_cards) SELECT 14, player_id, 0, 0, 75, 0, 0 FROM Player WHERE team_id=11 AND first_name='Adalynn' AND last_name='Matthews';
INSERT INTO PlayerMatchStats (match_id, player_id, goals, assists, minutes_played, yellow_cards, red_cards) SELECT 14, player_id, 0, 0, 60, 0, 0 FROM Player WHERE team_id=11 AND first_name='Arya' AND last_name='Carroll';
INSERT INTO PlayerMatchStats (match_id, player_id, goals, assists, minutes_played, yellow_cards, red_cards) SELECT 14, player_id, 0, 1, 45, 0, 0 FROM Player WHERE team_id=11 AND first_name='Norah' AND last_name='Andrews';
INSERT INTO PlayerMatchStats (match_id, player_id, goals, assists, minutes_played, yellow_cards, red_cards) SELECT 14, player_id, 0, 0, 90, 0, 0 FROM Player WHERE team_id=11 AND first_name='Khloe' AND last_name='Greene';
INSERT INTO PlayerMatchStats (match_id, player_id, goals, assists, minutes_played, yellow_cards, red_cards) SELECT 14, player_id, 0, 0, 90, 0, 0 FROM Player WHERE team_id=11 AND first_name='Kayla' AND last_name='Gardner';
INSERT INTO PlayerMatchStats (match_id, player_id, goals, assists, minutes_played, yellow_cards, red_cards) SELECT 14, player_id, 0, 0, 75, 0, 0 FROM Player WHERE team_id=11 AND first_name='Eden' AND last_name='Wagner';
INSERT INTO PlayerMatchStats (match_id, player_id, goals, assists, minutes_played, yellow_cards, red_cards) SELECT 14, player_id, 0, 0, 60, 0, 0 FROM Player WHERE team_id=11 AND first_name='Elsie' AND last_name='Miller';
INSERT INTO PlayerMatchStats (match_id, player_id, goals, assists, minutes_played, yellow_cards, red_cards) SELECT 14, player_id, 0, 0, 45, 0, 0 FROM Player WHERE team_id=11 AND first_name='Sienna' AND last_name='Wilson';
INSERT INTO PlayerMatchStats (match_id, player_id, goals, assists, minutes_played, yellow_cards, red_cards) SELECT 14, player_id, 0, 0, 90, 0, 0 FROM Player WHERE team_id=12 AND first_name='Freya' AND last_name='White';
INSERT INTO PlayerMatchStats (match_id, player_id, goals, assists, minutes_played, yellow_cards, red_cards) SELECT 14, player_id, 0, 0, 90, 0, 0 FROM Player WHERE team_id=12 AND first_name='Diana' AND last_name='Walker';
INSERT INTO PlayerMatchStats (match_id, player_id, goals, assists, minutes_played, yellow_cards, red_cards) SELECT 14, player_id, 0, 0, 75, 0, 0 FROM Player WHERE team_id=12 AND first_name='Ada' AND last_name='Nguyen';
INSERT INTO PlayerMatchStats (match_id, player_id, goals, assists, minutes_played, yellow_cards, red_cards) SELECT 14, player_id, 0, 0, 60, 0, 0 FROM Player WHERE team_id=12 AND first_name='Juniper' AND last_name='Hall';
INSERT INTO PlayerMatchStats (match_id, player_id, goals, assists, minutes_played, yellow_cards, red_cards) SELECT 14, player_id, 0, 1, 45, 0, 0 FROM Player WHERE team_id=12 AND first_name='Valerie' AND last_name='Phillips';
INSERT INTO PlayerMatchStats (match_id, player_id, goals, assists, minutes_played, yellow_cards, red_cards) SELECT 14, player_id, 0, 0, 90, 0, 0 FROM Player WHERE team_id=12 AND first_name='Ximena' AND last_name='Collins';
INSERT INTO PlayerMatchStats (match_id, player_id, goals, assists, minutes_played, yellow_cards, red_cards) SELECT 14, player_id, 0, 0, 90, 0, 0 FROM Player WHERE team_id=12 AND first_name='Anaya' AND last_name='Rogers';
INSERT INTO PlayerMatchStats (match_id, player_id, goals, assists, minutes_played, yellow_cards, red_cards) SELECT 14, player_id, 0, 0, 75, 0, 0 FROM Player WHERE team_id=12 AND first_name='Iris' AND last_name='Reed';
INSERT INTO PlayerMatchStats (match_id, player_id, goals, assists, minutes_played, yellow_cards, red_cards) SELECT 14, player_id, 0, 0, 60, 0, 0 FROM Player WHERE team_id=12 AND first_name='Brianna' AND last_name='Richardson';
INSERT INTO PlayerMatchStats (match_id, player_id, goals, assists, minutes_played, yellow_cards, red_cards) SELECT 16, player_id, 0, 0, 90, 0, 0 FROM Player WHERE team_id=17 AND first_name='Liam' AND last_name='Fowler';
INSERT INTO PlayerMatchStats (match_id, player_id, goals, assists, minutes_played, yellow_cards, red_cards) SELECT 16, player_id, 0, 0, 90, 0, 0 FROM Player WHERE team_id=17 AND first_name='Noah' AND last_name='Brewer';
INSERT INTO PlayerMatchStats (match_id, player_id, goals, assists, minutes_played, yellow_cards, red_cards) SELECT 16, player_id, 0, 0, 75, 0, 0 FROM Player WHERE team_id=17 AND first_name='Oliver' AND last_name='Pearson';
INSERT INTO PlayerMatchStats (match_id, player_id, goals, assists, minutes_played, yellow_cards, red_cards) SELECT 16, player_id, 0, 0, 60, 0, 0 FROM Player WHERE team_id=17 AND first_name='Elijah' AND last_name='Barrett';
INSERT INTO PlayerMatchStats (match_id, player_id, goals, assists, minutes_played, yellow_cards, red_cards) SELECT 16, player_id, 0, 1, 45, 0, 0 FROM Player WHERE team_id=17 AND first_name='Mateo' AND last_name='Carpenter';
INSERT INTO PlayerMatchStats (match_id, player_id, goals, assists, minutes_played, yellow_cards, red_cards) SELECT 16, player_id, 0, 0, 90, 0, 0 FROM Player WHERE team_id=17 AND first_name='Theodore' AND last_name='Hudson';
INSERT INTO PlayerMatchStats (match_id, player_id, goals, assists, minutes_played, yellow_cards, red_cards) SELECT 16, player_id, 0, 0, 90, 0, 0 FROM Player WHERE team_id=17 AND first_name='Levi' AND last_name='Matthews';
INSERT INTO PlayerMatchStats (match_id, player_id, goals, assists, minutes_played, yellow_cards, red_cards) SELECT 16, player_id, 0, 0, 75, 0, 0 FROM Player WHERE team_id=17 AND first_name='Lucas' AND last_name='Carroll';
INSERT INTO PlayerMatchStats (match_id, player_id, goals, assists, minutes_played, yellow_cards, red_cards) SELECT 16, player_id, 0, 0, 60, 0, 0 FROM Player WHERE team_id=17 AND first_name='Jackson' AND last_name='Andrews';
INSERT INTO PlayerMatchStats (match_id, player_id, goals, assists, minutes_played, yellow_cards, red_cards) SELECT 16, player_id, 0, 0, 90, 0, 0 FROM Player WHERE team_id=18 AND first_name='Ezra' AND last_name='Bryan';
INSERT INTO PlayerMatchStats (match_id, player_id, goals, assists, minutes_played, yellow_cards, red_cards) SELECT 16, player_id, 0, 0, 90, 0, 0 FROM Player WHERE team_id=18 AND first_name='Asher' AND last_name='Pierce';
INSERT INTO PlayerMatchStats (match_id, player_id, goals, assists, minutes_played, yellow_cards, red_cards) SELECT 16, player_id, 0, 0, 75, 0, 0 FROM Player WHERE team_id=18 AND first_name='James' AND last_name='Williams';
INSERT INTO PlayerMatchStats (match_id, player_id, goals, assists, minutes_played, yellow_cards, red_cards) SELECT 16, player_id, 0, 0, 60, 0, 0 FROM Player WHERE team_id=18 AND first_name='Benjamin' AND last_name='Martinez';
INSERT INTO PlayerMatchStats (match_id, player_id, goals, assists, minutes_played, yellow_cards, red_cards) SELECT 16, player_id, 0, 1, 45, 0, 0 FROM Player WHERE team_id=18 AND first_name='Henry' AND last_name='Taylor';
INSERT INTO PlayerMatchStats (match_id, player_id, goals, assists, minutes_played, yellow_cards, red_cards) SELECT 16, player_id, 0, 0, 90, 0, 0 FROM Player WHERE team_id=18 AND first_name='Leo' AND last_name='White';
INSERT INTO PlayerMatchStats (match_id, player_id, goals, assists, minutes_played, yellow_cards, red_cards) SELECT 16, player_id, 0, 0, 90, 0, 0 FROM Player WHERE team_id=18 AND first_name='Jack' AND last_name='Walker';
INSERT INTO PlayerMatchStats (match_id, player_id, goals, assists, minutes_played, yellow_cards, red_cards) SELECT 16, player_id, 0, 0, 75, 0, 0 FROM Player WHERE team_id=18 AND first_name='Owen' AND last_name='Nguyen';
INSERT INTO PlayerMatchStats (match_id, player_id, goals, assists, minutes_played, yellow_cards, red_cards) SELECT 16, player_id, 0, 0, 60, 0, 0 FROM Player WHERE team_id=18 AND first_name='Daniel' AND last_name='Hall';
INSERT INTO PlayerMatchStats (match_id, player_id, goals, assists, minutes_played, yellow_cards, red_cards) SELECT 16, player_id, 0, 0, 45, 0, 0 FROM Player WHERE team_id=18 AND first_name='Ethan' AND last_name='Phillips';
INSERT INTO PlayerMatchStats (match_id, player_id, goals, assists, minutes_played, yellow_cards, red_cards) SELECT 17, player_id, 0, 0, 90, 0, 0 FROM Player WHERE team_id=19 AND first_name='Alexander' AND last_name='Morris';
INSERT INTO PlayerMatchStats (match_id, player_id, goals, assists, minutes_played, yellow_cards, red_cards) SELECT 17, player_id, 0, 0, 90, 0, 0 FROM Player WHERE team_id=19 AND first_name='Aiden' AND last_name='Morgan';
INSERT INTO PlayerMatchStats (match_id, player_id, goals, assists, minutes_played, yellow_cards, red_cards) SELECT 17, player_id, 0, 0, 75, 0, 0 FROM Player WHERE team_id=19 AND first_name='Joseph' AND last_name='Ramos';
INSERT INTO PlayerMatchStats (match_id, player_id, goals, assists, minutes_played, yellow_cards, red_cards) SELECT 17, player_id, 0, 0, 60, 0, 0 FROM Player WHERE team_id=19 AND first_name='Samuel' AND last_name='Chavez';
INSERT INTO PlayerMatchStats (match_id, player_id, goals, assists, minutes_played, yellow_cards, red_cards) SELECT 17, player_id, 0, 1, 45, 0, 0 FROM Player WHERE team_id=19 AND first_name='David' AND last_name='Hughes';
INSERT INTO PlayerMatchStats (match_id, player_id, goals, assists, minutes_played, yellow_cards, red_cards) SELECT 17, player_id, 0, 0, 90, 0, 0 FROM Player WHERE team_id=19 AND first_name='Wyatt' AND last_name='Long';
INSERT INTO PlayerMatchStats (match_id, player_id, goals, assists, minutes_played, yellow_cards, red_cards) SELECT 17, player_id, 0, 0, 90, 0, 0 FROM Player WHERE team_id=19 AND first_name='John' AND last_name='Russell';
INSERT INTO PlayerMatchStats (match_id, player_id, goals, assists, minutes_played, yellow_cards, red_cards) SELECT 17, player_id, 0, 0, 75, 0, 0 FROM Player WHERE team_id=19 AND first_name='Gabriel' AND last_name='Gonzales';
INSERT INTO PlayerMatchStats (match_id, player_id, goals, assists, minutes_played, yellow_cards, red_cards) SELECT 17, player_id, 0, 0, 60, 0, 0 FROM Player WHERE team_id=19 AND first_name='Luke' AND last_name='Alexander';
INSERT INTO PlayerMatchStats (match_id, player_id, goals, assists, minutes_played, yellow_cards, red_cards) SELECT 17, player_id, 0, 0, 45, 0, 0 FROM Player WHERE team_id=19 AND first_name='Julian' AND last_name='West';
INSERT INTO PlayerMatchStats (match_id, player_id, goals, assists, minutes_played, yellow_cards, red_cards) SELECT 17, player_id, 0, 0, 90, 0, 0 FROM Player WHERE team_id=20 AND first_name='Levi' AND last_name='Stevens';
INSERT INTO PlayerMatchStats (match_id, player_id, goals, assists, minutes_played, yellow_cards, red_cards) SELECT 17, player_id, 0, 0, 90, 0, 0 FROM Player WHERE team_id=20 AND first_name='Isaac' AND last_name='Ruiz';
INSERT INTO PlayerMatchStats (match_id, player_id, goals, assists, minutes_played, yellow_cards, red_cards) SELECT 17, player_id, 0, 0, 75, 0, 0 FROM Player WHERE team_id=20 AND first_name='Ryan' AND last_name='Olson';
INSERT INTO PlayerMatchStats (match_id, player_id, goals, assists, minutes_played, yellow_cards, red_cards) SELECT 17, player_id, 0, 0, 60, 0, 0 FROM Player WHERE team_id=20 AND first_name='Luke' AND last_name='Vasquez';
INSERT INTO PlayerMatchStats (match_id, player_id, goals, assists, minutes_played, yellow_cards, red_cards) SELECT 17, player_id, 0, 1, 45, 0, 0 FROM Player WHERE team_id=20 AND first_name='Nathan' AND last_name='Fowler';
INSERT INTO PlayerMatchStats (match_id, player_id, goals, assists, minutes_played, yellow_cards, red_cards) SELECT 17, player_id, 0, 0, 90, 0, 0 FROM Player WHERE team_id=20 AND first_name='Caleb' AND last_name='Brewer';
INSERT INTO PlayerMatchStats (match_id, player_id, goals, assists, minutes_played, yellow_cards, red_cards) SELECT 17, player_id, 0, 0, 90, 0, 0 FROM Player WHERE team_id=20 AND first_name='Hunter' AND last_name='Pearson';
INSERT INTO PlayerMatchStats (match_id, player_id, goals, assists, minutes_played, yellow_cards, red_cards) SELECT 17, player_id, 0, 0, 75, 0, 0 FROM Player WHERE team_id=20 AND first_name='Christian' AND last_name='Barrett';
INSERT INTO PlayerMatchStats (match_id, player_id, goals, assists, minutes_played, yellow_cards, red_cards) SELECT 17, player_id, 0, 0, 60, 0, 0 FROM Player WHERE team_id=20 AND first_name='Jonathan' AND last_name='Carpenter';
INSERT INTO PlayerMatchStats (match_id, player_id, goals, assists, minutes_played, yellow_cards, red_cards) SELECT 17, player_id, 0, 0, 45, 0, 0 FROM Player WHERE team_id=20 AND first_name='Levi' AND last_name='Hudson';

-- Check after running: Player should be 220 rows.
SELECT COUNT(*) AS player_count FROM Player;
