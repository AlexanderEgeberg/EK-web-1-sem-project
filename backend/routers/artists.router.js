import { Router } from "express";
import * as artistsController from "../controllers/artists.controller.js";

export const artistsRouter = Router();

artistsRouter.get("/", artistsController.getAll);
artistsRouter.get("/:id", artistsController.getById);
artistsRouter.post("/", artistsController.createArtist);
artistsRouter.put("/:id", artistsController.updateArtist);
artistsRouter.delete("/:id", artistsController.deleteArtist);
