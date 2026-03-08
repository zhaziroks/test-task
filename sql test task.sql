create database test_task;

USE test_task;

CREATE TABLE audience_data (
    user_id BIGINT,
    date DATE,
    view_adverts INT
);

SELECT *
FROM audience_data
LIMIT 10;

SELECT * FROM listers;

#MAU

SELECT COUNT(DISTINCT user_id) AS MAU
FROM audience_data
WHERE date BETWEEN '2023-11-01' AND '2023-11-30';

#DAU

SELECT 
date,
COUNT(DISTINCT user_id) AS DAU
FROM audience_data
WHERE date BETWEEN '2023-11-01' AND '2023-11-30'
GROUP BY date
ORDER BY date;

SELECT AVG(dau) AS avg_dau
FROM (
    SELECT 
    date,
    COUNT(DISTINCT user_id) AS dau
    FROM audience_data
    WHERE date BETWEEN '2023-11-01' AND '2023-11-30'
    GROUP BY date
) t;


#Retention

WITH day1 AS (
    SELECT DISTINCT user_id
    FROM audience_data
    WHERE date = '2023-11-01'
),

day2 AS (
    SELECT DISTINCT user_id
    FROM audience_data
    WHERE date = '2023-11-02'
)

SELECT
COUNT(day2.user_id) / COUNT(day1.user_id) AS retention
FROM day1
LEFT JOIN day2
ON day1.user_id = day2.user_id;


#Конверсия за ноябрь

SELECT
COUNT(DISTINCT CASE 
WHEN view_adverts > 0 THEN user_id END) /
COUNT(DISTINCT user_id) AS conversion
FROM audience_data
WHERE date BETWEEN '2023-11-01' AND '2023-11-30';

#среднее количество просмотров рекламы за ноябрь на польователя 
SELECT AVG(user_ads) AS avg_ads_per_user
FROM (
    SELECT 
    user_id,
    SUM(view_adverts) AS user_ads
    FROM audience_data
    WHERE date BETWEEN '2023-11-01' AND '2023-11-30'
    GROUP BY user_id
) t;

#средний доход с листерами по датасету

SELECT AVG(revenue) AS avg_income
FROM listers;

