import express from "express";
import { env } from "./env.js";
import { tournamentsRouter } from "./routers/tournamentsRouter.js";
import { errorHandler, notFound } from "./middlewares/utilityMiddlewares.js";

const app = express();
const port = env.SERVE_PORT;

app.use(express.static("public"));
app.use("/tournaments", tournamentsRouter);

app.listen(port, () => {
  console.log(`mtg-league app listening on port ${port}`);
});

app.use(errorHandler);
app.use(notFound);
