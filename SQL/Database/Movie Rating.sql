# Write your MySQL query statement below
WITH C_RATING AS(
    SELECT
        u.name,
        count(rating) AS count_rating
    FROM
        MovieRating mr
    JOIN
        Users u
        ON u.user_id=mr.user_id
    GROUP BY
        u.name
    ORDER BY 
        count(rating) DESC, u.name
    LIMIT 1
),
M_RATING AS(
    SELECT
        m.title,
        avg(rating) OVER(Partition by m.title) AS avg_rating
    FROM 
        MovieRating mr
    JOIN 
        Movies m
        ON m.movie_id = mr.movie_id
    WHERE
        created_at >='2020-02-1' AND created_at <'2020-03-01'
    ORDER BY
        avg_rating DESC, title ASC
    LIMIT 1
)

SELECT 
    name AS results
FROM 
    C_RATING
UNION ALL
SELECT 
   title
FROM 
    M_RATING
