import * as guestsRepository from "../repositories/guests.repository.js";
import * as programRepository from "../repositories/programs.repository.js";
import * as concertsRepository from "../repositories/concerts.repository.js";
import HTTPError from "../error/HTTPError.js";
import { ProgramItemDto } from "../dto/programs.dto.js";

export async function getByGuestId(req, res) {
  const guest = await guestsRepository.getById(req.params.guestId);
  if (!guest)
    throw new HTTPError(
      404,
      "Could not find guest with id: " + req.params.guestId,
    );

  const program = await programRepository.getByGuestId(guest.id);

  res.status(200).json(program);
}

export async function addToProgram(req, res) {
  const input = { ...req.body, guest_id: Number(req.params.guestId) };
  const programItem = ProgramItemDto.parse(input);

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

  // Regeler kommer herefter

  const added = await programRepository.addToProgram(programItem);
  res.status(201).json(added);
}

export async function removeFromProgram(req, res) {
  const programItem = ProgramItemDto.parse({
    guest_id: Number(req.params.guestId),
    concert_id: Number(req.params.concertId),
  });

  // Regel kommer her

  const deleted = await programRepository.removeFromProgram(programItem);
  if (deleted === 0) throw new HTTPError(404, "Concert is not in the program");

  res.sendStatus(204);
}
