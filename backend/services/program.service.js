import * as guestsRepository from "../repositories/guests.repository.js";
import * as concertsRepository from "../repositories/concerts.repository.js";
import * as programRepository from "../repositories/programs.repository.js";
import HTTPError from "../error/HTTPError.js";

export async function addToProgram(guest_id, concert_id) {
  const guest = await guestsRepository.getById(guest_id);
  if (!guest) throw new HTTPError(404, "Could not find guest with id: " + guest_id);

  const concert = await concertsRepository.getById(concert_id);
  if (!concert)
    throw new HTTPError(404, "Could not find concert with id: " + concert_id);

  const alreadyInProgram = await programRepository.exists(guest_id, concert_id);
  if (alreadyInProgram)
    throw new HTTPError(409, "Concert is already in the program");

  if (new Date(concert.starts_at) <= new Date())
    throw new HTTPError(409, "Concert has already started");

  const overlaps = await programRepository.hasOverlap(guest_id, concert_id);
  if (overlaps)
    throw new HTTPError(
      409,
      "Concert overlaps with another concert in the program",
    );

  // wristband skal gælde på koncertens dag
  // når databasen ved, hvilke dage hvert wristband gælder

  return programRepository.addToProgram(guest_id, concert_id);
}
