const { SERVE_PORT, DB_HOST, DB_PORT, DB_USER, DB_PASSWORD, DB_NAME, FE_ORIGIN } = process.env;
const quit = message => {
  console.error(message);
  process.exit(1);
};
//SERVE_PORT
// i due ?? sono assimilabili all'OR logico ||, ma scarta solo null e undefined, mentre || scarta valory falsy come 0 e ""

if (SERVE_PORT === null || SERVE_PORT === undefined) {
  quit("variable SERVE_PORT missing");
}

const servePort = Number(SERVE_PORT);
if (Number.isNaN(servePort)) {
  quit("invalid variable SERVE_PORT");
}

//DB_HOST
if (DB_HOST === null || DB_HOST === undefined || DB_HOST === "") {
  quit("invalid variable DB_HOST");
}

//DB_PORT
if (DB_PORT === null || DB_PORT === undefined || DB_PORT === "") {
  quit("variable DB_PORT missing");
}

const dbPort = Number(DB_PORT);

if (Number.isNaN(dbPort)) {
  quit("invalid variable DB_PORT");
}

//DB_USER
if (DB_USER === null || DB_USER === undefined) {
  quit("variable DB_USER missing");
}

//DB_PASSWORD
if (DB_PASSWORD === null || DB_PASSWORD === undefined) {
  quit("variable DB_PASSWORD missing");
}

//DB_NAME
if (DB_NAME === null || DB_NAME === undefined) {
  quit("variable DB_NAME missing");
}

//FE_ORIGIN
if (FE_ORIGIN === null || FE_ORIGIN === undefined) {
  quit("variable FE_ORIGIN missing");
}
export const env = {
  SERVE_PORT: servePort,
  DB_HOST,
  DB_PORT: dbPort,
  DB_USER,
  DB_PASSWORD,
  DB_NAME,
  FE_ORIGIN,
};
