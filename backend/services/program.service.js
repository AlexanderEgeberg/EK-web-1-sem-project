import * as guestsRepository from "../repositories/guests.repository.js";
import * as concertsRepository from "../repositories/concerts.repository.js";
import * as programRepository from "../repositories/programs.repository.js";
import HTTPError from "../error/HTTPError.js";

export async function addToProgram(programItem) {
  const guest = await guestsRepository.getById(programItem.guest_id);
  if (!guest)
    throw new HTTPError(
      404,
      "Could not find guest with id: " + programItem.guest_id,
    );

  const concert = await concertsRepository.getById(programItem.concert_id);
  if (!concert)
    throw new HTTPError(
      404,
      "Could not find concert with id: " + programItem.concert_id,
    );

  if (await programRepository.exists(programItem))
    throw new HTTPError(409, "Concert is already in the program");

  if (new Date(concert.starts_at) <= new Date())
    throw new HTTPError(409, "Concert has already started");

  if (await programRepository.hasOverlap(programItem))
    throw new HTTPError(
      409,
      "Concert overlaps with another concert in the program",
    );

  // wristband skal gælde på koncertens dag
  // når databasen ved, hvilke dage hvert wristband gælder

  return programRepository.addToProgram(programItem);
}
