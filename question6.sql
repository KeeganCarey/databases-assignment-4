SELECT DISTINCT artists.Name AS ArtistName
FROM artists
-- link by artists
INNER JOIN albums ON artists.ArtistId = albums.ArtistId
-- then link to tracks
INNER JOIN tracks ON albums.AlbumId = tracks.AlbumId
-- then link to the media types
INNER JOIN media_types ON tracks.MediaTypeId = media_types.MediaTypeId
-- and playlist tracks
INNER JOIN playlist_track ON tracks.TrackId = playlist_track.TrackId
INNER JOIN playlists ON playlist_track.PlaylistId = playlists.PlaylistId

-- filter for MPEG and the two playlists 
WHERE media_types.Name LIKE '%MPEG%' AND playlists.Name IN ('Brazilian Music', 'Grunge') 
-- also make sure not null
AND artists.Name IS NOT NULL;