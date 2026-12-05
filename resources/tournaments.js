import express from "express";
import { connection } from "../db.js";

export const tournamentsRouter = express.Router();

tournamentsRouter.get("/", async (req, res) => {
  try {
    const [results] = await connection.query(`
      SELECT
        t.*,
        CONCAT (p.name, ' ', p.surname) AS winner
      FROM tournaments t
      LEFT JOIN registrations r
        ON r.tournament_id = t.id
        AND r.ranking = 1
        AND r.deleted = 0
      LEFT JOIN players p
        ON p.id = r.player_id
        AND p.deleted = 0
      WHERE t.deleted = 0`);

    // in alternativa a questo .map(), nella query COALESCE(CONCAT (p.name, ' ', p.surname), '-') AS winner così lavora solo il db
    const tournaments = results.map(result => (result.winner === null ? { ...result, winner: "-" } : result));
    res.json(tournaments);
  } catch (err) {
    res.status(500).json({ error: "Error fetching tournaments" });
  }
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
