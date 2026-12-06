import { Router } from "express";
import * as genresController from "../controllers/genres.controller.js";

export const genresRouter = Router();

genresRouter.get("/", genresController.getAll);
genresRouter.get("/:id", genresController.getById);
genresRouter.post("/", genresController.createGenre);
genresRouter.put("/:id", genresController.updateGenre);
genresRouter.delete("/:id", genresController.deleteGenre);
