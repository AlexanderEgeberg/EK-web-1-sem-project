import * as concertsRepository from "../repositories/concerts.repository.js";
import * as artistsRepository from "../repositories/artists.repository.js";
import * as stagesRepository from "../repositories/stages.repository.js";
import HTTPError from "../error/HTTPError.js";
import { CreateConcertDto, UpdatedConcertDto } from "../dto/concerts.dto.js";

export async function getAll(req, res) {
  const allconcerts = await concertsRepository.getAll();
  res.json(allconcerts);
}

export async function getById(req, res) {
  const concert = await concertsRepository.getById(req.params.id);
  if (!concert)
    throw new HTTPError(
      404,
      "Could not find concert with id: " + req.params.id,
    );
  res.status(200).json(concert);
}

async function checkArtistAndStage(concert) {
  const artist = await artistsRepository.getById(concert.artist_id);
  if (!artist)
    throw new HTTPError(
      404,
      "Could not find artist with id: " + concert.artist_id,
    );

  const stage = await stagesRepository.getById(concert.stage_id);
  if (!stage)
    throw new HTTPError(404, "Could not find stage with id: " + concert.stage_id);
}

export async function createConcert(req, res) {
  const newConcert = CreateConcertDto.parse(req.body);
  await checkArtistAndStage(newConcert);

  const concert = await concertsRepository.createConcert(newConcert);

  res.status(201).json(concert);
}

export async function updateConcert(req, res) {
  const input = { ...req.body, id: Number(req.params.id) };
  const updatedConcert = UpdatedConcertDto.parse(input);

  const existing = await concertsRepository.getById(updatedConcert.id);
  if (!existing)
    throw new HTTPError(
      404,
      "Could not find concert with id: " + req.params.id,
    );

  await checkArtistAndStage(updatedConcert);

  const concert = await concertsRepository.updateConcert(updatedConcert);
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
