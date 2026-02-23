-- ranks all tracks in each album by length from the longest to the shrotest

SELECT 
    artists.Name AS ArtistName,
    albums.Title AS AlbumTitle,
    tracks.Name AS TrackName,
    tracks.Milliseconds,
    -- partition will divide it 
    -- desc so its descendingby its rank
    RANK() OVER (PARTITION BY albums.AlbumId ORDER BY tracks.Milliseconds DESC) AS LengthRankOnAlbum
FROM artists
JOIN albums ON artists.ArtistId = albums.ArtistId
JOIN tracks ON albums.AlbumId = tracks.AlbumId;