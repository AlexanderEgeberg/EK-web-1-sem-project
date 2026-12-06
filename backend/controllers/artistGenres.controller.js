import * as artistsRepository from "../repositories/artists.repository.js";
import * as artistGenreRepository from "../repositories/artistGenres.repository.js";
import * as genresRepository from "../repositories/genres.repository.js";
import HTTPError from "../error/HTTPError.js";
import { ArtistGenreDto } from "../dto/artistGenres.dto.js";

export async function getByArtistId(req, res) {
  const artist = await artistsRepository.getById(req.params.artistId);
  if (!artist)
    throw new HTTPError(
      404,
      "Could not find artist with id: " + req.params.artistId,
    );

  const genres = await artistGenreRepository.getByArtistId(artist.id);

  res.status(200).json(genres);
}

export async function addToArtistGenre(req, res) {
  const input = { ...req.body, artist_id: Number(req.params.artistId) };
  const artistGenre = ArtistGenreDto.parse(input);

  const artist = await artistsRepository.getById(artistGenre.artist_id);
  if (!artist)
    throw new HTTPError(
      404,
      "Could not find artist with id: " + artistGenre.artist_id,
    );

  const genre = await genresRepository.getById(artistGenre.genre_id);
  if (!genre)
    throw new HTTPError(
      404,
      "Could not find genre with id: " + artistGenre.genre_id,
    );

  if (await artistGenreRepository.exists(artistGenre))
    throw new HTTPError(409, "Genre is already added to the artist");

  const added = await artistGenreRepository.addToArtistGenre(artistGenre);
  res.status(201).json(added);
}

export async function removeFromArtistGenre(req, res) {
  const artistGenre = ArtistGenreDto.parse({
    artist_id: Number(req.params.artistId),
    genre_id: Number(req.params.genreId),
  });

  const deleted =
    await artistGenreRepository.removeFromArtistGenre(artistGenre);
  if (deleted === 0) throw new HTTPError(404, "Genre is not added to the artist");

  res.sendStatus(204);
}
