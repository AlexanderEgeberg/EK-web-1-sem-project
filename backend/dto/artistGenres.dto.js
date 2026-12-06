import * as z from "zod";

export const ArtistGenreDto = z.object({
  artist_id: z.int().positive(),
  genre_id: z.int().positive(),
});
