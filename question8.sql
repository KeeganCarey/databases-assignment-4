SELECT playlists.PlaylistId, playlists.Name, ROUND(SUM(t.Milliseconds) / 3600000.0, 2) AS LengthInHours
FROM playlists
INNER JOIN playlist_track ON playlists.PlaylistId = playlist_track.PlaylistId
INNER JOIN tracks ON playlist_track.TrackId = tracks.TrackId
-- make sure its not null
WHERE playlists.Name IS NOT NULL
GROUP BY playlists.PlaylistId, playlists.Name

-- 3600000 milliseconds in an hour
HAVING SUM(tracks.Milliseconds) / 3600000.0 > 2;