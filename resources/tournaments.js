import express from "express";
import { connection } from "../db.js";

export const tournamentsRouter = express.Router();

tournamentsRouter.get("/", async (req, res) => {
  const [results] = await connection.query("select * from tournaments");
  //todo: per ogni torneo il numero di iscritti e nome/cognome del primo classificato
  res.json(results);
});

tournamentsRouter.get("/:id", async (req, res) => {
  const id = Number(req.params.id);

  if (Number.isNaN(id)) {
    res.status(400).json({ error: "invalid param id" });
    return;
  }

  //qui facciamo doppia destrutturazione dell'array (primo elemento del primo array)
  const [[tournament]] = await connection.query("select * from tournaments where id = ?", [id]);

  if (tournament === undefined) {
    res.status(404).json({ error: "tournament not found" });
    return;
  }

  const [registrationsResults] = await connection.query("select * from registrations where tournament_id = ?", [id]);

  //in alternativa allo spread: tournament.registrations = registrationsResults;
  res.json({ ...tournament, registrations: registrationsResults });
});
