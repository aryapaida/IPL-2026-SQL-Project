-- Show players with their teams

SELECT p.player_name, t.team_name
FROM Players p
JOIN Teams t
ON p.team_id = t.team_id;


-- IPL Points Table Standings

SELECT 
    t.team_name,
    p.matches_played,
    p.wins,
    p.losses,
    p.points,
    p.net_run_rate
FROM Points_Table p
JOIN Teams t
ON p.team_id = t.team_id
ORDER BY p.points DESC, p.net_run_rate DESC;


-- Orange Cap Query

SELECT 
    p.player_name,
    SUM(s.runs) AS total_runs
FROM Scores s
JOIN Players p
ON s.player_id = p.player_id
GROUP BY p.player_name
ORDER BY total_runs DESC;


-- Purple Cap Query

SELECT 
    p.player_name,
    SUM(s.wickets) AS total_wickets
FROM Scores s
JOIN Players p
ON s.player_id = p.player_id
GROUP BY p.player_name
ORDER BY total_wickets DESC;


-- Teams with more than 1 win

SELECT 
    t.team_name,
    p.wins
FROM Points_Table p
JOIN Teams t
ON p.team_id = t.team_id
GROUP BY t.team_name, p.wins
HAVING p.wins > 1;


-- Highest Run Scorer using Subquery

SELECT player_name
FROM Players
WHERE player_id = (
    SELECT player_id
    FROM Scores
    GROUP BY player_id
    ORDER BY SUM(runs) DESC
    LIMIT 1
);


-- Highest Wicket Taker using Subquery

SELECT player_name
FROM Players
WHERE player_id = (
    SELECT player_id
    FROM Scores
    GROUP BY player_id
    ORDER BY SUM(wickets) DESC
    LIMIT 1
);


-- Players scoring above average runs

SELECT p.player_name, s.runs
FROM Scores s
JOIN Players p
ON s.player_id = p.player_id
WHERE s.runs > (
    SELECT AVG(runs)
    FROM Scores
);


-- Teams above average points

SELECT t.team_name, p.points
FROM Points_Table p
JOIN Teams t
ON p.team_id = t.team_id
WHERE p.points > (
    SELECT AVG(points)
    FROM Points_Table
);