-- with lets you build the table first so this is te table that im building
WITH ArtistMpegCounts AS (
    SELECT artists.ArtistId
    FROM artists
    -- join them to get access to the media types
    INNER JOIN albums ON artists.ArtistId = albums.ArtistId
    INNER JOIN tracks ON albums.AlbumId = tracks.AlbumId
    INNER JOIN media_types ON tracks.MediaTypeId = media_types.MediaTypeId
    WHERE media_types.Name LIKE '%MPEG%'
    GROUP BY artists.ArtistId

    -- sort by count >= 10
    HAVING COUNT(tracks.TrackId) >= 10
)

SELECT COUNT(*) AS NumberOfArtists 
FROM ArtistMpegCounts;
-- then i use the table I build to get the count