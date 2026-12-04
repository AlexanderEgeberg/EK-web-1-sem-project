import cors from "cors";
import "dotenv/config";
import express from "express";
import { artistsRouter } from "./routers/artists.router.js";
import { concertsRouter } from "./routers/concerts.router.js";
import { guestsRouter } from "./routers/guests.router.js";
import { stagesRouter } from "./routers/stages.router.js";
import { programRouter } from "./routers/programs.router.js";
import errorHandler from "./error/errorHandler.js";

const app = express();
const port = process.env.PORT || 3000;

app.use(cors());
app.use(express.json());

app.get("/", (req, res) => {
  res.send("Hello World!");
});

app.use("/stages", stagesRouter);
app.use("/artists", artistsRouter);
app.use("/concerts", concertsRouter);
app.use("/guests", guestsRouter);
app.use("/guests", programRouter);

app.use(errorHandler);

app.listen(port, () => {
  console.log(`API listening on http://localhost:${port}`);
});
