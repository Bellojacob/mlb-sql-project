-- Find the players with the most hits of all time (top 20)

-- Select first name, last name, and the sum of all their hits from each season
SELECT
	p.Namefirst,
	p.Namelast,
	SUM(b.h) as career_hits
-- Pull first name and last name from people table
FROM people p
-- Join batting table into the query to get the batting statistics
INNER JOIN batting b
	-- the mutual thing in common is their player ID, so join on that
	ON p.playerid = b.playerid
-- Put all rows of the same player into one group, then show the sum for that player
GROUP BY 
	p.playerid,
	p.Namefirst,
	p.Namelast
-- Show list in order of hits, highest first
ORDER BY career_hits DESC
-- Only show the top 20
LIMIT 20;