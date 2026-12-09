-- 02_alteracoes.sql
-- Alteracoes estruturais (executar uma unica vez, logo apos o 01)


\c torneio_bi3033872

-- ALT01: adiciona o estadio onde a partida e disputada
ALTER TABLE partida ADD COLUMN estadio VARCHAR(100);

-- ALT02: restringe o numero da camisa ao intervalo usado no futebol
ALTER TABLE atleta ADD CHECK (numero_camisa BETWEEN 1 AND 99);

-- ALT03: amplia o tamanho do nome do time para nomes oficiais longos
ALTER TABLE time ALTER COLUMN nome TYPE VARCHAR(120);
