import { connection } from "../db.js";

// index
export const index = async (req, res) => {
  try {
    const sql = `
      SELECT  t.*, COALESCE(CONCAT(p.name, ' ', p.surname), '-') AS winner
      FROM tournaments t
      LEFT JOIN registrations r ON r.tournament_id = t.id AND r.ranking = 1 AND r.deleted = 0
      LEFT JOIN players p ON p.id = r.player_id AND p.deleted = 0
      WHERE t.deleted = 0
      ORDER BY t.starts_at DESC`;

    const [results] = await connection.query(sql);

    res.json(results);
  } catch (err) {
    console.log("Error fetching tournaments", err);
    res.status(500).json({ error: "Error fetching tournaments" });
  }
};

// show
export const show = async (req, res) => {
  const id = Number(req.params.id);

  if (Number.isNaN(id)) {
    res.status(400).json({ error: "Invalid param id" });
    return;
  }

  try {
    let sql = `
      SELECT id, starts_at, name, format, code, cover_image, location, description
      FROM tournaments
      WHERE id = ? AND deleted = 0`;

    const [[tournament]] = await connection.query(sql, [id]);

    if (tournament === undefined) {
      res.status(404).json({ error: "Tournament not found" });
      return;
    }

    sql = `
      SELECT r.id AS registration_id, r.player_id, COALESCE(p.name, '-') AS name, COALESCE(p.surname, '-') AS surname, r.ranking, r.wins, r.losses, r.draws, r.deck_id 
      FROM registrations r 
      LEFT JOIN players p ON r.player_id = p.id AND p.deleted = 0
      WHERE r.tournament_id = ? AND r.deleted = 0`;

    const [registrationsResults] = await connection.query(sql, [id]);

    res.json({ ...tournament, registrations: registrationsResults });
  } catch (err) {
    console.log("Error fetching tournament detail", err);
    res.status(500).json({ error: "Error fetching tournament detail" });
  }
};
