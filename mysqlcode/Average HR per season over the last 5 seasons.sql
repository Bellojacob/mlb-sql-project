SELECT
    p.playerID,
    p.nameFirst,
    p.nameLast,
    SUM(b.HR) AS total_hr,
    COUNT(DISTINCT b.yearID) AS seasons_played,
    ROUND(
        SUM(b.HR)::numeric / COUNT(DISTINCT b.yearID),
        1
    ) AS avg_hr_per_season
FROM batting b
JOIN people p
    ON b.playerID = p.playerID
WHERE b.yearID >= 2021
GROUP BY
    p.playerID,
    p.nameFirst,
    p.nameLast
HAVING COUNT(DISTINCT b.yearID) = 5
ORDER BY avg_hr_per_season DESC
LIMIT 10;