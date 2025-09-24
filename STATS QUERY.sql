use football_stats_and_analysis;

-- QUERY 1 - VIEW ALL MATCH RECORDS
select * from all_matches limit 2000;

-- QUERY 2 - COUNT TOTAL MATCHES PLAYED
SELECT COUNT(*) AS total_matches FROM all_matches;

-- QUERY 3 - LIST ALL DISTINCT COMPETETION NAME
SELECT DISTINCT competition_name FROM all_matches;

-- QUERY 4 - MATCHES PLAYED IN SPECIFIC SEASON
SELECT * FROM all_matches WHERE season = '2023/2024';

-- QUERY 5 - COUNT MATCHES FOR EACH COMPETETION
SELECT competition_name, COUNT(*) AS total_matches
FROM all_matches
GROUP BY competition_name;

-- QUERY 6 - TOTAL GOALS IN EACH MATCHES
SELECT match_id, (fulltime_home + fulltime_away) AS total_goals
FROM all_matches;

-- QUERY 7 - MATCHES WHERE HOME TEAM SCORED MORE THAN 3 GOALS
SELECT competition_code, competition_name, matchday,date_utc,
home_team_id, home_team, away_team_id, away_team, fulltime_home 
FROM all_matches
WHERE fulltime_home > 3;

-- QUERY 8 - MATCHES ENDED IN A DRAW
SELECT * FROM all_matches
WHERE fulltime_home = fulltime_away;

-- QUERY 9 - FIND THE HIGHEST GOAL SCORING MATCH
SELECT match_id, (fulltime_home + fulltime_away) AS total_goals
FROM all_matches
ORDER BY total_goals DESC
LIMIT 1;

-- QUERY 10 - TOTAL MATCHES PER REFEREE
SELECT referee, COUNT(*) AS matches_handled
FROM all_matches
GROUP BY referee;

-- QUERY 11 - MATCHES PLAYED BY A SPECIFIC TEAM
SELECT * FROM all_matches
WHERE home_team = 'FC Barcelona' OR away_team = 'FC Barcelona';

-- QUERY 12 - AVERAGE GOALS SCORED BY HOME TEAMS
SELECT AVG(fulltime_home) AS avg_home_goals FROM all_matches;

-- QUERY 13 - AVERAGE GOALS SCORED BY AWAY TEAMS
SELECT AVG(fulltime_away) AS avg_away_goals FROM all_matches;

-- QUERY 14 - LIST ALL MATCHES WITH GOAL DIFFERENCE > 2
SELECT * FROM all_matches
WHERE ABS(goal_difference) > 2;

-- QUERY 15 - MATCHES ORDERED BY DATE
SELECT * FROM all_matches
ORDER BY date_utc ASC;

-- QUERY 16 - NUMBER OF MATCHES PER MATCHDAY
SELECT matchday, COUNT(*) AS matches_count
FROM all_matches
GROUP BY matchday;

-- QUERY 17 - MATCHES THAT WHERE POSTPONED
SELECT * FROM all_matches
WHERE status = 'Postponed';

-- QUERY 18 - HOME TEAM WITH THE MOST WINS
SELECT home_team, COUNT(*) AS wins
FROM all_matches
WHERE fulltime_home > fulltime_away
GROUP BY home_team
ORDER BY wins DESC;

-- QUERY 19 - AWAY TEAM WITH THE MOST WINS
SELECT away_team, COUNT(*) AS wins
FROM all_matches
WHERE fulltime_away > fulltime_home
GROUP BY away_team
ORDER BY wins DESC;

-- QUERY 22 - MATCHES IN LALIGA WITH SAME DATE AS CHAMPIONS LEAGUE
SELECT * 
FROM premier_laliga
WHERE date_utc IN (SELECT date_utc FROM champions_league);

-- QUERY 23 - MATCHES WITH HOME TEAM GOALS ABOVE THE AVERAGE GOALS ACROSS ALL MATCHES
SELECT * 
FROM all_matches
WHERE fulltime_home > (SELECT AVG(fulltime_away) FROM all_matches);

-- QUERY 24 - MATCHES WITH HALF_TIME LEAD AND FULL_TIME LOSS
SELECT * FROM all_matches
WHERE (halftime_home > halftime_away AND fulltime_home < fulltime_away)
OR (halftime_away > halftime_home AND fulltime_away < fulltime_home);

-- QUERY 25 - MAXIMUM GOAL DIFFERENCE IN A MATCH
SELECT MAX(ABS(goal_difference)) AS max_goal_diff FROM all_matches;

-- QUERY 26 - HIGHEST AVERAGE GOALS IN A COMPETITION
SELECT competition_name, AVG(fulltime_home + fulltime_away) AS avg_goals
FROM all_matches
GROUP BY competition_name
ORDER BY avg_goals DESC
LIMIT 1;

-- QUERY 27 - TO CHECK IF MATCHES ON THE SAME DATE ACROSS ALL 3 DATASET
SELECT pl.match_id AS premier_match, cl.match_id AS champions_match, sbl.match_id AS seria_match, pl.date_utc
FROM premier_laliga pl
JOIN champions_league cl ON pl.date_utc = cl.date_utc
JOIN seria_bundesliga_ligue1 sbl ON pl.date_utc = sbl.date_utc;

-- QUERY 28 - RANK MATCHES BY TOTAL GOALS IN EACH COMPETITION
SELECT match_id, competition_name, total_goals,
RANK() OVER (PARTITION BY competition_name ORDER BY total_goals DESC) AS goal_rank
FROM all_matches;

-- QUERY 29 - PERCENTAGE OF TOTAL GOALS IN EACH COMPETION
SELECT match_id, competition_name, total_goals,
ROUND(100 * total_goals / SUM(total_goals) OVER (PARTITION BY competition_name), 2) AS goal_percentage
FROM all_matches;

-- QUERY 30 - MATCHES WITH CUMALATIVE POINTS BY COMPETITION
SELECT competition_name, match_id, date_utc,
SUM(CASE WHEN match_outcome = 'Home Win' THEN 3 WHEN match_outcome = 'Draw' THEN 1 ELSE 0 END) 
OVER (PARTITION BY competition_name ORDER BY date_utc) AS cumulative_points
FROM all_matches;

-- -------------------------------------------THANK YOU ---------------------------------------------------------