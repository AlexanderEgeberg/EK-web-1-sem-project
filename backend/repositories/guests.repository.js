import { pool } from "../db.js";

export async function getAll() {
  const { rows } = await pool.query(/*sql*/ `select guests.id,
    guests.first_name,
    guests.last_name,
    guests.email,
    wristbands.type as wristband
    from guests
    left join wristbands
    on guests.wristband_id = wristbands.id
    order by guests.id`);

  return rows;
}

export async function getById(id) {
  const { rows } = await pool.query(
    /*sql*/ `select guests.id,
    guests.first_name,
    guests.last_name,
    guests.email,
    wristbands.type as wristband
    from guests
    left join wristbands
    on guests.wristband_id = wristbands.id
    where guests.id = $1`,
    [id],
  );

  return rows[0];
}

export async function createGuest(guest) {
  const result = await pool.query(
    /*sql*/ `insert into guests (first_name, last_name, email, wristband_id)
     values ($1, $2, $3, $4)
     returning id`,
    [guest.first_name, guest.last_name, guest.email, guest.wristband_id],
  );

  return getById(result.rows[0].id);
}

export async function updateGuest(guest) {
  const result = await pool.query(
    /*sql*/ ` UPDATE guests
     SET first_name = $1, last_name = $2, email = $3, wristband_id = $4
     WHERE id = $5
     RETURNING id`,
    [guest.first_name, guest.last_name, guest.email, guest.wristband_id, guest.id],
  );

  if (!result.rows[0]) return undefined;

  const updatedId = result.rows[0].id;

  return getById(updatedId);
}

export async function deleteGuest(id) {
  const result = await pool.query("DELETE FROM guests WHERE id = $1", [id]);

  return result.rowCount;
}

export async function getByEmail(email) {
  const { rows } = await pool.query(
    /*sql*/ `select guests.id,
    guests.first_name,
    guests.last_name,
    guests.email,
    wristbands.type as wristband
    from guests
    left join wristbands
    on guests.wristband_id = wristbands.id
    where guests.email = $1`,
    [email],
  );

  return rows[0];
}
