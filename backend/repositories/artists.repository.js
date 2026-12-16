import { pool } from "../db.js";

//udkommenteret for at benytte search via backenden
// export async function getAll() {
//   const result = await pool.query(/*sql*/ "SELECT * FROM artists order by artists.id");
//   return result.rows;
// }
export async function getAll(search = "", limit = 11, offset = 0) {
  const result = await pool.query(/*sql*/ `SELECT * FROM artists WHERE name ILIKE $1 ORDER BY id LIMIT $2 OFFSET $3`, [`%${search}%`, limit, offset]);
  return result.rows;
}

export async function getById(id) {
  const { rows } = await pool.query("SELECT * FROM artists WHERE id = $1", [id]);
  return rows[0];
}

export async function createArtist(artist) {
  const result = await pool.query(
    /*sql*/
    `INSERT INTO artists (name, country, bio)
     VALUES ($1, $2, $3)
     RETURNING *`,
    [artist.name, artist.country ?? null, artist.bio ?? null],
  );

  return result.rows[0];
}

export async function updateArtist(artist) {
  const result = await pool.query(
    /*sql*/
    `UPDATE artists
     SET name = $1, country = $2, bio = $3
     WHERE id = $4
     RETURNING *`,
    [artist.name, artist.country ?? null, artist.bio ?? null, artist.id],
  );

  return result.rows[0];
}

export async function hasConcerts(id) {
  const { rows } = await pool.query("SELECT 1 FROM concerts WHERE artist_id = $1 LIMIT 1", [id]);
  return rows.length > 0;
}

export async function deleteArtist(id) {
  await pool.query("DELETE FROM artist_genre WHERE artist_id = $1", [id]);
  const result = await pool.query("DELETE FROM artists WHERE id = $1", [id]);

  return result.rowCount;
}
