--
-- File generated with SQLiteStudio v3.4.6 on Sat Nov 30 13:11:52 2024
--
-- Text encoding used: System
--
PRAGMA foreign_keys = off;
BEGIN TRANSACTION;

-- Table: Arbitra
DROP TABLE IF EXISTS Arbitra;
CREATE TABLE IF NOT EXISTS "Arbitra" (
  jogo_id INT,
  arbitro_id INT,
  PRIMARY KEY (jogo_id, arbitro_id),
  FOREIGN KEY (jogo_id) REFERENCES Jogo(jogo_id),
  FOREIGN KEY (arbitro_id) REFERENCES Arbitro(arbitro_id)
);

-- Table: Arbitro
DROP TABLE IF EXISTS Arbitro;
CREATE TABLE IF NOT EXISTS "Arbitro" (
  arbitro_id INTEGER PRIMARY KEY,
  nome TEXT NOT NULL, 
  funcao TEXT NOT NULL,
  data_nascimento TEXT NOT NULL,
  nacionalidade TEXT NOT NULL
);

-- Table: Eliminatoria
DROP TABLE IF EXISTS Eliminatoria;
CREATE TABLE IF NOT EXISTS "Eliminatoria" (
  Numero INTEGER PRIMARY KEY CHECK (Numero BETWEEN 0 AND 4)
);

-- Table: Equipa
DROP TABLE IF EXISTS Equipa;
CREATE TABLE IF NOT EXISTS "Equipa" (
  Equipa_ID INTEGER PRIMARY KEY,
  Nome TEXT NOT NULL, 
  Estadio_nome TEXT, 
  FOREIGN KEY (Estadio_nome) REFERENCES Estadio (Nome)
);

-- Table: equipa_da_casa
DROP TABLE IF EXISTS equipa_da_casa;
CREATE TABLE IF NOT EXISTS "equipa_da_casa" (
  equipa_id INT,
  jogo_id INT,
  PRIMARY KEY (equipa_id, jogo_id),
  FOREIGN KEY (equipa_id) REFERENCES Equipa(equipa_id),
  FOREIGN KEY (jogo_id) REFERENCES Jogo(jogo_id)
);

-- Table: equipa_visitante
DROP TABLE IF EXISTS equipa_visitante;
CREATE TABLE IF NOT EXISTS "equipa_visitante" (
  equipa_id INT,
  jogo_id INT,
  PRIMARY KEY (equipa_id, jogo_id),
  FOREIGN KEY (equipa_id) REFERENCES Equipa(equipa_id),
  FOREIGN KEY (jogo_id) REFERENCES Jogo(jogo_id)
);

-- Table: Estadio
DROP TABLE IF EXISTS Estadio;
CREATE TABLE IF NOT EXISTS "Estadio" (
  Nome TEXT PRIMARY KEY, 
  Localizacao TEXT NOT NULL, 
  Lotacao_max INTEGER NOT NULL
);

-- Table: Grupo
DROP TABLE IF EXISTS Grupo;
CREATE TABLE IF NOT EXISTS "Grupo" (
  Nome TEXT PRIMARY KEY CHECK (Nome BETWEEN 'A' AND 'H')
);

-- Table: Jogador
DROP TABLE IF EXISTS Jogador;
CREATE TABLE IF NOT EXISTS "Jogador" (
  Jogador_ID INTEGER PRIMARY KEY,
  Nome TEXT NOT NULL,
  Numero INTEGER CHECK (Numero BETWEEN 1 AND 99),
  Posicao TEXT NOT NULL,
  Data_Nasc TEXT NOT NULL,
  Equipa_ID INTEGER,
  FOREIGN KEY (Equipa_ID) REFERENCES Equipa (Equipa_ID)
);

-- Table: Jogo
DROP TABLE IF EXISTS Jogo;
CREATE TABLE IF NOT EXISTS "Jogo" (
  Jogo_ID INTEGER PRIMARY KEY,
  Data TEXT NOT NULL, 
  Horario TEXT NOT NULL, 
  Numero_Adeptos INTEGER NOT NULL, 
  Nome_Estadio TEXT, 
  Numero_Eliminatoria INTEGER,
  Nome_Grupo TEXT, 
  FOREIGN KEY (Nome_Estadio) REFERENCES Estadio (Nome), 
             FOREIGN KEY (Numero_Eliminatoria) REFERENCES Eliminatoria(Numero),                                           
  FOREIGN KEY (Nome_Grupo) REFERENCES Grupo (Nome)
);

-- Table: participacao_eliminatoria_equipa
DROP TABLE IF EXISTS participacao_eliminatoria_equipa;
CREATE TABLE IF NOT EXISTS "participacao_eliminatoria_equipa" (
  equipa_id INT,
  numero INT,
  PRIMARY KEY (equipa_id, numero),
  FOREIGN KEY (equipa_id) REFERENCES Equipa(equipa_id),
  FOREIGN KEY (numero) REFERENCES Eliminatoria(numero)
);

-- Table: participacao_grupo_equipa
DROP TABLE IF EXISTS participacao_grupo_equipa;
CREATE TABLE IF NOT EXISTS "participacao_grupo_equipa" (
  Nome_Grupo TEXT,
  equipa_id INT,
  posicao INT,
  golos_marcados INT,
  golos_sofridos INT,
  PRIMARY KEY (Nome_Grupo, equipa_id),
  FOREIGN KEY (Nome_Grupo) REFERENCES Grupo(Nome),
  FOREIGN KEY (equipa_id) REFERENCES Equipa(equipa_id),
  CHECK (posicao BETWEEN 1 AND 4),
  CHECK (golos_marcados >= 0),
  CHECK (golos_sofridos >= 0)
);

-- Table: Staff
DROP TABLE IF EXISTS Staff;
CREATE TABLE IF NOT EXISTS Staff (Staff_ID INTEGER PRIMARY KEY, Nome TEXT NOT NULL, Funcao TEXT NOT NULL, Data_Nascimento TEXT NOT NULL, Nacionalidade TEXT NOT NULL, Equipa_ID INTEGER REFERENCES Equipa (Equipa_ID) ON DELETE CASCADE ON UPDATE CASCADE MATCH "FULL", FOREIGN KEY (Equipa_ID) REFERENCES Equipa (Equipa_ID));

COMMIT TRANSACTION;
PRAGMA foreign_keys = on;
