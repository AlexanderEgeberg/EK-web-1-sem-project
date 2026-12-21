import * as concertsRepository from "../repositories/concerts.repository.js";
import * as concertsService from "../services/concerts.service.js";
import * as artistGenreRepository from "../repositories/artistGenres.repository.js";

import HTTPError from "../error/HTTPError.js";
import { CreateConcertDto, UpdatedConcertDto } from "../dto/concerts.dto.js";

function buildConcert(concert, artistGenres) {
  return {
    ...concert,
    genres: artistGenres
      .filter((genre) => genre.artist_id === concert.artist_id)
      .map((genre) => ({ id: genre.id, genre: genre.genre })),
  };
}

export async function getAll(req, res) {
  const { search, date, limit, offset } = req.query;
  const allConcerts = await concertsRepository.getAll(search, date, limit, offset);
  const artistGenres = await artistGenreRepository.getAll();

  const concertsWithGenres = allConcerts.map((concert) =>
    buildConcert(concert, artistGenres),
  );

  res.json(concertsWithGenres);
}

export async function getById(req, res) {
  const concert = await concertsRepository.getById(req.params.id);
  if (!concert)
    throw new HTTPError(
      404,
      "Could not find concert with id: " + req.params.id,
    );

  const genres = await artistGenreRepository.getByArtistId(concert.artist_id);

  res.status(200).json({ ...concert, genres: genres });
}

export async function createConcert(req, res) {
  const newConcert = CreateConcertDto.parse(req.body);
  const concert = await concertsService.createConcert(newConcert);
  res.status(201).json(concert);
}

export async function updateConcert(req, res) {
  const input = { ...req.body, id: Number(req.params.id) };
  const updatedConcert = UpdatedConcertDto.parse(input);
  const concert = await concertsService.updateConcert(updatedConcert);
  res.status(200).json(concert);
}

export async function deleteConcert(req, res) {
  if (await concertsRepository.isInAnyProgram(req.params.id))
    throw new HTTPError(
      409,
      "Concert is in a guest program and cannot be deleted: " + req.params.id,
    );

  const deleted = await concertsRepository.deleteConcert(req.params.id);
  if (deleted === 0)
    throw new HTTPError(
      404,
      "Could not find concert with id: " + req.params.id,
    );

  res.sendStatus(204);
}
