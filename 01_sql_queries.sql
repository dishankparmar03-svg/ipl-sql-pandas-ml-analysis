PRAGMA table_info(deliveries);
PRAGMA table_info(matches);
SELECT DISTINCT batter FROM deliveries;
SELECT * FROM matches WHERE winner = 'Mumbai Indians';

SELECT date, team1, team2, winner
FROM matches
WHERE city = 'Mumbai' AND toss_decision = 'field';

SELECT winner FROM matches
WHERE winner IN ('Royal Challengers Bangalore','Chennai Super Kings');

SELECT DISTINCT winner FROM matches;

SELECT winner FROM matches
WHERE winner = 'Royal Challengers Bangalore' OR winner = 'Mumbai Indians' Or winner = 'Chennai Super Kings';

SELECT  winner,DATE,player_of_match FROM matches
WHERE player_of_match LIKE '%Kohli%'
AND winner NOT IN ('Royal Challengers Bangalore', 'Royal Challengers Bengaluru') ;

SELECT date, team1, team2, result_margin
FROM matches
WHERE result = 'runs'
ORDER BY result_margin DESC
LIMIT 5;

SELECT COUNT(*) AS 'numbers of wins by runs'
FROM matches
WHERE result = 'runs'
ORDER BY result_margin DESC
LIMIT 5;

SELECT SUM(total_runs) AS 'tournament total runs', AVG(total_runs) AS 'average runs per ball'
FROM deliveries;

SELECT winner, COUNT(*) AS number_of_wins
FROM matches
WHERE winner IS NOT NULL
GROUP BY winner
ORDER BY number_of_wins DESC;

SELECT batter, SUM(batsman_runs) AS total_batsman_runs
FROM deliveries
GROUP BY batter
ORDER BY total_batsman_runs DESC
LIMIT 10;

SELECT batter, SUM(batsman_runs) AS total_batter_runs
FROM deliveries
GROUP BY batter
HAVING total_batter_runs > 4000
ORDER BY total_batter_runs DESC;

SELECT m.venue, SUM(d.total_runs) AS runs_per_venue
FROM deliveries d
INNER JOIN matches m ON d.match_id = m.id
GROUP BY m.venue
ORDER BY runs_per_venue DESC;

SELECT id, team1, team2,toss_winner, winner,
	CASE
		WHEN toss_winner = winner THEN 'MATCH WON AND TOSS'
		ELSE 'MATCH WON, TOSS LOST'
	END AS toss_impact
FROM matches
WHERE winner IS NOT NULL
LIMIT 15;

WITH SixesCount AS (
  SELECT batter, COUNT(*) AS total_sixes
  FROM deliveries
  WHERE batsman_runs = 6
  GROUP BY batter
)
SELECT * FROM SixesCount 
WHERE total_sixes > 150 
ORDER BY total_sixes DESC;

SELECT batter, COUNT(*) AS total_sixes
FROM deliveries
WHERE batsman_runs = 6
GROUP BY batter
HAVING total_sixes > 150
ORDER BY total_sixes DESC;

CREATE TABLE top_batters AS
SELECT batter, SUM(batsman_runs) AS total_batsman_runs
FROM deliveries
GROUP BY batter
ORDER BY total_batsman_runs DESC;

UPDATE matches 
SET team1 = 'Royal Challengers Bengaluru'
WHERE team1 = 'Royal Challengers Bangalore';

UPDATE matches 
SET team2 = 'Royal Challengers Bengaluru'
WHERE team2 = 'Royal Challengers Bangalore';

UPDATE matches
SET
		team1 = CASE WHEN team1 = 'Royal Challengers Bangalore' THEN 'Royal Challengers Bengaluru' ELSE team1 END,
		team2 = CASE WHEN team2 = 'Royal Challengers Bangalore' THEN 'Royal Challengers Bengaluru' ELSE team2 END
WHERE 
team1 = 'Royal Challengers Bangalore' OR team2 = 'Royal Challengers Bangalore';