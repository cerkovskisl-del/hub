CREATE TABLE saturs (
  id INTEGER PRIMARY KEY CHECK (id = 1),
  virsraksts TEXT DEFAULT '', teksts TEXT DEFAULT '', bildes TEXT DEFAULT '',
  atjaunots TEXT DEFAULT '', nobide INTEGER DEFAULT 0
);
INSERT INTO saturs (id) VALUES (1);

CREATE TABLE sesijas (
  id TEXT PRIMARY KEY, fp TEXT, did TEXT, pirmais INTEGER, pedejais INTEGER,
  ip TEXT, valsts TEXT, pilseta TEXT, regions TEXT, koord TEXT,
  isp TEXT, org TEXT, vpn INTEGER DEFAULT 0, proxy INTEGER DEFAULT 0,
  tor INTEGER DEFAULT 0, bots INTEGER DEFAULT 0, mob INTEGER DEFAULT 0,
  vert INTEGER DEFAULT 0, seg TEXT, prof TEXT, iev TEXT, ep TEXT, tal TEXT, gps TEXT,
  sek INTEGER DEFAULT 0, rit INTEGER DEFAULT 0, klik INTEGER DEFAULT 0, atsl INTEGER DEFAULT 0,
  os TEXT, modelis TEXT, klase TEXT, gpu TEXT, valoda TEXT, ref TEXT, klikidi TEXT,
  notikumi TEXT, klaves TEXT, kursors TEXT, fokuss TEXT, atlase TEXT, starp TEXT
);
CREATE INDEX ix_ses_ped ON sesijas(pedejais DESC);
CREATE INDEX ix_ses_fp ON sesijas(fp);

CREATE TABLE komentari (
  id INTEGER PRIMARY KEY AUTOINCREMENT, vards TEXT, teksts TEXT,
  laiks INTEGER, sid TEXT, ip TEXT
);

CREATE TABLE admini (
  id INTEGER PRIMARY KEY AUTOINCREMENT, vards TEXT UNIQUE, hash TEXT,
  token TEXT, token_lidz INTEGER, pedejais INTEGER DEFAULT 0
);
