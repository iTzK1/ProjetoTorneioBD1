
-- 05_manipulacao.sql

-- Atualizacoes e exclusoes com consultas de conferencia antes e depois.


\c torneio_bi3033872

-- ---------------------------------------------------------------------
-- UPD01 (alteracao individual): corrigir o placar da partida 6,
-- registrado errado como 2 x 2. O resultado correto foi 2 x 3.
-- ---------------------------------------------------------------------
SELECT id_partida, gols_mandante, gols_visitante FROM partida WHERE id_partida = 6;

UPDATE partida
SET gols_visitante = 3
WHERE id_partida = 6;

SELECT id_partida, gols_mandante, gols_visitante FROM partida WHERE id_partida = 6;

-- ---------------------------------------------------------------------
-- UPD02 (varios registros por condicao): as partidas do Atlético Vale Azul
-- como mandante sem estadio informado passam a ter o estadio do clube.
-- ---------------------------------------------------------------------
SELECT id_partida, id_mandante, estadio FROM partida WHERE id_mandante = 1;

UPDATE partida
SET estadio = 'Estádio Municipal Vale Azul'
WHERE id_mandante = 1 AND estadio IS NULL;

SELECT id_partida, id_mandante, estadio FROM partida WHERE id_mandante = 1;

-- ---------------------------------------------------------------------
-- UPD03 (expressao com calculo): as partidas ainda nao disputadas foram
-- adiadas em 7 dias.
-- ---------------------------------------------------------------------
SELECT id_partida, data_partida FROM partida WHERE gols_mandante IS NULL;

UPDATE partida
SET data_partida = data_partida + 7
WHERE gols_mandante IS NULL;

SELECT id_partida, data_partida FROM partida WHERE gols_mandante IS NULL;

-- ---------------------------------------------------------------------
-- DEL01 (por chave primaria): a partida 15 da Taça Cidade de Birigui
-- foi cancelada pela organizacao.
-- ---------------------------------------------------------------------
SELECT * FROM partida WHERE id_partida = 15;

DELETE FROM partida
WHERE id_partida = 15;

SELECT * FROM partida WHERE id_partida = 15;

-- ---------------------------------------------------------------------
-- DEL02 (por condicao com IS NULL): remover o cadastro de tecnico de
-- quem nao esta vinculado a nenhum time. A pessoa continua cadastrada.
-- ---------------------------------------------------------------------
SELECT * FROM tecnico WHERE id_time IS NULL;

DELETE FROM tecnico
WHERE id_time IS NULL;

SELECT * FROM tecnico WHERE id_time IS NULL;
SELECT * FROM pessoa WHERE id_pessoa = 20;

-- ---------------------------------------------------------------------
-- DEL03 (tratamento de dependencia): o atleta Bernardo Siqueira (pessoa 15)
-- pediu a exclusao do cadastro. A FK atleta -> pessoa usa ON DELETE CASCADE,
-- entao a inscricao do atleta e removida junto com a pessoa.
-- ---------------------------------------------------------------------
SELECT * FROM pessoa WHERE id_pessoa = 15;
SELECT * FROM atleta WHERE id_pessoa = 15;

DELETE FROM pessoa
WHERE id_pessoa = 15;

SELECT * FROM pessoa WHERE id_pessoa = 15;
SELECT * FROM atleta WHERE id_pessoa = 15;
