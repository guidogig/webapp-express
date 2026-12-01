//SERVE_PORT
// i due ?? sono assimilabili all'OR logico ||, ma scarta solo null e undefined, mentre || scarta valory falsy come 0 e ""
const servePortStr = process.env.SERVE_PORT;

if (servePortStr === null || servePortStr === undefined) {
  console.error("variable SERVE_PORT missing");
  process.exit(1);
}
const servePort = Number(servePortStr);
if (Number.isNaN(servePort)) {
  console.error("invalid variable SERVE_PORT");
  process.exit(1);
}

//DB_

export const env = { SERVE_PORT: servePort };
