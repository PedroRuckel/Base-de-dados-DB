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

-- Verificar se objectos já existem na BD:
-- 1. SCHEMA
SELECT * FROM INFORMATION_SCHEMA.SCHEMATA WHERE SCHEMA_NAME = 'Aviacao';
-- 2. TABELA
SELECT * FROM INFORMATION_SCHEMA.TABLES WHERE TABLE_SCHEMA = 'Aviacao';
-- 3. Foreign Key
SELECT * FROM INFORMATION_SCHEMA.REFERENTIAL_CONSTRAINTS WHERE CONSTRAINT_SCHEMA = 'Aviacao';
-- 4. CHECK CONSTRAINT
SELECT * FROM INFORMATION_SCHEMA.CHECK_CONSTRAINTS WHERE CONSTRAINT_SCHEMA = 'Aviacao';
-- 5. PRIMARY KEY
SELECT * FROM INFORMATION_SCHEMA.TABLE_CONSTRAINTS WHERE CONSTRAINT_SCHEMA = 'Aviacao' AND CONSTRAINT_TYPE = 'PRIMARY KEY';

-- Após aplicação, uma FK também cria uma restrição inversa
-- A tabela MASTER não pode ser apagada ou alterada enquanto tiver FK na SLAVE
-- Apagar a MASTER implica apagar qualquer FK existente
ALTER TABLE Aviacao.Voo DROP CONSTRAINT fk_origem_voo;
ALTER TABLE Aviacao.Voo DROP CONSTRAINT fk_destino_voo;
DROP TABLE Aviacao.Aeroporto;

INSERT INTO Aviacao.Voo
    VALUES ('TP211','TAP','08:00','2023-10-01','12:00','2023-10-01',0,10,5,'LIS','LHR')
;
-- Inserção falha por violação da regra data de chegada > data de partida
-- Para corrigir, temos que apagas a CONSTRAINT existente e adicionar outra que permita igualdade
ALTER TABLE Aviacao.Voo DROP CONSTRAINT ch_partida_chegada;
ALTER TABLE Aviacao.Voo ADD
    CONSTRAINT ch_partida_chegada CHECK (chegadaData >= partidaData)
;
INSERT INTO Aviacao.Voo
    VALUES ('TP211','TAP','08:00','2023-10-01','12:00','2023-10-01',0,10,5,'LIS','LHR')
;
-- Novamente erro, agora porque os Aeroportos não existem
INSERT INTO Aviacao.Aeroporto
    VALUES ('LIS','Aeroporto de Lisboa','Lisboa','PT'),
           ('LHR','Aeroporto de Londres Heathrow','Londres','UK')
;
-- Verificar inserção de aeroportos
SELECT * FROM Aviacao.Aeroporto;


INSERT INTO Aviacao.Voo
    VALUES ('TP211','TAP','08:00','2023-10-01','12:00','2023-10-01',0,10,5,'LIS','LHR')
;
SELECT * FROM Aviacao.Voo;

INSERT INTO Aviacao.Voo
    VALUES ('TP200','TAP','08:00','2023-10-01','12:00','2023-10-01',0,10,5,'LIS','LIS')
;
-- INSERT falaha por violação da regra de origem e destino diferentes
-- SQL permite desabilitar CONSTRAINTS temporariamente:
ALTER TABLE Aviacao.Voo NOCHECK CONSTRAINT ch_origem_destino;

-- E voltar a activa-las posteriormente:
-- com verificação de qualidade dos dados existentes:
ALTER TABLE Aviacao.Voo WITH CHECK CHECK CONSTRAINT ch_origem_destino;
-- sem verificação de qualidade dos dados existentes:
ALTER TABLE Aviacao.Voo CHECK CONSTRAINT ch_origem_destino;

