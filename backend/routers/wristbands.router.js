import { Router } from "express";
import * as wristbandsController from "../controllers/wristbands.controller.js";

export const wristbandsRouter = Router();

wristbandsRouter.get("/", wristbandsController.getAll);
wristbandsRouter.get("/:id", wristbandsController.getById);
