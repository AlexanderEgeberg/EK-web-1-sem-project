import { pool } from "../db.js";

export async function getByGuestId(guestId) {
  const result = await pool.query(
    /*sql*/ `select concerts.id,
      concerts.starts_at,
      concerts.ends_at,
      artists.name as artist,
      stages.name as stage
    from program
    join concerts on program.concert_id = concerts.id
    join artists on concerts.artist_id = artists.id
    join stages on concerts.stage_id = stages.id
    where program.guest_id = $1
    order by concerts.starts_at`,
    [guestId],
  );

  return result.rows;
}

export async function exists(programItem) {
  const result = await pool.query(
    /*sql*/ `select * from program
    where guest_id = $1 and concert_id = $2`,
    [programItem.guest_id, programItem.concert_id],
  );

  return result.rows.length > 0;
}

export async function hasOverlap(programItem) {
  const result = await pool.query(
    /*sql*/ `select existing.id
    from program
    join concerts as existing on program.concert_id = existing.id
    join concerts as new_concert on new_concert.id = $2
    where program.guest_id = $1
      and existing.starts_at < new_concert.ends_at
      and existing.ends_at > new_concert.starts_at`,
    [programItem.guest_id, programItem.concert_id],
  );

  return result.rows.length > 0;
}

export async function addToProgram(programItem) {
  const result = await pool.query(
    /*sql*/ `insert into program (guest_id, concert_id)
    values ($1, $2)
    returning *`,
    [programItem.guest_id, programItem.concert_id],
  );

  return result.rows[0];
}

export async function removeFromProgram(programItem) {
  const result = await pool.query(
    /*sql*/ `delete from program
    where guest_id = $1 and concert_id = $2`,
    [programItem.guest_id, programItem.concert_id],
  );

  return result.rowCount;
}
