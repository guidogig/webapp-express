import { connection } from "../db.js";

// INDEX TORNEI
export const indexTournaments = async (req, res) => {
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
    return;
  }
};

// SHOW TORNEO
export const showTournament = async (req, res) => {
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
      WHERE r.tournament_id = ? AND r.deleted = 0 ORDER BY r.ranking IS NULL ASC, r.ranking ASC`;

    const [registrationsResults] = await connection.query(sql, [id]);

    res.json({ ...tournament, registrations: registrationsResults });
  } catch (err) {
    console.log("Error fetching tournament detail", err);
    res.status(500).json({ error: "Error fetching tournament detail" });
    return;
  }
};

// POST REGISTRATION
export const postRegistration = async (req, res) => {
  //ranking = 0 deve essere convertito a null
  const { player_id, ranking: submittedRanking, wins, losses, draws } = req.body;
  const ranking = submittedRanking === 0 ? null : submittedRanking;
  const tournament_id = Number(req.params.id);
  if (Number.isNaN(tournament_id)) {
    res.status(400).json({ error: "Invalid param id" });
    return;
  }

  const requestFields = [
    ["player_id", player_id],
    ["ranking", ranking],
    ["wins", wins],
    ["losses", losses],
    ["draws", draws],
  ];

  for (const [field, value] of requestFields) {
    if (field === "ranking" && value === null) {
      continue;
    }
    if (typeof value !== "number" || Number.isNaN(value)) {
      res.status(400).json({ error: `${field} must be a number` });
      return;
    }
    if (!Number.isInteger(value)) {
      res.status(400).json({ error: `${field} must be an integer` });
      return;
    }
    if (value < 0) {
      res.status(400).json({ error: `${field} must be a positive integer` });
      return;
    }
  }

  const sql = "INSERT INTO registrations (tournament_id, player_id, ranking, wins, losses, draws) VALUES (?,?,?,?,?,?)";
  let id;
  try {
    [{ insertId: id }] = await connection.query(sql, [tournament_id, player_id, ranking, wins, losses, draws]);
  } catch (err) {
    console.log("Error inserting registration", err);
    res.status(500).json({ error: "Error inserting registration" });
    return;
  }

  res.status(201).json({ id, tournament_id, player_id, ranking, wins, losses, draws });
};

//SELECT PLAYERS PER FORM
export const selectPlayers = async (req, res) => {
  try {
    const sql = `SELECT id, CONCAT(name, ' ', surname) AS name_surname FROM players WHERE deleted = 0`;
    const [results] = await connection.query(sql);
    res.send(results);
  } catch (err) {
    console.log("Error fetching players", err);
    res.status(500).json({ error: "Error fetching players" });
  }
};
