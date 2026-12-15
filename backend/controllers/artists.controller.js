import * as artistsRepository from "../repositories/artists.repository.js";
import * as artistGenreRepository from "../repositories/artistGenres.repository.js";
import * as concertsRepository from "../repositories/concerts.repository.js";

import HTTPError from "../error/HTTPError.js";
import { CreateArtistDto, UpdatedArtistDto } from "../dto/artists.dto.js";

//udkommenteret for at benytte search via backenden
// export async function getAll(req, res) {
//   const allArtists = await artistsRepository.getAll();
//   res.json(allArtists);
// }
export async function getAll(req, res) {
  const { search, limit, offset } = req.query;
  const allArtists = await artistsRepository.getAll(search, limit, offset);
  res.json(allArtists);
}

export async function getById(req, res) {
  const artist = await artistsRepository.getById(req.params.id);
  if (!artist) {
    throw new HTTPError(404, "Could not find artist with id: " + req.params.id);
  }

  const genres = await artistGenreRepository.getByArtistId(artist.id);
  const concerts = await concertsRepository.getByArtistId(artist.id);

  res.status(200).json({ ...artist, genres: genres, concerts: concerts });
}

export async function createArtist(req, res) {
  const newArtist = CreateArtistDto.parse(req.body);

  const artist = await artistsRepository.createArtist(newArtist);

  res.status(201).json(artist);
}

export async function updateArtist(req, res) {
  const input = { ...req.body, id: Number(req.params.id) };
  const updatedArtist = UpdatedArtistDto.parse(input);

  const artist = await artistsRepository.updateArtist(updatedArtist);
  if (!artist) throw new HTTPError(404, "Could not find artist with id: " + req.params.id);

  res.status(200).json(artist);
}

export async function deleteArtist(req, res) {
  if (await artistsRepository.hasConcerts(req.params.id)) throw new HTTPError(409, "Artist has concerts and cannot be deleted: " + req.params.id);

  const deleted = await artistsRepository.deleteArtist(req.params.id);
  if (deleted === 0) throw new HTTPError(404, "Could not find artist with id: " + req.params.id);

  res.sendStatus(204);
}
