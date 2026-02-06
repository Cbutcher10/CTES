-- Write a CTE called top_gold_winter to find the top 5 gold-medal-winning countries for Winter Olympics.
-- Query the CTE to select countries and their medal counts where gold medals won are ≥ 5.

WITH top_gold_winter AS (
SELECT
wg.country_id,
c.country,
SUM(COALESCE(wg.gold, 0)) AS total_gold
FROM winter_games AS wg
JOIN countries AS c
ON wg.country_id = c.id
GROUP BY wg.country_id, c.country
ORDER BY total_gold DESC
LIMIT 5
)
SELECT *
FROM top_gold_winter;

WITH top_gold_winter AS (
SELECT
wg.country_id,
c.country,
SUM(COALESCE(wg.gold, 0)) AS total_gold
FROM winter_games AS wg
JOIN countries AS c
ON wg.country_id = c.id
GROUP BY wg.country_id, c.country
ORDER BY total_gold DESC
LIMIT 5
)
SELECT country, total_gold
FROM top_gold_winter
WHERE total_gold >= 5;

-- Write a CTE called tall_athletes to find athletes taller than the average height for athletes in the database.
-- Query the CTE to return only female athletes over age 30 who meet the criteria.
WITH tall_athletes AS (
SELECT
id,
name,
height
FROM athletes
WHERE height >
(SELECT AVG(height) FROM athletes)
)
SELECT *
FROM tall_athletes;

WITH tall_athletes AS (
SELECT
id,
name,
gender,
age,
height
FROM athletes
WHERE height > (
SELECT AVG(height)
FROM athletes
)
)
SELECT *
FROM tall_athletes
WHERE gender = 'F'
AND age > 30;

-- Write a CTE called tall_over30_female_athletes for the results of Exercise 2.
WITH tall_over30_female_athletes AS (
SELECT
id,
name,
gender,
age,
height
FROM athletes
WHERE height > (
SELECT AVG(height)
FROM athletes
)
AND gender = 'F'
AND age > 30
)
SELECT *
FROM tall_over30_female_athletes;

WITH tall_over30_female_athletes AS (
SELECT
id,
name,
gender,
age,
height,
weight
FROM athletes
WHERE height > (
SELECT AVG(height)
FROM athletes
)
AND gender = 'F'
AND age > 30
)
SELECT AVG(weight) AS avg_weight
FROM tall_over30_female_athletes;
