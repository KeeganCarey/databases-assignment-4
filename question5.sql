SELECT DISTINCT artists.Name AS ArtistName
FROM artists
INNER JOIN albums ON artists.ArtistId = albums.ArtistId
-- the percent makes it so it can be anything in front or behind
WHERE LOWER(albums.Title) LIKE '%symphony%'AND artists.Name IS NOT NULL;