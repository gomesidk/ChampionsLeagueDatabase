PRAGMA foreign_keys=OFF;
BEGIN TRANSACTION;
CREATE TABLE equipa_da_casa (
    equipa_id INT,
    jogo_id INT,
    PRIMARY KEY (equipa_id, jogo_id),
    FOREIGN KEY (equipa_id) REFERENCES Equipa(equipa_id),
    FOREIGN KEY (jogo_id) REFERENCES Jogo(jogo_id)
);
CREATE TABLE IF NOT EXISTS "Arbitro" (arbitro_id INTEGER PRIMARY KEY, nome TEXT NOT NULL, funcao TEXT NOT NULL, data_nascimento TEXT NOT NULL, nacionalidade TEXT NOT NULL);
CREATE TABLE IF NOT EXISTS "Eliminatoria" (Numero INTEGER PRIMARY KEY CHECK (Numero BETWEEN 0 AND 4));
CREATE TABLE IF NOT EXISTS "Equipa" (Equipa_ID INTEGER PRIMARY KEY, Nome TEXT NOT NULL, Estadio_nome TEXT, FOREIGN KEY (Estadio_nome) REFERENCES Estadio (Nome));
CREATE TABLE IF NOT EXISTS "Estadio" (Nome TEXT PRIMARY KEY, Localizacao TEXT NOT NULL, Lotacao_max INTEGER NOT NULL);
CREATE TABLE IF NOT EXISTS "Grupo" (Nome TEXT PRIMARY KEY CHECK (Nome BETWEEN 'A' AND 'H'));
CREATE TABLE IF NOT EXISTS "Jogador" (
    Jogador_ID INTEGER PRIMARY KEY,
    Nome TEXT NOT NULL,
    Numero INTEGER CHECK (Numero BETWEEN 1 AND 99),
    Posicao TEXT NOT NULL,
    Data_Nasc TEXT NOT NULL,
    Equipa_ID INTEGER,
    FOREIGN KEY (Equipa_ID) REFERENCES Equipa (Equipa_ID)
);
CREATE TABLE IF NOT EXISTS "Jogo" (Jogo_ID INTEGER PRIMARY KEY, Data TEXT NOT NULL, Horario TEXT NOT NULL, Numero_Adeptos INTEGER NOT NULL, Nome_Estadio TEXT, Numero_Eliminatoria INTEGER, Nome_Grupo TEXT, FOREIGN KEY (Nome_Estadio) REFERENCES Estadio (Nome), FOREIGN KEY (Numero_Eliminatoria) REFERENCES Eliminatoria (Numero), FOREIGN KEY (Nome_Grupo) REFERENCES Grupo (Nome));
CREATE TABLE Staff (
Staff_ID INTEGER PRIMARY KEY,
Nome TEXT NOT NULL,
Funcao TEXT NOT NULL,
Data_Nascimento TEXT NOT NULL,
Nacionalidade TEXT NOT NULL);
CREATE TABLE Arbitra (
    jogo_id INT,
    arbitro_id INT,
    FOREIGN KEY (jogo_id) REFERENCES Jogo(jogo_id),
    FOREIGN KEY (arbitro_id) REFERENCES Arbitro(arbitro_id)
);
CREATE TABLE equipa_visitante (
    equipa_id INT,
    jogo_id INT,
    PRIMARY KEY (equipa_id, jogo_id),
    FOREIGN KEY (equipa_id) REFERENCES Equipa(equipa_id),
    FOREIGN KEY (jogo_id) REFERENCES Jogo(jogo_id)
);
CREATE TABLE participacao_eliminatoria_equipa (
    equipa_id INT,
    numero INT,
    PRIMARY KEY (equipa_id, numero),
    FOREIGN KEY (equipa_id) REFERENCES Equipa(equipa_id),
    FOREIGN KEY (numero) REFERENCES Eliminatoria(numero)
);
CREATE TABLE participacao_grupo_equipa (
    grupo_id INT,
    equipa_id INT,
    posicao INT,
    golos_marcados INT,
    golos_sofridos INT,
    PRIMARY KEY (grupo_id, equipa_id),
    FOREIGN KEY (grupo_id) REFERENCES Grupo(grupo_id),
    FOREIGN KEY (equipa_id) REFERENCES Equipa(equipa_id),
    CHECK (posicao BETWEEN 1 AND 4),
    CHECK (golos_marcados >= 0),
    CHECK (golos_sofridos >= 0)
);
COMMIT;
