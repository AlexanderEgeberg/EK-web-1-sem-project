import * as z from "zod";

export const UpdatedStageDto = z.object({
  id: z.int().positive(),
  name: z.string().min(1).max(60),
});

export const CreateStageDto = z.object({
  name: z.string().min(1).max(60),
});
