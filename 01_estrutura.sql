-- 01_estrutura.sql-- Criacao do banco, das tabelas e das restricoes

\c postgres
DROP DATABASE IF EXISTS torneio_bi3033872;
CREATE DATABASE torneio_bi3033872;

\c torneio_bi3033872


CREATE TABLE torneio
(
    id_torneio  INTEGER,
    nome        VARCHAR(100) NOT NULL,
    edicao      INTEGER      NOT NULL CHECK (edicao > 0),
    PRIMARY KEY (id_torneio),
    UNIQUE (nome, edicao)
);

CREATE TABLE categoria
(
    id_categoria  INTEGER,
    nome          VARCHAR(30) UNIQUE NOT NULL,
    idade_maxima  INTEGER CHECK (idade_maxima > 0),
    PRIMARY KEY (id_categoria)
);

CREATE TABLE time
(
    id_time  INTEGER,
    nome     VARCHAR(100) UNIQUE NOT NULL,
    cidade   VARCHAR(60)  NOT NULL,
    estado   CHAR(2)      NOT NULL,
    PRIMARY KEY (id_time)
);

CREATE TABLE pessoa
(
    id_pessoa        INTEGER,
    nome             VARCHAR(100) NOT NULL,
    data_nascimento  DATE         NOT NULL,
    PRIMARY KEY (id_pessoa)
);


CREATE TABLE atleta
(
    id_pessoa      INTEGER,
    id_time        INTEGER     NOT NULL,
    id_categoria   INTEGER     NOT NULL,
    posicao        VARCHAR(20) NOT NULL CHECK (posicao IN ('Goleiro', 'Zagueiro', 'Lateral', 'Meio-campo', 'Atacante')),
    numero_camisa  INTEGER     NOT NULL,
    PRIMARY KEY (id_pessoa),
    FOREIGN KEY (id_pessoa)    REFERENCES pessoa (id_pessoa) ON DELETE CASCADE,
    FOREIGN KEY (id_time)      REFERENCES time (id_time) ON DELETE RESTRICT,
    FOREIGN KEY (id_categoria) REFERENCES categoria (id_categoria) ON DELETE RESTRICT,
    UNIQUE (id_time, id_categoria, numero_camisa)
);

CREATE TABLE tecnico
(
    id_pessoa    INTEGER,
    licenca_cbf  VARCHAR(5)  NOT NULL CHECK (licenca_cbf IN ('C', 'B', 'A', 'PRO')),
    cref         VARCHAR(20) UNIQUE,
    id_time      INTEGER     UNIQUE,
    PRIMARY KEY (id_pessoa),
    FOREIGN KEY (id_pessoa) REFERENCES pessoa (id_pessoa) ON DELETE CASCADE,
    FOREIGN KEY (id_time)   REFERENCES time (id_time) ON DELETE SET NULL
);

CREATE TABLE partida
(
    id_partida      INTEGER,
    id_torneio      INTEGER     NOT NULL,
    id_categoria    INTEGER     NOT NULL,
    id_mandante     INTEGER     NOT NULL,
    id_visitante    INTEGER     NOT NULL,
    data_partida    DATE        NOT NULL,
    fase            VARCHAR(15) NOT NULL DEFAULT 'Grupos' CHECK (fase IN ('Grupos', 'Eliminatória')),
    gols_mandante   INTEGER CHECK (gols_mandante >= 0),
    gols_visitante  INTEGER CHECK (gols_visitante >= 0),
    PRIMARY KEY (id_partida),
    FOREIGN KEY (id_torneio)   REFERENCES torneio (id_torneio) ON DELETE RESTRICT,
    FOREIGN KEY (id_categoria) REFERENCES categoria (id_categoria) ON DELETE RESTRICT,
    FOREIGN KEY (id_mandante)  REFERENCES time (id_time) ON DELETE RESTRICT,
    FOREIGN KEY (id_visitante) REFERENCES time (id_time) ON DELETE RESTRICT,
    CHECK (id_mandante <> id_visitante)
);
