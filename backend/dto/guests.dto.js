import * as z from "zod";

export const UpdatedGuestDto = z.object({
  id: z.int().positive(),
  first_name: z.string().min(1).max(60),
  last_name: z.string().min(1).max(60),
  email: z.email().max(100),
  wristband_id: z.int().min(1).max(5),
});

export const CreateGuestDto = z.object({
  first_name: z.string().min(1).max(60),
  last_name: z.string().min(1).max(60),
  email: z.email().max(100),
  wristband_id: z.int().min(1).max(5),
});
