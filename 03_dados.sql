
-- 03_dados.sql
-- Carga inicial de dados ficticios

\c torneio_bi3033872

INSERT INTO torneio VALUES
(1, 'Copa Noroeste Paulista', 1),
(2, 'Copa Noroeste Paulista', 2),
(3, 'Copa Noroeste Paulista', 3),
(4, 'Taça Cidade de Birigui', 1),
(5, 'Taça Cidade de Birigui', 2);

INSERT INTO categoria VALUES
(1, 'Sub-13', 13),
(2, 'Sub-15', 15),
(3, 'Sub-17', 17),
(4, 'Sub-20', 20),
(5, 'Profissional', NULL);

INSERT INTO time VALUES
(1, 'Atlético Vale Azul', 'Birigui', 'SP'),
(2, 'Esporte Clube Serra Verde', 'Araçatuba', 'SP'),
(3, 'Sociedade Esportiva Lago Norte', 'Penápolis', 'SP'),
(4, 'Grêmio Recreativo Horizonte', 'Três Lagoas', 'MS'),
(5, 'Associação Atlética Pedra Branca', 'Andradina', 'SP'),
(6, 'Clube Atlético Estrela do Oeste', 'Presidente Prudente', 'SP'),
(7, 'Real Campos Gerais Futebol', 'Londrina', 'PR');

INSERT INTO pessoa VALUES
(1,  'Rafael Nogueira',      '2004-02-14'),
(2,  'Thiago Moreira',       '2000-09-03'),
(3,  'Matheus Ribeiro',      '1998-12-21'),
(4,  'Gustavo Carvalho',     '2002-05-30'),
(5,  'Leonardo Pires',       '2001-07-11'),
(6,  'Vinícius Teixeira',    '2007-03-08'),
(7,  'Eduardo Barbosa',      '2006-10-19'),
(8,  'Caio Fernandes',       '2008-01-25'),
(9,  'Pedro Henrique Lopes', '2007-06-02'),
(10, 'André Batista',        '2009-04-17'),
(11, 'Samuel Duarte',        '2010-08-09'),
(12, 'Otávio Rezende',       '2009-11-28'),
(13, 'Daniel Antunes',       '2003-03-03'),
(14, 'Arthur Medeiros',      '2007-09-14'),
(15, 'Bernardo Siqueira',    '2005-05-05'),
(16, 'Roberto Campos',       '1975-06-20'),
(17, 'Marcos Vieira',        '1980-01-12'),
(18, 'Sérgio Paiva',         '1968-11-30'),
(19, 'Fernando Assis',       '1983-04-07'),
(20, 'Cláudio Prado',        '1979-08-25');

-- id_pessoa, id_time, id_categoria, posicao, numero_camisa
INSERT INTO atleta VALUES
(1,  1, 5, 'Goleiro',    1),
(2,  1, 5, 'Atacante',   9),
(15, 1, 5, 'Lateral',    6),
(3,  2, 5, 'Zagueiro',   4),
(4,  2, 5, 'Meio-campo', 8),
(5,  3, 5, 'Atacante',   11),
(13, 4, 5, 'Lateral',    2),
(6,  1, 4, 'Meio-campo', 10),
(9,  1, 4, 'Zagueiro',   3),
(7,  2, 4, 'Goleiro',    1),
(8,  3, 4, 'Atacante',   9),
(14, 5, 4, 'Atacante',   7),
(10, 5, 3, 'Goleiro',    1),
(11, 5, 3, 'Atacante',   9),
(12, 6, 3, 'Meio-campo', 5);

INSERT INTO tecnico VALUES
(16, 'PRO', '012345-G/SP', 1),
(17, 'A',   NULL,          2),
(18, 'B',   '045678-G/SP', 3),
(19, 'C',   NULL,          4),
(20, 'A',   '078901-G/MS', NULL);

-- id_partida, id_torneio, id_categoria, id_mandante, id_visitante,
-- data_partida, fase, gols_mandante, gols_visitante, estadio
-- Partidas com gols NULL ainda nao foram disputadas
INSERT INTO partida VALUES
(1,  3, 5, 1, 2, '2026-10-03', 'Grupos',       2,    1,    NULL),
(2,  3, 5, 3, 4, '2026-10-04', 'Grupos',       0,    0,    'Estádio Lago Norte'),
(3,  3, 5, 2, 3, '2026-10-10', 'Grupos',       3,    2,    'Arena Serra Verde'),
(4,  3, 5, 4, 1, '2026-10-11', 'Grupos',       1,    1,    'Estádio Horizonte'),
(5,  3, 5, 1, 3, '2026-10-17', 'Grupos',       4,    0,    NULL),
(6,  3, 5, 4, 2, '2026-10-18', 'Grupos',       2,    2,    'Estádio Horizonte'),
(7,  3, 4, 1, 2, '2026-10-24', 'Grupos',       1,    0,    NULL),
(8,  3, 4, 3, 5, '2026-10-25', 'Grupos',       2,    3,    'Estádio Lago Norte'),
(9,  3, 4, 5, 1, '2026-10-31', 'Grupos',       0,    2,    'Estádio Pedra Branca'),
(10, 3, 5, 1, 2, '2026-11-21', 'Eliminatória', 3,    1,    NULL),
(11, 3, 5, 1, 4, '2026-12-12', 'Eliminatória', NULL, NULL, NULL),
(12, 3, 4, 1, 5, '2026-12-13', 'Eliminatória', NULL, NULL, NULL),
(13, 2, 5, 2, 1, '2025-10-05', 'Grupos',       1,    2,    'Arena Serra Verde'),
(14, 2, 5, 3, 2, '2025-10-12', 'Eliminatória', 0,    1,    'Estádio Lago Norte'),
(15, 5, 3, 5, 6, '2026-09-20', 'Grupos',       2,    2,    'Estádio Pedra Branca');
