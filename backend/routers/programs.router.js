import { Router } from "express";
import * as programController from "../controllers/programs.controller.js";

export const programRouter = Router();

programRouter.get("/:guestId/program", programController.getByGuestId);
programRouter.post("/:guestId/program", programController.addToProgram);
programRouter.delete(
  "/:guestId/program/:concertId",
  programController.removeFromProgram,
);
