import express from "express";
import * as tournamentsController from "../controllers/tournamentsController.js";

const tournamentsRouter = express.Router();

//index tornei
tournamentsRouter.get("/", tournamentsController.indexTournaments);

//index giocatori
tournamentsRouter.get("/players-list", tournamentsController.selectPlayers);

//show dettaglio torneo
tournamentsRouter.get("/:id", tournamentsController.showTournament);

//inserimento registrazione torneo esistente
tournamentsRouter.post("/:id/registration", tournamentsController.postRegistration);

export { tournamentsRouter };
