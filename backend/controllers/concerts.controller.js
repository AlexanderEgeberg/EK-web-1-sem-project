import * as concertsRepository from "../repositories/concerts.repository.js";
import * as concertsService from "../services/concerts.service.js";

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
