WITH top_10_hr AS (
    SELECT
        b.playerID,
        SUM(b.HR) AS total_hr
    FROM batting b
    WHERE b.yearID >= 2021
    GROUP BY b.playerID
    ORDER BY total_hr DESC
    LIMIT 10
)

SELECT
    p.nameFirst,
    p.nameLast,
    b.yearID,
    SUM(b.HR) AS season_hr
FROM batting b
JOIN top_10_hr t
    ON b.playerID = t.playerID
JOIN people p
    ON b.playerID = p.playerID
WHERE b.yearID >= 2021
GROUP BY
    p.playerID,
    p.nameFirst,
    p.nameLast,
    b.yearID
ORDER BY
    season_hr DESC;