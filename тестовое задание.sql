# 1 
SELECT COUNT(DISTINCT user_id) as MAU
FROM audience;

# 2
SELECT AVG(dau)
FROM (
    SELECT COUNT(DISTINCT user_id) AS dau
    FROM audience
    GROUP BY date
) t;

# 3 
WITH first_day AS (
    SELECT DISTINCT user_id
    FROM audience
    WHERE date = '2023-11-01 00:00:00'
),
second_day AS (
    SELECT DISTINCT user_id
    FROM audience
    WHERE date = '2023-11-02 00:00:00'
)

SELECT COUNT(s.user_id) * 100.0 / COUNT(f.user_id) AS retention
FROM first_day f
LEFT JOIN second_day s
ON f.user_id = s.user_id;

# 5
SELECT COUNT(DISTINCT user_id) * 100.0 / (SELECT COUNT(DISTINCT user_id) FROM audience) as convertion
FROM audience
WHERE view_adverts > 0;

# 6 
SELECT SUM(view_adverts)/COUNT(DISTINCT user_id) as avg_view_adverts
FROM audience;
# 7
SELECT 
(1200.0 / 2000 * 100) - (500.0 / 2000 * 100) AS NPS;


