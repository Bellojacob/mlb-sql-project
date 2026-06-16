SELECT
    p.playerID,
    p.nameFirst,
    p.nameLast,
    SUM(b.HR) AS total_hr
FROM batting b
JOIN people p
    ON b.playerID = p.playerID
WHERE b.yearID >= 2021
GROUP BY
    p.playerID,
    p.nameFirst,
    p.nameLast
ORDER BY total_hr DESC
LIMIT 10;