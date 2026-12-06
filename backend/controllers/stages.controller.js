import * as stagesRepository from "../repositories/stages.repository.js";
import HTTPError from "../error/HTTPError.js";

export async function getAll(req, res) {
  res.json(await stagesRepository.getAll());
}

export async function getById(req, res) {
  const stage = await stagesRepository.getById(req.params.id);

  if (!stage)
    throw new HTTPError(404, "Could not find stage with id: " + req.params.id);

  res.json(stage);
}
