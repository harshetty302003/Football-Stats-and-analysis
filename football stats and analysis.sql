-- ---------------------------------         SQL PROJECT        ----------------------------------------------
-- ------------------------------     FOOTBALL STATS AND ANALYSIS     ----------------------------------------

create database football_stats_and_analysis;
use football_stats_and_analysis;

show tables;
desc all_matches;

CREATE TABLE ALL_MATCHES as
SELECT * FROM premier_laliga
UNION ALL
SELECT * FROM champions_league
UNION ALL
SELECT * FROM seria_bundesliga_ligue1;
