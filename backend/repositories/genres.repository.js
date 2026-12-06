import { pool } from "../db.js";

export const getAll = async () => {
  const { rows } = await pool.query("SELECT * FROM genres ORDER BY id ASC");
  return rows;
};

export const getById = async (id) => {
  const { rows } = await pool.query("SELECT * FROM genres WHERE id = $1", [id]);
  return rows[0];
};

export async function createGenre(genre) {
  const result = await pool.query(
    /*sql*/
    `INSERT INTO genres (genre)
     VALUES ($1)
     RETURNING *`,
    [genre.genre],
  );

  return result.rows[0];
}

export async function updateGenre(genre) {
  const result = await pool.query(
    /*sql*/
    `UPDATE genres
     SET genre = $1
     WHERE id = $2
     RETURNING *`,
    [genre.genre, genre.id],
  );

  return result.rows[0];
}

export async function hasArtists(id) {
  const { rows } = await pool.query(
    "SELECT 1 FROM artist_genre WHERE genre_id = $1 LIMIT 1",
    [id],
  );
  return rows.length > 0;
}

export async function deleteGenre(id) {
  const result = await pool.query("DELETE FROM genres WHERE id = $1", [id]);

  return result.rowCount;
}
