import { pool } from "../db.js";

export async function getAll() {
  const { rows } = await pool.query("SELECT * FROM stages ORDER BY id ASC ");
  return rows;
}

export async function getById(id) {
  const { rows } = await pool.query("SELECT * FROM stages WHERE id = $1", [id]);
  return rows[0];
}
