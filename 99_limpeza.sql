-- =====================================================================
-- 99_limpeza.sql

-- SCRIPT DESTRUTIVO
-- Execucao OPCIONAL, somente no ambiente de testes.
-- Nao faz parte da execucao normal do projeto.
-- =====================================================================

\c torneio_bi3033872


DROP TABLE IF EXISTS partida;
DROP TABLE IF EXISTS tecnico;
DROP TABLE IF EXISTS atleta;
DROP TABLE IF EXISTS pessoa;
DROP TABLE IF EXISTS time;
DROP TABLE IF EXISTS categoria;
DROP TABLE IF EXISTS torneio;

-- Opcional: remover tambem o banco
-- \c postgres
-- DROP DATABASE IF EXISTS torneio_bi3033872;
