import { pool } from "../db.js";

export async function getAll() {
  const result = await pool.query(/*sql*/ `select artist_genre.artist_id,
      genres.id,
      genres.genre
    from artist_genre
    join genres on artist_genre.genre_id = genres.id
    order by genres.genre`);

  return result.rows;
}

export async function getByArtistId(artistId) {
  const result = await pool.query(
    /*sql*/ `select genres.id,
      genres.genre
    from artist_genre
    join genres on artist_genre.genre_id = genres.id
    where artist_genre.artist_id = $1
    order by genres.genre`,
    [artistId],
  );

  return result.rows;
}

export async function exists(artistGenre) {
  const result = await pool.query(
    /*sql*/ `select * from artist_genre
    where artist_id = $1 and genre_id = $2`,
    [artistGenre.artist_id, artistGenre.genre_id],
  );

  return result.rowCount > 0;
}

export async function addToArtistGenre(artistGenre) {
  const result = await pool.query(
    /*sql*/ `insert into artist_genre (artist_id, genre_id)
    values ($1, $2)
    returning *`,
    [artistGenre.artist_id, artistGenre.genre_id],
  );

  return result.rows[0];
}

export async function removeFromArtistGenre(artistGenre) {
  const result = await pool.query(
    /*sql*/ `delete from artist_genre
    where artist_id = $1 and genre_id = $2`,
    [artistGenre.artist_id, artistGenre.genre_id],
  );

  return result.rowCount;
}
