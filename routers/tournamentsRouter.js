import express from "express";
import * as tournamentsController from "../controllers/tournamentsController.js";

const tournamentsRouter = express.Router();

//index tornei
tournamentsRouter.get("/", tournamentsController.index);

//show dettaglio torneo
tournamentsRouter.get("/:id", tournamentsController.show);

export { tournamentsRouter };
