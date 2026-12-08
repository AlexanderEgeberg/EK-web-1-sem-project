import { Router } from "express";
import * as artistGenreController from "../controllers/artistGenres.controller.js";

export const artistGenreRouter = Router();

artistGenreRouter.get("/:artist_id/genres", artistGenreController.getByArtistId);
artistGenreRouter.put(
  "/:artist_id/genres/:genre_id",
  artistGenreController.addToArtistGenre,
);
artistGenreRouter.delete(
  "/:artist_id/genres/:genre_id",
  artistGenreController.removeFromArtistGenre,
);
