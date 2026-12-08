import * as artistsRepository from "../repositories/artists.repository.js";
import * as genresRepository from "../repositories/genres.repository.js";
import * as artistGenreRepository from "../repositories/artistGenres.repository.js";
import HTTPError from "../error/HTTPError.js";

export async function addToArtistGenre(artist_id, genre_id) {
  const artist = await artistsRepository.getById(artist_id);
  if (!artist)
    throw new HTTPError(404, "Could not find artist with id: " + artist_id);

  const genre = await genresRepository.getById(genre_id);
  if (!genre)
    throw new HTTPError(404, "Could not find genre with id: " + genre_id);

  const alreadyAdded = await artistGenreRepository.exists(artist_id, genre_id);
  if (alreadyAdded)
    throw new HTTPError(409, "Genre is already added to the artist");

  return artistGenreRepository.addToArtistGenre(artist_id, genre_id);
}
