
-- Q32

SELECT MIN(fifa_rank) AS AグループのFIFAランク最上位
FROM countries
WHERE group_name = 'A';


-- Q33

SELECT SUM(fifa_rank) AS CグループのFIFAランクの合計値
FROM countries
WHERE group_name = 'C';


-- Q34

SELECT 
    team_name AS 所属,
    player_name AS 選手名,
    uniform_num AS 背番号
FROM players;


-- Q35

SELECT 
    t.name AS 国名,
    p.name AS 選手名,
    g.goal_time AS 得点時間
FROM goals g
JOIN players p ON g.player_id = p.id
JOIN teams t ON p.team_id = t.id
WHERE g.player_id IS NOT NULL;


-- Q36

SELECT 
    g.goal_time AS ゴール時間,
    p.name AS 選手名
FROM goals g
LEFT JOIN players p ON g.player_id = p.id;


-- Q37

SELECT 
    g.goal_time,
    p.name
FROM goals g
RIGHT JOIN players p
    ON g.player_id = p.player_id;


-- Q38


SELECT 
    c.country_name,
    g.goal_time,
    p.position,
    IFNULL(p.name, 'オウンゴール') AS player_name
FROM goals g
LEFT JOIN players p 
    ON g.player_id = p.player_id
LEFT JOIN countries c 
    ON p.country_id = c.country_id;



-- Q39

SELECT kickoff, my_country, enemy_country
FROM matches;
