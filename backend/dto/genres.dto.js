import * as z from "zod";

export const UpdatedGenreDto = z.object({
  id: z.int().positive(),
  genre: z.string().min(1).max(60),
});

export const CreateGenreDto = z.object({
  genre: z.string().min(1).max(60),
});
