import { pool } from "../db.js";

export const getAll = async () => {
  const { rows } = await pool.query("SELECT * FROM artists ORDER BY id ASC ");
  return rows;
};

export const getById = async (id) => {
  const { rows } = await pool.query("SELECT * FROM artists WHERE id = $1", [
    id,
  ]);
  return rows[0];
};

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
  const { rows } = await pool.query(
    "SELECT 1 FROM concerts WHERE artist_id = $1 LIMIT 1",
    [id],
  );
  return rows.length > 0;
}

export async function deleteArtist(id) {
  const result = await pool.query("DELETE FROM artists WHERE id = $1", [id]);

  return result.rowCount;
}
