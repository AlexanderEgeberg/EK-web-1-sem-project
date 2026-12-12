import * as guestsRepository from "../repositories/guests.repository.js";
import * as programRepository from "../repositories/programs.repository.js";
import * as artistGenreRepository from "../repositories/artistGenres.repository.js";
import * as programService from "../services/program.service.js";
import HTTPError from "../error/HTTPError.js";

export async function getByGuestId(req, res) {
  const guest_id = req.params.guest_id;

  const guest = await guestsRepository.getById(guest_id);
  if (!guest)
    throw new HTTPError(404, "Could not find guest with id: " + guest_id);

  const program = await programRepository.getByGuestId(guest.id);

  const programWithGenres = [];
  for (const concert of program) {
    const genres = await artistGenreRepository.getByArtistId(concert.artist_id);
    programWithGenres.push({ ...concert, genres: genres });
  }

  res.status(200).json(programWithGenres);
}

export async function addToProgram(req, res) {
  const guest = req.params.guest_id;
  const concert = req.params.concert_id;

  const added = await programService.addToProgram(guest, concert);
  res.status(201).json(added);
}

export async function removeFromProgram(req, res) {
  const guest = req.params.guest_id;
  const concert = req.params.concert_id;

  const deleted = await programRepository.removeFromProgram(guest, concert);
  if (deleted === 0) throw new HTTPError(404, "Concert is not in the program");

  res.sendStatus(204);
}
