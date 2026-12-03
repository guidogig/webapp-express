import express from "express";
import { env } from "./env.js";
import { connection } from "./db.js";
import { tournamentsRouter } from "./resources/tournaments.js";

const app = express();
const port = env.SERVE_PORT;

app.use("/tournaments", tournamentsRouter);

app.listen(port, () => {
  console.log(`mtg-league app listening on port ${port}`);
});
