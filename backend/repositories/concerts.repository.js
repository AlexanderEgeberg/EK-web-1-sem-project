import { pool } from "../db.js";

export async function getAll(search = "", date = null, limit = 6, offset = 0) {
  const result = await pool.query(
    /*sql*/ `select concerts.id,
      concerts.artist_id,
      concerts.stage_id,
      concerts.starts_at,
      concerts.ends_at,
      artists.name as artist,
      stages.name as stage
    from concerts
    join artists on concerts.artist_id = artists.id
    join stages on concerts.stage_id = stages.id
    where artists.name ILIKE $1
      and ($2::date is null or concerts.starts_at::date = $2)
    order by concerts.starts_at, concerts.id
    limit $3 offset $4`,
    [`%${search}%`, date, limit, offset],
  );

  return result.rows;
}

export async function getById(id) {
  const result = await pool.query(
    /*sql*/ `select concerts.id,
      concerts.artist_id,
      concerts.stage_id,
      concerts.starts_at,
      concerts.ends_at,
      artists.name as artist,
      stages.name as stage
    from concerts
    join artists on concerts.artist_id = artists.id
    join stages on concerts.stage_id = stages.id
    where concerts.id = $1`,
    [id],
  );

  return result.rows[0];
}

export async function getByArtistId(artistId) {
  const result = await pool.query(
    /*sql*/ `select concerts.id,
      concerts.artist_id,
      concerts.stage_id,
      concerts.starts_at,
      concerts.ends_at,
      stages.name as stage
    from concerts
    join stages on concerts.stage_id = stages.id
    where concerts.artist_id = $1
    order by concerts.starts_at`,
    [artistId],
  );

  return result.rows;
}

export async function createConcert(concert) {
  const result = await pool.query(
    /*sql*/
    `INSERT INTO concerts (artist_id, stage_id, starts_at, ends_at)
     VALUES ($1, $2, $3, $4)
     RETURNING *`,
    [concert.artist_id, concert.stage_id, concert.starts_at, concert.ends_at ?? null],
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
    [concert.artist_id, concert.stage_id, concert.starts_at, concert.ends_at ?? null, concert.id],
  );

  return result.rows[0];
}

export async function isInAnyProgram(id) {
  const { rows } = await pool.query("SELECT 1 FROM program WHERE concert_id = $1 LIMIT 1", [id]);
  return rows.length > 0;
}

export async function deleteConcert(id) {
  const result = await pool.query("DELETE FROM concerts WHERE id = $1", [id]);

  return result.rowCount;
}

export async function artistHasOverlap(concert) {
  const result = await pool.query(
    /*sql*/ `select id from concerts
    where artist_id = $1
      and starts_at < $3
      and ends_at > $2
      and id <> $4`,
    [concert.artist_id, concert.starts_at, concert.ends_at, concert.id ?? 0],
  );

  return result.rows.length > 0;
}

export async function stageHasOverlap(concert) {
  const result = await pool.query(
    /*sql*/ `select id from concerts 
      where stage_id=$1 
      and starts_at <$3 
      and ends_at >$2 
      and id<>$4`,
    [concert.stage_id, concert.starts_at, concert.ends_at, concert.id ?? 0],
  );
  return result.rows.length > 0;
}
