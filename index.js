import express from "express";
import { env } from "./env.js";
import { tournamentsRouter } from "./resources/tournaments.js";

const app = express();
const port = env.SERVE_PORT;

app.use(express.static("public"));
app.use("/tournaments", tournamentsRouter);

app.listen(port, () => {
  console.log(`mtg-league app listening on port ${port}`);
});
