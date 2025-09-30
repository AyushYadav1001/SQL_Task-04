CREATE TABLE Teams (
    TeamID INT PRIMARY KEY,
    TeamName VARCHAR(100),
    City VARCHAR(50)
);

SELECT * FROM Teams;

INSERT INTO Teams (TeamID, TeamName, City) VALUES
(1, 'Warriors', 'San Francisco'),
(2, 'Lakers', 'Los Angeles'),
(3, 'Knights', 'Chicago'),
(4, 'Titans', 'New York'),
(5, 'Rangers', 'Dallas'),
(6, 'Falcons', 'Atlanta'),
(7, 'Sharks', 'Miami'),
(8, 'Kings', 'Sacramento'),
(9, 'Thunder', 'Oklahoma City'),
(10, 'Spartans', 'Detroit');

SELECT * FROM Teams;

CREATE TABLE Players (
    PlayerID INT PRIMARY KEY,
    PlayerName VARCHAR(100),
    Position VARCHAR(50),
    TeamID INT,
    FOREIGN KEY (TeamID) REFERENCES Teams(TeamID)
);

SELECT * FROM Players;

INSERT INTO Players (PlayerID, PlayerName, Position, TeamID) VALUES
(1, 'Stephen Curry', 'Point Guard', 1),
(2, 'LeBron James', 'Small Forward', 2),
(3, 'Michael Johnson', 'Power Forward', 3),
(4, 'David Wilson', 'Shooting Guard', 4),
(5, 'Chris Brown', 'Center', 5),
(6, 'Kevin Martin', 'Small Forward', 6),
(7, 'Luis Garcia', 'Point Guard', 7),
(8, 'James Carter', 'Power Forward', 8),
(9, 'Paul Adams', 'Shooting Guard', 9),
(10, 'Marcus Green', 'Center', 10);

SELECT * FROM Players;

SELECT Players.PlayerName, Players.Position, Teams.TeamName, Teams.City
FROM Players
INNER JOIN Teams ON Players.TeamID = Teams.TeamID;