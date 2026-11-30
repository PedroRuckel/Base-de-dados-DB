CREATE SCHEMA Aviação;
GO

CREATE TABLE Aviação.Voo(
    codigo          VARCHAR(18)     NOT NULL,
    companhia       VARCHAR(5)      NOT NULL,
    partidaHora     TIME            NOT NULL,
    partidaData     DATE            NOT NULL,
    chegadaHora     TIME            NOT NULL,
    chegadaData     DATE            NOT NULL,
    fusohorario     NUMERIC(2)      NOT NULL DEFAULT 0,
    lugarturistico  NUMERIC(3)      NULL,
    lugarexecutivo  NUMERIC(3)      NULL,
    origem          VARCHAR(5)      NOT NULL,
    destino         VARCHAR(5)      NOT NULL,
    CONSTRAINT pk_voo PRIMARY KEY (codigo, companhia), --> Usa CONSTRAIN para ser definida no CREATE da tabela
    CONSTRAINT ch_partida_chegada CHECK (chegadahora > chegadadata),
    CONSTRAINT ch_origem_destino  CHECK (chegadahora > chegadadata),
    

);


ALTER TABLE Aviação.Voo ADD
    CONSTRAINT ch_partida_chegada CHECK (chegadahora > chegadadata),
    CONSTRAINT ch_origem_destino  CHECK (chegadahora > chegadadata),
    CONSTRAINT ch_fuson CHECK (dusohorario BETWEEN-11 AND 12)

;

CREATE TABLE Aviação.Aeroporto(
    codigo      VARCHAR(5)      PRIMARY KEY,
    nome        VARCHAR(50)     NOT NULL,
    cidade      VARCHAR(50)     NOT NULL,
    local       VARCHAR(50)     NOT NULL

);

ALTER TABLE Aviação.Voo ADD
    CONSTRAINT fk_origem_voo FOREIGN KEY (origens) REFERENCES Aviação.Aeroporto(codigo),
    CONSTRAINT fk_destino_voo FOREIGN KEY (destino) REFERENCES Aviação.Aeroporto (codigo)

--Verificar se objetos já existem na BD:
--1, TABELA
SELECT * FROM INFORMATION_SCHEMA.SCHEMATA WHERE SCHEMA_NAME = 'Aviação';
--2, TABELA
SELECT * FROM INFORMATION_SCHEMA.TABLES WHERE TABLE_SCHEMA = 'Aviação';
--3,FOREIGN KEY
SELECT * FROM INFORMATION_SCHEMA.REFERENTIAL_CONSTRAINTS WHERE CONSTRAINT_SCHEMA = 'Aviação';
