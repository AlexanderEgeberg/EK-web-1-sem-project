import * as z from "zod";

export const ProgramItemDto = z.object({
  guest_id: z.int().positive(),
  concert_id: z.int().positive(),
});
