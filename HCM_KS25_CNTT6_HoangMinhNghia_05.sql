CREATE DATABASE ESportsManagement;
USE ESportsManagement;


CREATE TABLE teams (
team_id VARCHAR(20) PRIMARY KEY,
team_name VARCHAR(100) NOT NULL,
national_team VARCHAR(100) NOT NULL,
owner_team VARCHAR(100),
year_establishment INT NOT NULL
);

CREATE TABLE players (
player_id VARCHAR(20) PRIMARY KEY,
player_name VARCHAR(100) NOT NULL,
player_nickname VARCHAR(100),
player_position VARCHAR(100) NOT NULL,
player_salary DECIMAL(15,2) CHECK (player_salary > 0),
team_id VARCHAR(20),
FOREIGN KEY (team_id) REFERENCES teams (team_id) ON DELETE CASCADE 
);


CREATE TABLE matches (
match_id VARCHAR(10) PRIMARY KEY,
match_start DATETIME,	
match_result VARCHAR(10) NOT NULL
);


CREATE TABLE match_statistic (
player_id VARCHAR(20),
team_id VARCHAR(20),
match_id VARCHAR(10),
kills INT NOT NULL DEFAULT 0,
deaths INT NOT NULL DEFAULT 0,
assists INT NOT NULL DEFAULT 0,
FOREIGN KEY (match_id) REFERENCES matches (match_id) ON DELETE CASCADE ,
FOREIGN KEY (player_id) REFERENCES players (player_id) ON DELETE CASCADE ,
FOREIGN KEY (team_id) REFERENCES teams (team_id) ON DELETE CASCADE 
);


ALTER TABLE matches
ADD COLUMN GiaiThuong INT;

ALTER TABLE teams
CHANGE national_team area VARCHAR(20);


-- DROP TABLE match_statistic;
-- DROP TABLE matches; 





INSERT INTO teams 
VALUES
('DT_01','SGPHANTOM','VIETNAM','HoangMinhNghia','2018'),
('DT_02','FPT','VIETNAM','TranQuocTuan','2019'),
('DT_03','FLASH','VIETNAM','BopBop','2010'),
('DT_04','T1','HANQUOC','TrungNguyen','2015'),
('DT_05','BACONTIME','THAILAND', NULL,'2018');


INSERT INTO players
VALUES
('P1', 'Nguyen Van A', 'Zeros', 'Support', 100000000, 'DT_01'),
('P2', 'Tran Van B', 'ThayGiao3', 'Jungler', 120000000, 'DT_05'),
('P3', 'Le Van C', 'DoMixi', 'Mid', 90000000, 'DT_03'),
('P4', 'Pham Van D', 'Rambo', 'Jungler', 70000000, 'DT_02'),
('P5', 'Kim E', 'Faker', 'Mid', 150000000, 'DT_04');


INSERT INTO matches
VALUES
('MS_001', '2026-05-01 19:00:00', '2-1',50000000),
('MS_003', '2026-05-02 18:00:00', '1-2', 60000000),
('MS_004', '2026-05-03 20:00:00', '2-0', 70000000),
('MS_005', '2026-05-04 15:00:00', '0-2', 55000000),
('MS_007', '2026-05-05 08:00:00', '0-0', 80000000);



INSERT INTO match_statistic
VALUES 
('P1','DT_01','MS_003', 10, 2,15),
('P2','DT_01','MS_003', 9, 2,3),
('P4','DT_01','MS_003', 8, 5,2),
('P5','DT_01','MS_003', 5, 9,10),
('P3','DT_01','MS_003', 4, 4,8);


UPDATE players
SET player_salary = player_salary * 1.2
WHERE player_position = 'Jungler';


DELETE FROM teams
WHERE owner_team IS NULL;



SELECT *
FROM players
WHERE player_salary BETWEEN 50000000 AND 150000000;


SELECT *
FROM matches
WHERE match_id = 'MS_007';


SELECT player_nickname as 'Biet danh', player_position as 'Vi tri thi dau'
FROM players as p, teams as t
WHERE p.team_id = t.team_id AND t.area = 'VIETNAM';
