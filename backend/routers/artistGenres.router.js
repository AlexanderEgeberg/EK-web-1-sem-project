import { Router } from "express";
import * as artistGenreController from "../controllers/artistGenres.controller.js";

export const artistGenreRouter = Router();

artistGenreRouter.get("/:artistId/genres", artistGenreController.getByArtistId);
artistGenreRouter.post(
  "/:artistId/genres",
  artistGenreController.addToArtistGenre,
);
artistGenreRouter.delete(
  "/:artistId/genres/:genreId",
  artistGenreController.removeFromArtistGenre,
);
