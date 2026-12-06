import * as genresRepository from "../repositories/genres.repository.js";
import HTTPError from "../error/HTTPError.js";
import { CreateGenreDto, UpdatedGenreDto } from "../dto/genres.dto.js";

export async function getAll(req, res) {
  const allGenres = await genresRepository.getAll();
  res.json(allGenres);
}

export async function getById(req, res) {
  const genre = await genresRepository.getById(req.params.id);
  if (!genre) {
    throw new HTTPError(404, "Could not find genre with id: " + req.params.id);
  }
  res.status(200).json(genre);
}

export async function createGenre(req, res) {
  const newGenre = CreateGenreDto.parse(req.body);

  const genre = await genresRepository.createGenre(newGenre);

  res.status(201).json(genre);
}

export async function updateGenre(req, res) {
  const input = { ...req.body, id: Number(req.params.id) };
  const updatedGenre = UpdatedGenreDto.parse(input);

  const genre = await genresRepository.updateGenre(updatedGenre);
  if (!genre)
    throw new HTTPError(404, "Could not find genre with id: " + req.params.id);

  res.status(200).json(genre);
}

export async function deleteGenre(req, res) {
  if (await genresRepository.hasArtists(req.params.id))
    throw new HTTPError(
      409,
      "Genre has artists and cannot be deleted: " + req.params.id,
    );

  const deleted = await genresRepository.deleteGenre(req.params.id);
  if (deleted === 0)
    throw new HTTPError(404, "Could not find genre with id: " + req.params.id);

  res.sendStatus(204);
}
