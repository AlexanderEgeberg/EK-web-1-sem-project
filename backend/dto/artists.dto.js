import * as z from "zod";

export const UpdatedArtistDto = z.object({
  id: z.int().positive(),
  name: z.string().min(1).max(100),
  country: z.string().min(1).max(60),
  bio: z.string().min(1),
});

export const CreateArtistDto = z.object({
  name: z.string().min(1).max(100),
  country: z.string().min(1).max(60),
  bio: z.string().min(1),
});
