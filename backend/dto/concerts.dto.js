import * as z from "zod";

export const UpdatedConcertDto = z.object({
  id: z.int().positive(),
  artist_id: z.int().positive(),
  stage_id: z.int().positive(),
  starts_at: z.iso.datetime({ local: true }),
  ends_at: z.iso.datetime({ local: true }).nullable().optional(),
});

export const CreateConcertDto = z.object({
  artist_id: z.int().positive(),
  stage_id: z.int().positive(),
  starts_at: z.iso.datetime({ local: true }),
  ends_at: z.iso.datetime({ local: true }).nullable().optional(),
});
