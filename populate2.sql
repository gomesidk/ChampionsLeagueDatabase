--
-- File generated with SQLiteStudio v3.4.6 on Sun Dec 1 19:40:25 2024
--
-- Text encoding used: System
--
PRAGMA foreign_keys = off;
BEGIN TRANSACTION;

-- Table: Arbitra
DROP TABLE IF EXISTS Arbitra;
CREATE TABLE IF NOT EXISTS Arbitra (
    jogo_id INT,
    arbitro_id INT,
    PRIMARY KEY (jogo_id, arbitro_id),  -- Composite primary key
    FOREIGN KEY (jogo_id) REFERENCES Jogo(jogo_id),
    FOREIGN KEY (arbitro_id) REFERENCES Arbitro(arbitro_id)
);
INSERT INTO Arbitra (jogo_id, arbitro_id) VALUES (1, 1);
INSERT INTO Arbitra (jogo_id, arbitro_id) VALUES (2, 2);
INSERT INTO Arbitra (jogo_id, arbitro_id) VALUES (3, 3);
INSERT INTO Arbitra (jogo_id, arbitro_id) VALUES (4, 4);
INSERT INTO Arbitra (jogo_id, arbitro_id) VALUES (5, 5);
INSERT INTO Arbitra (jogo_id, arbitro_id) VALUES (6, 6);
INSERT INTO Arbitra (jogo_id, arbitro_id) VALUES (7, 7);
INSERT INTO Arbitra (jogo_id, arbitro_id) VALUES (8, 8);
INSERT INTO Arbitra (jogo_id, arbitro_id) VALUES (9, 9);
INSERT INTO Arbitra (jogo_id, arbitro_id) VALUES (10, 10);
INSERT INTO Arbitra (jogo_id, arbitro_id) VALUES (11, 2);
INSERT INTO Arbitra (jogo_id, arbitro_id) VALUES (12, 3);
INSERT INTO Arbitra (jogo_id, arbitro_id) VALUES (13, 11);
INSERT INTO Arbitra (jogo_id, arbitro_id) VALUES (14, 12);
INSERT INTO Arbitra (jogo_id, arbitro_id) VALUES (15, 13);
INSERT INTO Arbitra (jogo_id, arbitro_id) VALUES (16, 14);

-- Table: Arbitro
DROP TABLE IF EXISTS Arbitro;
CREATE TABLE IF NOT EXISTS "Arbitro" (
    arbitro_id INTEGER PRIMARY KEY AUTOINCREMENT, 
    nome TEXT NOT NULL, 
    funcao TEXT NOT NULL, 
    data_nascimento TEXT NOT NULL, 
    nacionalidade TEXT NOT NULL
);
INSERT INTO Arbitro (arbitro_id, nome, funcao, data_nascimento, nacionalidade) VALUES (1, 'Antonio Mateu Lahoz', 'Referee', '1977-10-12', 'Spain');
INSERT INTO Arbitro (arbitro_id, nome, funcao, data_nascimento, nacionalidade) VALUES (2, 'Bjorn Kuipers', 'Referee', '1973-03-28', 'Netherlands');
INSERT INTO Arbitro (arbitro_id, nome, funcao, data_nascimento, nacionalidade) VALUES (3, 'Daniele Orsato', 'Referee', '1975-11-23', 'Italy');
INSERT INTO Arbitro (arbitro_id, nome, funcao, data_nascimento, nacionalidade) VALUES (4, 'Michael Oliver', 'Referee', '1985-02-20', 'England');
INSERT INTO Arbitro (arbitro_id, nome, funcao, data_nascimento, nacionalidade) VALUES (5, 'Cuneyt Cakir', 'Referee', '1976-11-23', 'Turkey');
INSERT INTO Arbitro (arbitro_id, nome, funcao, data_nascimento, nacionalidade) VALUES (6, 'Szymon Marciniak', 'Referee', '1981-02-07', 'Poland');
INSERT INTO Arbitro (arbitro_id, nome, funcao, data_nascimento, nacionalidade) VALUES (7, 'Felix Brych', 'Referee', '1975-08-03', 'Germany');
INSERT INTO Arbitro (arbitro_id, nome, funcao, data_nascimento, nacionalidade) VALUES (8, 'Damir Skomina', 'Referee', '1976-12-05', 'Slovenia');
INSERT INTO Arbitro (arbitro_id, nome, funcao, data_nascimento, nacionalidade) VALUES (9, 'Danny Makkelie', 'Referee', '1983-04-28', 'Netherlands');
INSERT INTO Arbitro (arbitro_id, nome, funcao, data_nascimento, nacionalidade) VALUES (10, 'Ovidiu Haegan', 'Referee', '1979-04-07', 'Romania');
INSERT INTO Arbitro (arbitro_id, nome, funcao, data_nascimento, nacionalidade) VALUES (11, 'Artur Soares Dias', 'Referee', '1980-10-26', 'Portugal');
INSERT INTO Arbitro (arbitro_id, nome, funcao, data_nascimento, nacionalidade) VALUES (12, 'Marco Guida', 'Referee', '1982-10-28', 'Italy');
INSERT INTO Arbitro (arbitro_id, nome, funcao, data_nascimento, nacionalidade) VALUES (13, 'Anthony Taylor', 'Referee', '1978-10-20', 'England');
INSERT INTO Arbitro (arbitro_id, nome, funcao, data_nascimento, nacionalidade) VALUES (14, 'Nuno Almeida', 'Assistant Referee', '1986-05-15', 'Portugal');
INSERT INTO Arbitro (arbitro_id, nome, funcao, data_nascimento, nacionalidade) VALUES (15, 'Pawel Gil', 'Assistant Referee', '1982-05-03', 'Poland');

-- Table: Eliminatoria
DROP TABLE IF EXISTS Eliminatoria;
CREATE TABLE IF NOT EXISTS "Eliminatoria" (
    numero INTEGER PRIMARY KEY CHECK (numero BETWEEN 0 AND 4));
INSERT INTO Eliminatoria (numero) VALUES (0);
INSERT INTO Eliminatoria (numero) VALUES (1);
INSERT INTO Eliminatoria (numero) VALUES (2);
INSERT INTO Eliminatoria (numero) VALUES (3);
INSERT INTO Eliminatoria (numero) VALUES (4);

-- Table: Equipa
DROP TABLE IF EXISTS Equipa;
CREATE TABLE IF NOT EXISTS "Equipa" (
    equipa_id INTEGER PRIMARY KEY AUTOINCREMENT, 
    nome TEXT NOT NULL, 
    estadio_nome TEXT, 
    FOREIGN KEY (estadio_nome) REFERENCES Estadio (Nome)
);
INSERT INTO Equipa (equipa_id, nome, estadio_nome) VALUES (1, 'Manchester City', 'Etihad Stadium');
INSERT INTO Equipa (equipa_id, nome, estadio_nome) VALUES (2, 'Bayern Munich', 'Allianz Arena');
INSERT INTO Equipa (equipa_id, nome, estadio_nome) VALUES (3, 'Real Madrid', 'Santiago Bernabéu');
INSERT INTO Equipa (equipa_id, nome, estadio_nome) VALUES (4, 'Inter Milan', 'San Siro');
INSERT INTO Equipa (equipa_id, nome, estadio_nome) VALUES (5, 'Napoli', 'Stadio Diego Armando Maradona');
INSERT INTO Equipa (equipa_id, nome, estadio_nome) VALUES (6, 'Arsenal', 'Emirates Stadium');
INSERT INTO Equipa (equipa_id, nome, estadio_nome) VALUES (7, 'Barcelona', 'Camp Nou');
INSERT INTO Equipa (equipa_id, nome, estadio_nome) VALUES (8, 'Paris Saint-Germain', 'Parc des Princes');
INSERT INTO Equipa (equipa_id, nome, estadio_nome) VALUES (9, 'Atletico Madrid', 'Estadio Metropolitano');
INSERT INTO Equipa (equipa_id, nome, estadio_nome) VALUES (10, 'Borussia Dortmund', 'Westfalenstadion');
INSERT INTO Equipa (equipa_id, nome, estadio_nome) VALUES (11, 'AC Milan', 'San Siro');
INSERT INTO Equipa (equipa_id, nome, estadio_nome) VALUES (12, 'RB Leipzig', 'Zentralstadion');
INSERT INTO Equipa (equipa_id, nome, estadio_nome) VALUES (13, 'Newcastle United', 'St James Park');
INSERT INTO Equipa (equipa_id, nome, estadio_nome) VALUES (14, 'Benfica', 'Estadio da Luz');
INSERT INTO Equipa (equipa_id, nome, estadio_nome) VALUES (15, 'Porto', 'Estadio do Dragao');
INSERT INTO Equipa (equipa_id, nome, estadio_nome) VALUES (16, 'Shakhtar Donetsk', 'Central Stadium Shakhtar');
INSERT INTO Equipa (equipa_id, nome, estadio_nome) VALUES (17, 'Celtic', 'Celtic Park');
INSERT INTO Equipa (equipa_id, nome, estadio_nome) VALUES (18, 'Feyenoord', 'De Kuip');
INSERT INTO Equipa (equipa_id, nome, estadio_nome) VALUES (19, 'Lazio', 'Stadio Olimpico');
INSERT INTO Equipa (equipa_id, nome, estadio_nome) VALUES (20, 'Red Bull Salzburg', 'Red Bull Arena');
INSERT INTO Equipa (equipa_id, nome, estadio_nome) VALUES (21, 'Union Berlin', 'Stadion An der Alten Försterei');
INSERT INTO Equipa (equipa_id, nome, estadio_nome) VALUES (22, 'Galatasaray', 'RAMS Park');
INSERT INTO Equipa (equipa_id, nome, estadio_nome) VALUES (23, 'Sevilla', 'Ramon Sanchez-Pizjuan');
INSERT INTO Equipa (equipa_id, nome, estadio_nome) VALUES (24, 'PSV Eindhoven', 'Philips Stadion');
INSERT INTO Equipa (equipa_id, nome, estadio_nome) VALUES (25, 'Copenhagen', 'Parken Stadium');
INSERT INTO Equipa (equipa_id, nome, estadio_nome) VALUES (26, 'Lens', 'Stade Bollaert-Delelis');
INSERT INTO Equipa (equipa_id, nome, estadio_nome) VALUES (27, 'Braga', 'A Pedreira');
INSERT INTO Equipa (equipa_id, nome, estadio_nome) VALUES (28, 'Young Boys', 'Stadion Wankdorf');
INSERT INTO Equipa (equipa_id, nome, estadio_nome) VALUES (29, 'Antwerp', 'Bosuilstadion');
INSERT INTO Equipa (equipa_id, nome, estadio_nome) VALUES (30, 'Real Sociedad', 'Reale Arena');
INSERT INTO Equipa (equipa_id, nome, estadio_nome) VALUES (31, 'Union Saint-Gilloise', 'Stade Joseph Marien');
INSERT INTO Equipa (equipa_id, nome, estadio_nome) VALUES (32, 'Dinamo Zagreb', 'Maksimir Stadium');

-- Table: equipa_da_casa
DROP TABLE IF EXISTS equipa_da_casa;
CREATE TABLE IF NOT EXISTS equipa_da_casa (
    jogo_id INTEGER PRIMARY KEY,
    equipa_id INTEGER,
    FOREIGN KEY (jogo_id) REFERENCES Jogo(jogo_id),
    FOREIGN KEY (equipa_id) REFERENCES Equipa(equipa_id)
);
INSERT INTO equipa_da_casa (jogo_id, equipa_id) VALUES (1, 2);
INSERT INTO equipa_da_casa (jogo_id, equipa_id) VALUES (2, 7);
INSERT INTO equipa_da_casa (jogo_id, equipa_id) VALUES (3, 8);
INSERT INTO equipa_da_casa (jogo_id, equipa_id) VALUES (4, 11);
INSERT INTO equipa_da_casa (jogo_id, equipa_id) VALUES (5, 15);
INSERT INTO equipa_da_casa (jogo_id, equipa_id) VALUES (6, 16);
INSERT INTO equipa_da_casa (jogo_id, equipa_id) VALUES (7, 17);
INSERT INTO equipa_da_casa (jogo_id, equipa_id) VALUES (8, 19);
INSERT INTO equipa_da_casa (jogo_id, equipa_id) VALUES (9, 22);
INSERT INTO equipa_da_casa (jogo_id, equipa_id) VALUES (10, 24);
INSERT INTO equipa_da_casa (jogo_id, equipa_id) VALUES (11, 25);
INSERT INTO equipa_da_casa (jogo_id, equipa_id) VALUES (12, 26);
INSERT INTO equipa_da_casa (jogo_id, equipa_id) VALUES (13, 27);
INSERT INTO equipa_da_casa (jogo_id, equipa_id) VALUES (14, 28);
INSERT INTO equipa_da_casa (jogo_id, equipa_id) VALUES (15, 29);
INSERT INTO equipa_da_casa (jogo_id, equipa_id) VALUES (16, 31);

-- Table: equipa_visitante
DROP TABLE IF EXISTS equipa_visitante;
CREATE TABLE IF NOT EXISTS equipa_visitante (
    jogo_id INTEGER PRIMARY KEY,
    equipa_id INTEGER,
    FOREIGN KEY (equipa_id) REFERENCES Equipa(equipa_id),
    FOREIGN KEY (jogo_id) REFERENCES Jogo(jogo_id)
);
INSERT INTO equipa_visitante (jogo_id, equipa_id) VALUES (1, 1);
INSERT INTO equipa_visitante (jogo_id, equipa_id) VALUES (2, 9);
INSERT INTO equipa_visitante (jogo_id, equipa_id) VALUES (3, 6);
INSERT INTO equipa_visitante (jogo_id, equipa_id) VALUES (4, 14);
INSERT INTO equipa_visitante (jogo_id, equipa_id) VALUES (5, 30);
INSERT INTO equipa_visitante (jogo_id, equipa_id) VALUES (6, 12);
INSERT INTO equipa_visitante (jogo_id, equipa_id) VALUES (7, 13);
INSERT INTO equipa_visitante (jogo_id, equipa_id) VALUES (8, 20);
INSERT INTO equipa_visitante (jogo_id, equipa_id) VALUES (9, 5);
INSERT INTO equipa_visitante (jogo_id, equipa_id) VALUES (10, 4);
INSERT INTO equipa_visitante (jogo_id, equipa_id) VALUES (11, 18);
INSERT INTO equipa_visitante (jogo_id, equipa_id) VALUES (12, 23);
INSERT INTO equipa_visitante (jogo_id, equipa_id) VALUES (13, 3);
INSERT INTO equipa_visitante (jogo_id, equipa_id) VALUES (14, 21);
INSERT INTO equipa_visitante (jogo_id, equipa_id) VALUES (15, 10);
INSERT INTO equipa_visitante (jogo_id, equipa_id) VALUES (16, 32);

-- Table: Estadio
DROP TABLE IF EXISTS Estadio;
CREATE TABLE IF NOT EXISTS "Estadio" (
    nome TEXT PRIMARY KEY, 
    localizacao TEXT NOT NULL, 
    lotacao_max INTEGER NOT NULL
);
INSERT INTO Estadio (nome, localizacao, lotacao_max) VALUES ('Etihad Stadium', 'Manchester, England', 53400);
INSERT INTO Estadio (nome, localizacao, lotacao_max) VALUES ('Allianz Arena', 'Munich, Germany', 75000);
INSERT INTO Estadio (nome, localizacao, lotacao_max) VALUES ('Santiago Bernabéu', 'Madrid, Spain', 81044);
INSERT INTO Estadio (nome, localizacao, lotacao_max) VALUES ('San Siro', 'Milan, Italy', 80018);
INSERT INTO Estadio (nome, localizacao, lotacao_max) VALUES ('Stadio Diego Armando Maradona', 'Naples, Italy', 54636);
INSERT INTO Estadio (nome, localizacao, lotacao_max) VALUES ('Emirates Stadium', 'London, England', 60260);
INSERT INTO Estadio (nome, localizacao, lotacao_max) VALUES ('Camp Nou', 'Barcelona, Spain', 99354);
INSERT INTO Estadio (nome, localizacao, lotacao_max) VALUES ('Parc des Princes', 'Paris, France', 48479);
INSERT INTO Estadio (nome, localizacao, lotacao_max) VALUES ('Estadio Metropolitano', 'Madrid, Spain', 68000);
INSERT INTO Estadio (nome, localizacao, lotacao_max) VALUES ('Westfalenstadion', 'Dortmund, Germany', 81365);
INSERT INTO Estadio (nome, localizacao, lotacao_max) VALUES ('Zentralstadion', 'Leipzig, Germany', 47000);
INSERT INTO Estadio (nome, localizacao, lotacao_max) VALUES ('St James Park', 'Newcastle, England', 52207);
INSERT INTO Estadio (nome, localizacao, lotacao_max) VALUES ('Estadio da Luz', 'Lisbon, Portugal', 65460);
INSERT INTO Estadio (nome, localizacao, lotacao_max) VALUES ('Estadio do Dragao', 'Porto, Portugal', 50033);
INSERT INTO Estadio (nome, localizacao, lotacao_max) VALUES ('Central Stadium Shakhtar', 'Donetsk, Ukraine', 52000);
INSERT INTO Estadio (nome, localizacao, lotacao_max) VALUES ('Celtic Park', 'Glasgow, Scotland', 60000);
INSERT INTO Estadio (nome, localizacao, lotacao_max) VALUES ('De Kuip', 'Rotterdam, Netherlands', 51177);
INSERT INTO Estadio (nome, localizacao, lotacao_max) VALUES ('Stadio Olimpico', 'Rome, Italy', 72698);
INSERT INTO Estadio (nome, localizacao, lotacao_max) VALUES ('Red Bull Arena', 'Salzburg, Austria', 31000);
INSERT INTO Estadio (nome, localizacao, lotacao_max) VALUES ('Stadion An der Alten Försterei', 'Berlin, Germany', 22000);
INSERT INTO Estadio (nome, localizacao, lotacao_max) VALUES ('RAMS Park', 'Istanbul, Turkey', 52000);
INSERT INTO Estadio (nome, localizacao, lotacao_max) VALUES ('Ramon Sanchez-Pizjuan', 'Sevilla, Spain', 43000);
INSERT INTO Estadio (nome, localizacao, lotacao_max) VALUES ('Philips Stadion', 'Eindhoven, Netherlands', 35100);
INSERT INTO Estadio (nome, localizacao, lotacao_max) VALUES ('Parken Stadium', 'Copenhagen, Denmark', 38065);
INSERT INTO Estadio (nome, localizacao, lotacao_max) VALUES ('Stade Bollaert-Delelis', 'Lens, France', 38000);
INSERT INTO Estadio (nome, localizacao, lotacao_max) VALUES ('A Pedreira', 'Braga, Portugal', 30000);
INSERT INTO Estadio (nome, localizacao, lotacao_max) VALUES ('Stadion Wankdorf', 'Bern, Switzerland', 31600);
INSERT INTO Estadio (nome, localizacao, lotacao_max) VALUES ('Bosuilstadion', 'Antwerp, Belgium', 16700);
INSERT INTO Estadio (nome, localizacao, lotacao_max) VALUES ('Reale Arena', 'San Sebastián, Spain', 39500);
INSERT INTO Estadio (nome, localizacao, lotacao_max) VALUES ('Stade Joseph Marien', 'Brussels, Belgium', 8000);
INSERT INTO Estadio (nome, localizacao, lotacao_max) VALUES ('Maksimir Stadium', 'Zagreb, Croatia', 35000);

-- Table: Grupo
DROP TABLE IF EXISTS Grupo;
CREATE TABLE IF NOT EXISTS Grupo (
nome TEXT PRIMARY KEY CHECK (nome BETWEEN 'A' AND 'H' OR nome = 'N'));
INSERT INTO Grupo (nome) VALUES ('A');
INSERT INTO Grupo (nome) VALUES ('B');
INSERT INTO Grupo (nome) VALUES ('C');
INSERT INTO Grupo (nome) VALUES ('D');
INSERT INTO Grupo (nome) VALUES ('E');
INSERT INTO Grupo (nome) VALUES ('F');
INSERT INTO Grupo (nome) VALUES ('G');
INSERT INTO Grupo (nome) VALUES ('H');
INSERT INTO Grupo (nome) VALUES ('N');

-- Table: Jogador
DROP TABLE IF EXISTS Jogador;
CREATE TABLE IF NOT EXISTS "Jogador" (
    jogador_id INTEGER PRIMARY KEY AUTOINCREMENT,
    nome TEXT NOT NULL,
    numero INTEGER CHECK (numero BETWEEN 1 AND 99),
    posicao TEXT NOT NULL,
    data_nasc TEXT NOT NULL,
    equipa_id INTEGER,
    FOREIGN KEY (equipa_id) REFERENCES Equipa (equipa_id)
);
INSERT INTO Jogador (jogador_id, nome, numero, posicao, data_nasc, equipa_id) VALUES (1, 'Kevin De Bruyne', 17, 'Medio', '1991-06-28', 1);
INSERT INTO Jogador (jogador_id, nome, numero, posicao, data_nasc, equipa_id) VALUES (2, 'Robert Lewandowski', 9, 'Atacante', '1988-08-21', 7);
INSERT INTO Jogador (jogador_id, nome, numero, posicao, data_nasc, equipa_id) VALUES (3, 'Manuel Neuer', 1, 'Guarda-Redes', '1986-03-27', 2);
INSERT INTO Jogador (jogador_id, nome, numero, posicao, data_nasc, equipa_id) VALUES (4, 'Karim Benzema', 9, 'Atacante', '1987-12-19', 3);
INSERT INTO Jogador (jogador_id, nome, numero, posicao, data_nasc, equipa_id) VALUES (5, 'Lautaro Martinez', 10, 'Atacante', '1997-08-22', 4);
INSERT INTO Jogador (jogador_id, nome, numero, posicao, data_nasc, equipa_id) VALUES (6, 'Victor Osimhen', 9, 'Atacante', '1998-04-29', 5);
INSERT INTO Jogador (jogador_id, nome, numero, posicao, data_nasc, equipa_id) VALUES (7, 'Bukayo Saka', 7, 'Medio', '2001-09-05', 6);
INSERT INTO Jogador (jogador_id, nome, numero, posicao, data_nasc, equipa_id) VALUES (8, 'Lionel Messi', 30, 'Atacante', '1987-06-24', 8);
INSERT INTO Jogador (jogador_id, nome, numero, posicao, data_nasc, equipa_id) VALUES (9, 'Antoine Griezmann', 8, 'Medio', '1991-03-21', 9);
INSERT INTO Jogador (jogador_id, nome, numero, posicao, data_nasc, equipa_id) VALUES (10, 'Jude Bellingham', 5, 'Medio', '2003-06-29', 3);
INSERT INTO Jogador (jogador_id, nome, numero, posicao, data_nasc, equipa_id) VALUES (11, 'Marco Reus', 11, 'Medio', '1989-05-31', 10);
INSERT INTO Jogador (jogador_id, nome, numero, posicao, data_nasc, equipa_id) VALUES (12, 'Theo Hernandez', 19, 'Defesa', '1997-10-06', 11);
INSERT INTO Jogador (jogador_id, nome, numero, posicao, data_nasc, equipa_id) VALUES (13, 'Christopher Nkunku', 18, 'Medio', '1997-11-14', 12);
INSERT INTO Jogador (jogador_id, nome, numero, posicao, data_nasc, equipa_id) VALUES (14, 'Bruno Guimaraes', 39, 'Medio', '1997-11-16', 13);
INSERT INTO Jogador (jogador_id, nome, numero, posicao, data_nasc, equipa_id) VALUES (15, 'Joao Mario', 10, 'Medio', '1993-01-19', 14);
INSERT INTO Jogador (jogador_id, nome, numero, posicao, data_nasc, equipa_id) VALUES (16, 'Pepe', 3, 'Defesa', '1982-02-26', 15);
INSERT INTO Jogador (jogador_id, nome, numero, posicao, data_nasc, equipa_id) VALUES (17, 'Marlos', 11, 'Medio', '1988-06-07', 16);
INSERT INTO Jogador (jogador_id, nome, numero, posicao, data_nasc, equipa_id) VALUES (18, 'Kyogo Furuhashi', 8, 'Atacante', '1995-01-20', 17);
INSERT INTO Jogador (jogador_id, nome, numero, posicao, data_nasc, equipa_id) VALUES (19, 'Orkun Kokcu', 20, 'Medio', '2000-12-29', 18);
INSERT INTO Jogador (jogador_id, nome, numero, posicao, data_nasc, equipa_id) VALUES (20, 'Sergei Milinkovic-Savic', 21, 'Medio', '1995-02-27', 19);
INSERT INTO Jogador (jogador_id, nome, numero, posicao, data_nasc, equipa_id) VALUES (21, 'Noah Okafor', 8, 'Atacante', '2000-05-24', 20);
INSERT INTO Jogador (jogador_id, nome, numero, posicao, data_nasc, equipa_id) VALUES (22, 'Marius Bulter', 9, 'Atacante', '1992-03-04', 21);
INSERT INTO Jogador (jogador_id, nome, numero, posicao, data_nasc, equipa_id) VALUES (23, 'Iker Muniain', 10, 'Medio', '1992-12-19', 30);
INSERT INTO Jogador (jogador_id, nome, numero, posicao, data_nasc, equipa_id) VALUES (24, 'Cengiz Under', 17, 'Medio', '1997-07-14', 22);
INSERT INTO Jogador (jogador_id, nome, numero, posicao, data_nasc, equipa_id) VALUES (25, 'Yassine Bounou', 13, 'Guarda-Redes', '1991-04-05', 23);
INSERT INTO Jogador (jogador_id, nome, numero, posicao, data_nasc, equipa_id) VALUES (26, 'Joao Felix', 11, 'Atacante', '1999-11-29', 24);
INSERT INTO Jogador (jogador_id, nome, numero, posicao, data_nasc, equipa_id) VALUES (27, 'Vanja Milinkovic-Savic', 1, 'Guarda-Redes', '1997-02-20', 25);
INSERT INTO Jogador (jogador_id, nome, numero, posicao, data_nasc, equipa_id) VALUES (28, 'Lois Openda', 9, 'Atacante', '1997-02-07', 26);
INSERT INTO Jogador (jogador_id, nome, numero, posicao, data_nasc, equipa_id) VALUES (29, 'Ricardo Horta', 21, 'Atacante', '1994-09-15', 27);
INSERT INTO Jogador (jogador_id, nome, numero, posicao, data_nasc, equipa_id) VALUES (30, 'Meschack Elia', 10, 'Atacante', '1997-07-03', 28);
INSERT INTO Jogador (jogador_id, nome, numero, posicao, data_nasc, equipa_id) VALUES (31, 'Michel Ange Balikwisha', 8, 'Medio', '1998-05-04', 29);
INSERT INTO Jogador (jogador_id, nome, numero, posicao, data_nasc, equipa_id) VALUES (32, 'Mislav Orsic', 11, 'Atacante', '1992-12-29', 32);

-- Table: Jogo
DROP TABLE IF EXISTS Jogo;
CREATE TABLE IF NOT EXISTS "Jogo" (
    jogo_id INTEGER PRIMARY KEY AUTOINCREMENT,
    data TEXT NOT NULL,
    horario TEXT NOT NULL,
    numero_adeptos INTEGER NOT NULL,
    nome_estadio TEXT,
    numero_eliminatoria INTEGER,
    nome_grupo TEXT,
    FOREIGN KEY (nome_estadio) REFERENCES Estadio (nome),
    FOREIGN KEY (numero_eliminatoria) REFERENCES Eliminatoria (numero),
    FOREIGN KEY (nome_grupo) REFERENCES Grupo (nome)
);
INSERT INTO Jogo (jogo_id, data, horario, numero_adeptos, nome_estadio, numero_eliminatoria, nome_grupo) VALUES (1, '2023-09-19', '21:00', 50000, 'Allianz Arena', 0, 'A');
INSERT INTO Jogo (jogo_id, data, horario, numero_adeptos, nome_estadio, numero_eliminatoria, nome_grupo) VALUES (2, '2023-09-20', '21:00', 70000, 'Parc des Princes', 0, 'F');
INSERT INTO Jogo (jogo_id, data, horario, numero_adeptos, nome_estadio, numero_eliminatoria, nome_grupo) VALUES (3, '2023-10-04', '21:00', 81365, 'Westfalenstadion', 0, 'C');
INSERT INTO Jogo (jogo_id, data, horario, numero_adeptos, nome_estadio, numero_eliminatoria, nome_grupo) VALUES (4, '2023-09-20', '21:00', 55000, 'Camp Nou', 0, 'H');
INSERT INTO Jogo (jogo_id, data, horario, numero_adeptos, nome_estadio, numero_eliminatoria, nome_grupo) VALUES (5, '2023-09-20', '21:00', 60000, 'Estadio do Dragao', 0, 'H');
INSERT INTO Jogo (jogo_id, data, horario, numero_adeptos, nome_estadio, numero_eliminatoria, nome_grupo) VALUES (6, '2023-10-04', '21:00', 50370, 'Parc des Princes', 0, 'F');
INSERT INTO Jogo (jogo_id, data, horario, numero_adeptos, nome_estadio, numero_eliminatoria, nome_grupo) VALUES (7, '2023-10-04', '21:00', 62000, 'Parc des Princes', 0, 'F');
INSERT INTO Jogo (jogo_id, data, horario, numero_adeptos, nome_estadio, numero_eliminatoria, nome_grupo) VALUES (8, '2023-10-04', '21:00', 48000, 'Stadio Olimpico', 0, 'E');
INSERT INTO Jogo (jogo_id, data, horario, numero_adeptos, nome_estadio, numero_eliminatoria, nome_grupo) VALUES (9, '2023-10-04', '21:00', 55000, 'Estadio do Dragao', 0, 'A');
INSERT INTO Jogo (jogo_id, data, horario, numero_adeptos, nome_estadio, numero_eliminatoria, nome_grupo) VALUES (10, '2024-02-13', '21:00', 68000, 'Santiago Bernabéu', 1, 'N');
INSERT INTO Jogo (jogo_id, data, horario, numero_adeptos, nome_estadio, numero_eliminatoria, nome_grupo) VALUES (11, '2024-02-14', '21:00', 60000, 'Etihad Stadium', 1, 'N');
INSERT INTO Jogo (jogo_id, data, horario, numero_adeptos, nome_estadio, numero_eliminatoria, nome_grupo) VALUES (12, '2024-03-05', '21:00', 55000, 'San Siro', 2, 'N');
INSERT INTO Jogo (jogo_id, data, horario, numero_adeptos, nome_estadio, numero_eliminatoria, nome_grupo) VALUES (13, '2023-10-03', '21:00', 52350, 'St James Park', 0, 'D');
INSERT INTO Jogo (jogo_id, data, horario, numero_adeptos, nome_estadio, numero_eliminatoria, nome_grupo) VALUES (14, '2024-04-09', '21:00', 70000, 'Parc des Princes', 3, 'N');
INSERT INTO Jogo (jogo_id, data, horario, numero_adeptos, nome_estadio, numero_eliminatoria, nome_grupo) VALUES (15, '2024-06-01', '21:00', 90000, 'Wembley Stadium', 4, 'N');
INSERT INTO Jogo (jogo_id, data, horario, numero_adeptos, nome_estadio, numero_eliminatoria, nome_grupo) VALUES (16, '2025-08-10', '21:00', 10000, 'Stadio Diego Armando Maradona', 0, 'A');

-- Table: participacao_eliminatoria_equipa
DROP TABLE IF EXISTS participacao_eliminatoria_equipa;
CREATE TABLE IF NOT EXISTS participacao_eliminatoria_equipa (
    equipa_id INT,
    numero INT,
    PRIMARY KEY (equipa_id, numero),
    FOREIGN KEY (equipa_id) REFERENCES Equipa(equipa_id),
    FOREIGN KEY (numero) REFERENCES Eliminatoria(numero)
);
INSERT INTO participacao_eliminatoria_equipa (equipa_id, numero) VALUES (16, 0);
INSERT INTO participacao_eliminatoria_equipa (equipa_id, numero) VALUES (28, 0);
INSERT INTO participacao_eliminatoria_equipa (equipa_id, numero) VALUES (29, 0);
INSERT INTO participacao_eliminatoria_equipa (equipa_id, numero) VALUES (32, 0);
INSERT INTO participacao_eliminatoria_equipa (equipa_id, numero) VALUES (25, 0);
INSERT INTO participacao_eliminatoria_equipa (equipa_id, numero) VALUES (22, 0);
INSERT INTO participacao_eliminatoria_equipa (equipa_id, numero) VALUES (26, 0);
INSERT INTO participacao_eliminatoria_equipa (equipa_id, numero) VALUES (31, 0);
INSERT INTO participacao_eliminatoria_equipa (equipa_id, numero) VALUES (21, 0);
INSERT INTO participacao_eliminatoria_equipa (equipa_id, numero) VALUES (24, 0);
INSERT INTO participacao_eliminatoria_equipa (equipa_id, numero) VALUES (23, 0);
INSERT INTO participacao_eliminatoria_equipa (equipa_id, numero) VALUES (20, 0);
INSERT INTO participacao_eliminatoria_equipa (equipa_id, numero) VALUES (27, 0);
INSERT INTO participacao_eliminatoria_equipa (equipa_id, numero) VALUES (30, 0);
INSERT INTO participacao_eliminatoria_equipa (equipa_id, numero) VALUES (18, 0);
INSERT INTO participacao_eliminatoria_equipa (equipa_id, numero) VALUES (14, 0);
INSERT INTO participacao_eliminatoria_equipa (equipa_id, numero) VALUES (19, 1);
INSERT INTO participacao_eliminatoria_equipa (equipa_id, numero) VALUES (15, 1);
INSERT INTO participacao_eliminatoria_equipa (equipa_id, numero) VALUES (6, 1);
INSERT INTO participacao_eliminatoria_equipa (equipa_id, numero) VALUES (8, 1);
INSERT INTO participacao_eliminatoria_equipa (equipa_id, numero) VALUES (5, 1);
INSERT INTO participacao_eliminatoria_equipa (equipa_id, numero) VALUES (11, 1);
INSERT INTO participacao_eliminatoria_equipa (equipa_id, numero) VALUES (10, 1);
INSERT INTO participacao_eliminatoria_equipa (equipa_id, numero) VALUES (9, 1);
INSERT INTO participacao_eliminatoria_equipa (equipa_id, numero) VALUES (7, 2);
INSERT INTO participacao_eliminatoria_equipa (equipa_id, numero) VALUES (4, 2);
INSERT INTO participacao_eliminatoria_equipa (equipa_id, numero) VALUES (13, 2);
INSERT INTO participacao_eliminatoria_equipa (equipa_id, numero) VALUES (12, 2);
INSERT INTO participacao_eliminatoria_equipa (equipa_id, numero) VALUES (2, 3);
INSERT INTO participacao_eliminatoria_equipa (equipa_id, numero) VALUES (3, 3);
INSERT INTO participacao_eliminatoria_equipa (equipa_id, numero) VALUES (1, 4);
INSERT INTO participacao_eliminatoria_equipa (equipa_id, numero) VALUES (17, 4);

-- Table: participacao_grupo_equipa
DROP TABLE IF EXISTS participacao_grupo_equipa;
CREATE TABLE IF NOT EXISTS "participacao_grupo_equipa" (
    grupo_nome TEXT,
    equipa_id INT,
    posicao INT,
    golos_marcados INT,
    golos_sofridos INT,
    PRIMARY KEY (grupo_nome, equipa_id),
    FOREIGN KEY (equipa_id) REFERENCES Equipa(equipa_id),
    FOREIGN KEY (grupo_nome) REFERENCES Grupo(Nome),
    CHECK (posicao BETWEEN 1 AND 4),
    CHECK (golos_marcados >= 0),
    CHECK (golos_sofridos >= 0)
);
INSERT INTO participacao_grupo_equipa (grupo_nome, equipa_id, posicao, golos_marcados, golos_sofridos) VALUES ('A', 2, 1, 15, 5);
INSERT INTO participacao_grupo_equipa (grupo_nome, equipa_id, posicao, golos_marcados, golos_sofridos) VALUES ('A', 15, 2, 10, 8);
INSERT INTO participacao_grupo_equipa (grupo_nome, equipa_id, posicao, golos_marcados, golos_sofridos) VALUES ('A', 29, 3, 5, 10);
INSERT INTO participacao_grupo_equipa (grupo_nome, equipa_id, posicao, golos_marcados, golos_sofridos) VALUES ('A', 28, 4, 3, 15);
INSERT INTO participacao_grupo_equipa (grupo_nome, equipa_id, posicao, golos_marcados, golos_sofridos) VALUES ('B', 3, 1, 12, 6);
INSERT INTO participacao_grupo_equipa (grupo_nome, equipa_id, posicao, golos_marcados, golos_sofridos) VALUES ('B', 16, 2, 9, 9);
INSERT INTO participacao_grupo_equipa (grupo_nome, equipa_id, posicao, golos_marcados, golos_sofridos) VALUES ('B', 31, 3, 7, 11);
INSERT INTO participacao_grupo_equipa (grupo_nome, equipa_id, posicao, golos_marcados, golos_sofridos) VALUES ('B', 24, 4, 4, 14);
INSERT INTO participacao_grupo_equipa (grupo_nome, equipa_id, posicao, golos_marcados, golos_sofridos) VALUES ('C', 10, 1, 13, 4);
INSERT INTO participacao_grupo_equipa (grupo_nome, equipa_id, posicao, golos_marcados, golos_sofridos) VALUES ('C', 30, 2, 10, 8);
INSERT INTO participacao_grupo_equipa (grupo_nome, equipa_id, posicao, golos_marcados, golos_sofridos) VALUES ('C', 18, 3, 6, 12);
INSERT INTO participacao_grupo_equipa (grupo_nome, equipa_id, posicao, golos_marcados, golos_sofridos) VALUES ('C', 20, 4, 4, 14);
INSERT INTO participacao_grupo_equipa (grupo_nome, equipa_id, posicao, golos_marcados, golos_sofridos) VALUES ('D', 13, 1, 11, 7);
INSERT INTO participacao_grupo_equipa (grupo_nome, equipa_id, posicao, golos_marcados, golos_sofridos) VALUES ('D', 9, 2, 9, 9);
INSERT INTO participacao_grupo_equipa (grupo_nome, equipa_id, posicao, golos_marcados, golos_sofridos) VALUES ('D', 25, 3, 6, 10);
INSERT INTO participacao_grupo_equipa (grupo_nome, equipa_id, posicao, golos_marcados, golos_sofridos) VALUES ('D', 27, 4, 5, 13);
INSERT INTO participacao_grupo_equipa (grupo_nome, equipa_id, posicao, golos_marcados, golos_sofridos) VALUES ('E', 19, 1, 12, 5);
INSERT INTO participacao_grupo_equipa (grupo_nome, equipa_id, posicao, golos_marcados, golos_sofridos) VALUES ('E', 22, 2, 9, 7);
INSERT INTO participacao_grupo_equipa (grupo_nome, equipa_id, posicao, golos_marcados, golos_sofridos) VALUES ('E', 26, 3, 6, 12);
INSERT INTO participacao_grupo_equipa (grupo_nome, equipa_id, posicao, golos_marcados, golos_sofridos) VALUES ('E', 21, 4, 4, 13);
INSERT INTO participacao_grupo_equipa (grupo_nome, equipa_id, posicao, golos_marcados, golos_sofridos) VALUES ('F', 1, 1, 14, 7);
INSERT INTO participacao_grupo_equipa (grupo_nome, equipa_id, posicao, golos_marcados, golos_sofridos) VALUES ('F', 8, 2, 10, 9);
INSERT INTO participacao_grupo_equipa (grupo_nome, equipa_id, posicao, golos_marcados, golos_sofridos) VALUES ('F', 23, 3, 7, 11);
INSERT INTO participacao_grupo_equipa (grupo_nome, equipa_id, posicao, golos_marcados, golos_sofridos) VALUES ('F', 14, 4, 5, 13);
INSERT INTO participacao_grupo_equipa (grupo_nome, equipa_id, posicao, golos_marcados, golos_sofridos) VALUES ('G', 7, 1, 13, 6);
INSERT INTO participacao_grupo_equipa (grupo_nome, equipa_id, posicao, golos_marcados, golos_sofridos) VALUES ('G', 6, 2, 9, 7);
INSERT INTO participacao_grupo_equipa (grupo_nome, equipa_id, posicao, golos_marcados, golos_sofridos) VALUES ('G', 12, 3, 6, 12);
INSERT INTO participacao_grupo_equipa (grupo_nome, equipa_id, posicao, golos_marcados, golos_sofridos) VALUES ('G', 32, 4, 4, 15);
INSERT INTO participacao_grupo_equipa (grupo_nome, equipa_id, posicao, golos_marcados, golos_sofridos) VALUES ('H', 4, 1, 14, 6);
INSERT INTO participacao_grupo_equipa (grupo_nome, equipa_id, posicao, golos_marcados, golos_sofridos) VALUES ('H', 5, 2, 11, 7);
INSERT INTO participacao_grupo_equipa (grupo_nome, equipa_id, posicao, golos_marcados, golos_sofridos) VALUES ('H', 17, 3, 8, 12);
INSERT INTO participacao_grupo_equipa (grupo_nome, equipa_id, posicao, golos_marcados, golos_sofridos) VALUES ('H', 11, 4, 6, 14);

-- Table: STAFF
DROP TABLE IF EXISTS STAFF;
CREATE TABLE IF NOT EXISTS STAFF (
    staff_id INTEGER PRIMARY KEY AUTOINCREMENT,
    nome TEXT NOT NULL,
    funcao TEXT NOT NULL,
    data_nasc TEXT NOT NULL,
    nacionalidade TEXT NOT NULL,
    equipa_id INTEGER,
    FOREIGN KEY (equipa_id) REFERENCES Equipa (equipa_id)
);
INSERT INTO STAFF (staff_id, nome, funcao, data_nasc, nacionalidade, equipa_id) VALUES (1, 'John Smith', 'Coach', '1975-05-15', 'English', 1);
INSERT INTO STAFF (staff_id, nome, funcao, data_nasc, nacionalidade, equipa_id) VALUES (2, 'Carlos Mendes', 'Assistant Coach', '1980-08-20', 'Portuguese', 1);
INSERT INTO STAFF (staff_id, nome, funcao, data_nasc, nacionalidade, equipa_id) VALUES (3, 'Hiroshi Tanaka', 'Medical Staff', '1985-03-10', 'Japanese', 2);
INSERT INTO STAFF (staff_id, nome, funcao, data_nasc, nacionalidade, equipa_id) VALUES (4, 'Marie Dubois', 'Coach', '1972-11-25', 'French', 3);
INSERT INTO STAFF (staff_id, nome, funcao, data_nasc, nacionalidade, equipa_id) VALUES (5, 'Luca Bianchi', 'Assistant Coach', '1983-07-30', 'Italian', 4);
INSERT INTO STAFF (staff_id, nome, funcao, data_nasc, nacionalidade, equipa_id) VALUES (6, 'Peter Johansson', 'Fitness Coach', '1989-01-05', 'Swedish', 5);
INSERT INTO STAFF (staff_id, nome, funcao, data_nasc, nacionalidade, equipa_id) VALUES (7, 'Nina Svensson', 'Team Doctor', '1978-09-18', 'Swedish', 6);
INSERT INTO STAFF (staff_id, nome, funcao, data_nasc, nacionalidade, equipa_id) VALUES (8, 'Alejandro Gomez', 'Coach', '1970-04-22', 'Argentine', 7);
INSERT INTO STAFF (staff_id, nome, funcao, data_nasc, nacionalidade, equipa_id) VALUES (9, 'Sven Moller', 'Fitness Coach', '1982-12-10', 'German', 8);
INSERT INTO STAFF (staff_id, nome, funcao, data_nasc, nacionalidade, equipa_id) VALUES (10, 'Ibrahim Hassan', 'Assistant Coach', '1976-06-14', 'Egyptian', 9);
INSERT INTO STAFF (staff_id, nome, funcao, data_nasc, nacionalidade, equipa_id) VALUES (11, 'Victor Kowalski', 'Team Analyst', '1984-02-17', 'Polish', 10);
INSERT INTO STAFF (staff_id, nome, funcao, data_nasc, nacionalidade, equipa_id) VALUES (12, 'Anne Muller', 'Physiotherapist', '1991-05-09', 'German', 11);
INSERT INTO STAFF (staff_id, nome, funcao, data_nasc, nacionalidade, equipa_id) VALUES (13, 'Thomas Connor', 'Coach', '1968-11-11', 'Irish', 12);
INSERT INTO STAFF (staff_id, nome, funcao, data_nasc, nacionalidade, equipa_id) VALUES (14, 'Jose Pereira', 'Assistant Coach', '1981-03-28', 'Brazilian', 13);
INSERT INTO STAFF (staff_id, nome, funcao, data_nasc, nacionalidade, equipa_id) VALUES (15, 'Fatima Ahmed', 'Nutritionist', '1987-08-16', 'Moroccan', 14);

COMMIT TRANSACTION;
PRAGMA foreign_keys = on;
