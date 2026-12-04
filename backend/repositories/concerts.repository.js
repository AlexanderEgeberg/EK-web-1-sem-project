import { pool } from "../db.js";

export const getAll = async () => {
  const { rows } = await pool.query("SELECT * FROM concerts ORDER BY id ASC ");
  return rows;
};

export const getById = async (id) => {
  const { rows } = await pool.query("SELECT * FROM concerts WHERE id = $1", [
    id,
  ]);
  return rows[0];
};

export async function createConcert(concert) {
  const result = await pool.query(
    /*sql*/
    `INSERT INTO concerts (artist_id, stage_id, starts_at, ends_at)
     VALUES ($1, $2, $3, $4)
     RETURNING *`,
    [
      concert.artist_id,
      concert.stage_id,
      concert.starts_at,
      concert.ends_at ?? null,
    ],
  );

  return result.rows[0];
}

export async function updateConcert(concert) {
  const result = await pool.query(
    /*sql*/
    `UPDATE concerts
     SET artist_id = $1, stage_id = $2, starts_at = $3, ends_at = $4
     WHERE id = $5
     RETURNING *`,
    [
      concert.artist_id,
      concert.stage_id,
      concert.starts_at,
      concert.ends_at ?? null,
      concert.id,
    ],
  );

  return result.rows[0];
}

export async function isInAnyProgram(id) {
  const { rows } = await pool.query(
    "SELECT 1 FROM program WHERE concert_id = $1 LIMIT 1",
    [id],
  );
  return rows.length > 0;
}

export async function deleteConcert(id) {
  const result = await pool.query("DELETE FROM concerts WHERE id = $1", [id]);

  return result.rowCount;
}
