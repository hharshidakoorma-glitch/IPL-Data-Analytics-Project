CREATE DATABASE ipl_project;
USE ipl_project;
SHOW DATABASES;
CREATE TABLE ipl_matches ( 

    id INT PRIMARY KEY,
    season VARCHAR(20),
    city VARCHAR(100),
    date DATE,
    match_type VARCHAR(50),
    player_of_match VARCHAR(100),
    venue VARCHAR(200),
    team1 VARCHAR(100),
    team2 VARCHAR(100),
    toss_winner VARCHAR(100),
    toss_decision VARCHAR(20),
    winner VARCHAR(100),
    result VARCHAR(50),
    result_margin FLOAT,
    target_runs FLOAT,
    target_overs FLOAT,
    super_over VARCHAR(10),
    method VARCHAR(50),
    umpire1 VARCHAR(100),
    umpire2 VARCHAR(100)

);
SHOW TABLES;
DESC  ipl_matches;
/*================================================================
PART 1: BASIC SQL EXPLORATION
==============================================================*/
/*Select total matches*/

SELECT COUNT(*)FROM ipl_matches;
SELECT COUNT(*) AS tota_matches
FROM ipl_matches;

/* DISPLAY THE FIRST 10 RECORD*/

SELECT* FROM ipl_matches
LIMIT 10;

/*CHECK ALL COLUMNS AND DATA TYPES*/
DESC ipl_matches;

/* FIND ALL IPL SEASONS*/

SELECT DISTINCT season
FROM ipl_matches
ORDER BY season;

/*find the total number of seasons*/

SELECT COUNT(DISTINCT season) AS total_seasons
FROM ipl_matches;

/*find the date range of the dataset*/
SELECT
    MIN(date) AS first_match,
    MAX(date) AS last_match
FROM ipl_matches;

/* PART 2: DATA QUALITY ANALYSIS*/
/* CHECK MISSING VALUES*/
SELECT
    COUNT(*) AS total_records,
    SUM(city IS NULL) AS missing_city,
    SUM(winner IS NULL) AS missing_winner,
    SUM(player_of_match IS NULL) AS missing_player,
    SUM(venue IS NULL) AS missing_venue
FROM ipl_matches;

/*CHECK DUPLICATE  MATCH ID*/
SELECT id, COUNT(*) AS duplicate_count
FROM ipl_matches
GROUP BY id
HAVING COUNT(*) > 1;

/*PART:3 IPL BUSINESS ANALYSIS*/
/*Number of matches played in each season*/
SELECT
    season,
    COUNT(*) AS total_matches
FROM ipl_matches
GROUP BY season
ORDER BY season;

/*find the most successful team*/
SELECT
    winner,
    COUNT(*) AS total_wins
FROM ipl_matches
WHERE winner IS NOT NULL
GROUP BY winner
ORDER BY total_wins DESC;

/* Find the most popular venues*/
SELECT
    venue,
    COUNT(*) AS matches_played
FROM ipl_matches
GROUP BY venue
ORDER BY matches_played DESC
LIMIT 10;

/* Find the most successful toss winners*/
SELECT
    toss_winner,
    COUNT(*) AS toss_wins
FROM ipl_matches
WHERE toss_winner IS NOT NULL
GROUP BY toss_winner
ORDER BY toss_wins DESC;

/*Does winning the toss help win the match? */
SELECT
    COUNT(*) AS total_matches,
    SUM(toss_winner = winner) AS matches_won_after_winning_toss,
    ROUND(
        SUM(toss_winner = winner) * 100.0 / COUNT(*),
        2
    ) AS toss_to_match_win_percentage
FROM ipl_matches
WHERE toss_winner IS NOT NULL
AND winner IS NOT NULL;

/*Batting or fielding first?*/
SELECT
    toss_decision,
    COUNT(*) AS total_matches
FROM ipl_matches
GROUP BY toss_decision
ORDER BY total_matches DESC;

/*Most valuable players (Player of the Match awards) */
SELECT
    player_of_match,
    COUNT(*) AS awards
FROM ipl_matches
WHERE player_of_match IS NOT NULL
GROUP BY player_of_match
ORDER BY awards DESC
LIMIT 10;

/* Matches decided by super overs*/
SELECT
    COUNT(*) AS super_over_matches
FROM ipl_matches
WHERE super_over = 'Y';

/*Average winning margin*/
SELECT
    AVG(result_margin) AS average_result_margin,
    MAX(result_margin) AS highest_result_margin
FROM ipl_matches
WHERE result_margin IS NOT NULL;

/*Part 4: Advanced SQL analysis*/
/* Match distribution by match type*/
SELECT
    match_type,
    COUNT(*) AS total_matches
FROM ipl_matches
GROUP BY match_type
ORDER BY total_matches DESC;

/*Season-wise winning teams */
SELECT
    season,
    winner,
    COUNT(*) AS total_wins
FROM ipl_matches
WHERE winner IS NOT NULL
GROUP BY season, winner
ORDER BY season, total_wins DESC;

/* Toss decision and match outcome*/
SELECT
    toss_decision,
    COUNT(*) AS total_matches,
    SUM(toss_winner = winner) AS matches_won
FROM ipl_matches
WHERE toss_winner IS NOT NULL
AND winner IS NOT NULL
GROUP BY toss_decision;

/*Top 10 players with the most Player of the Match awards */
SELECT
    player_of_match,
    COUNT(*) AS total_awards
FROM ipl_matches
WHERE player_of_match IS NOT NULL
GROUP BY player_of_match
ORDER BY total_awards DESC
LIMIT 10;

SELECT
    winner,
    COUNT(*) AS total_wins
FROM ipl_matches
WHERE winner IS NOT NULL
GROUP BY winner
ORDER BY total_wins DESC
LIMIT 5;

SELECT
    toss_decision,
    COUNT(*) AS total_matches
FROM ipl_matches
GROUP BY toss_decision;

SELECT
    venue,
    COUNT(*) AS total_matches
FROM ipl_matches
GROUP BY venue
ORDER BY total_matches DESC
LIMIT 10;

SELECT
    venue,
    COUNT(*) AS total_matches
FROM ipl_matches
WHERE venue IS NOT NULL
GROUP BY venue
ORDER BY total_matches DESC
LIMIT 10;