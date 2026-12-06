import * as wristbandsRepository from "../repositories/wristbands.repository.js";
import HTTPError from "../error/HTTPError.js";

export const getAll = async (req, res) => {
  res.json(await wristbandsRepository.getAll());
};

export const getById = async (req, res) => {
  const wristband = await wristbandsRepository.getById(req.params.id);

  if (!wristband)
    throw new HTTPError(
      404,
      "Could not find wristband with id: " + req.params.id,
    );

  res.json(wristband);
};
