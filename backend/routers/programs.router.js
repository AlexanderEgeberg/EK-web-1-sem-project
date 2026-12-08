import { Router } from "express";
import * as programController from "../controllers/programs.controller.js";

export const programRouter = Router();

programRouter.get("/:guest_id/program", programController.getByGuestId);
programRouter.put(
  "/:guest_id/program/:concert_id",
  programController.addToProgram,
);
programRouter.delete(
  "/:guest_id/program/:concert_id",
  programController.removeFromProgram,
);
