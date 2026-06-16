-- Find the top homerun hitters of all time (top 10)

SELECT 
	p.namefirst,
	p.namelast,
	SUM(b.hr) as hr_total
FROM people p
INNER JOIN batting b
ON p.playerid = b.playerid
GROUP BY
	p.playerid,
	p.namefirst,
	p.namelast
ORDER BY
	hr_total DESC
LIMIT 10;