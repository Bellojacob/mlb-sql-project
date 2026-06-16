-- Find the best career batting averages (top 10)

SELECT 
	p.namefirst,
	p.namelast,
	SUM(b.h) as h_total,
	SUM(b.ab) as ab_total,
	ROUND (
		SUM (b.h)::numeric / NULLIF(SUM(b.ab), 0), 3
	) AS career_ba

	FROM batting b
	JOIN people p
		ON b.playerid = p.playerid
	GROUP BY
		p.playerid,
		p.namefirst,
		p.namelast
	HAVING SUM(b.ab) >= 3000
	ORDER BY career_ba DESC;