import mysql from "mysql2/promise.js";
import { env } from "./env.js";

// Create the connection to database
export const connection = await mysql.createConnection({
  host: env.DB_HOST,
  port: env.DB_PORT,
  user: env.DB_USER,
  password: env.DB_PASSWORD,
  database: env.DB_NAME,
});
