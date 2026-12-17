import * as concertsRepository from "../repositories/concerts.repository.js";
import * as artistsRepository from "../repositories/artists.repository.js";
import * as stagesRepository from "../repositories/stages.repository.js";
import HTTPError from "../error/HTTPError.js";

async function checkConcert(concert) {
  const artist = await artistsRepository.getById(concert.artist_id);
  if (!artist) throw new HTTPError(404, "Could not find artist with id: " + concert.artist_id);

  const stage = await stagesRepository.getById(concert.stage_id);
  if (!stage) throw new HTTPError(404, "Could not find stage with id: " + concert.stage_id);

  if (concert.ends_at && new Date(concert.ends_at) <= new Date(concert.starts_at)) throw new HTTPError(400, "Concert must end after it starts");

  const artistOverlaps = await concertsRepository.artistHasOverlap(concert);
  if (artistOverlaps) throw new HTTPError(409, "Artist already has a concert at this time");

  const stageOverlaps = await concertsRepository.stageHasOverlap(concert);
  if (stageOverlaps) throw new HTTPError(409, "Stage already has a concert at this time");
}

export async function createConcert(concert) {
  await checkConcert(concert);
  return concertsRepository.createConcert(concert);
}

export async function updateConcert(concert) {
  const existing = await concertsRepository.getById(concert.id);
  if (!existing) throw new HTTPError(404, "Could not find concert with id: " + concert.id);

  await checkConcert(concert);
  return concertsRepository.updateConcert(concert);
}
