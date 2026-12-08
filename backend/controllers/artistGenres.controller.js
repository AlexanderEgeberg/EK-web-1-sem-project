import * as artistsRepository from "../repositories/artists.repository.js";
import * as artistGenreRepository from "../repositories/artistGenres.repository.js";
import * as artistGenreService from "../services/artistGenres.service.js";
import HTTPError from "../error/HTTPError.js";

export async function getByArtistId(req, res) {
  const artist_id = req.params.artist_id;

  const artist = await artistsRepository.getById(artist_id);
  if (!artist)
    throw new HTTPError(404, "Could not find artist with id: " + artist_id);

  const genres = await artistGenreRepository.getByArtistId(artist.id);
  res.status(200).json(genres);
}

export async function addToArtistGenre(req, res) {
  const artist = req.params.artist_id;
  const genre = req.params.genre_id;

  const added = await artistGenreService.addToArtistGenre(artist, genre);
  res.status(201).json(added);
}

export async function removeFromArtistGenre(req, res) {
  const artist = req.params.artist_id;
  const genre = req.params.genre_id;

  const deleted = await artistGenreRepository.removeFromArtistGenre(
    artist,
    genre,
  );
  if (deleted === 0) throw new HTTPError(404, "Genre is not added to the artist");

  res.sendStatus(204);
}
