
-- 04_consultas.sql
-- Estado de referencia: executar logo apos 01, 02 e 03 (carga inicial),
-- antes do 05_manipulacao.sql

\c torneio_bi3033872

-- Q01: Quais pessoas nasceram entre 2006 e 2009, idade das categorias de base?
-- (comparacao e AND)
SELECT id_pessoa, nome, data_nascimento
FROM pessoa
WHERE data_nascimento >= '2006-01-01' AND
      data_nascimento < '2010-01-01'
ORDER BY data_nascimento;

-- Q02: Quais times possuem "atlético" no nome ou sao de fora de Sao Paulo?
-- (ILIKE e OR)
SELECT nome, cidade, estado
FROM time
WHERE nome ILIKE '%atlético%' OR
      estado <> 'SP';

-- Q03: Quais partidas da fase de grupos foram marcadas em outubro de 2026?
-- (BETWEEN e AND)
SELECT id_partida, data_partida, id_mandante, id_visitante
FROM partida
WHERE data_partida BETWEEN '2026-10-01' AND '2026-10-31' AND
      fase = 'Grupos'
ORDER BY data_partida;

-- Q04: Quais partidas ainda nao foram disputadas? (P2)
-- (IS NULL)
SELECT id_partida, data_partida, fase, id_mandante, id_visitante
FROM partida
WHERE gols_mandante IS NULL;

-- Q05: Quais sao as 3 partidas com mais gols? (P6)
-- (ORDER BY e LIMIT)
SELECT id_partida, data_partida, gols_mandante, gols_visitante,
       gols_mandante + gols_visitante AS total_gols
FROM partida
WHERE gols_mandante IS NOT NULL
ORDER BY total_gols DESC, data_partida
LIMIT 3;

-- Q06: Qual tecnico comanda cada time e qual a sua licenca?
-- (INNER JOIN com tres tabelas)
SELECT T.nome AS time, P.nome AS tecnico, TC.licenca_cbf
FROM pessoa AS P
     INNER JOIN tecnico AS TC ON P.id_pessoa = TC.id_pessoa
     INNER JOIN time AS T ON TC.id_time = T.id_time
ORDER BY T.nome;

-- Q07: Quais atletas estao inscritos em cada time e em qual categoria? (P1)
-- (INNER JOIN com quatro tabelas)
SELECT T.nome AS time, C.nome AS categoria, P.nome AS atleta,
       A.posicao, A.numero_camisa
FROM atleta AS A
     INNER JOIN pessoa AS P ON A.id_pessoa = P.id_pessoa
     INNER JOIN time AS T ON A.id_time = T.id_time
     INNER JOIN categoria AS C ON A.id_categoria = C.id_categoria
ORDER BY T.nome, C.nome, A.numero_camisa;

-- Q08: Quais times estao sem tecnico cadastrado? (P4)
-- (LEFT JOIN mostrando times sem correspondencia)
SELECT T.nome AS time, P.nome AS tecnico
FROM time AS T
     LEFT JOIN tecnico AS TC ON T.id_time = TC.id_time
     LEFT JOIN pessoa AS P ON TC.id_pessoa = P.id_pessoa
ORDER BY T.id_time;

-- Q09: Quantos atletas ha em cada categoria e qual a data de nascimento do mais novo?
-- (COUNT, MAX e GROUP BY)
SELECT C.nome AS categoria, COUNT(*) AS qtd_atletas,
       MAX(P.data_nascimento) AS nasc_mais_novo
FROM atleta AS A
     INNER JOIN categoria AS C ON A.id_categoria = C.id_categoria
     INNER JOIN pessoa AS P ON A.id_pessoa = P.id_pessoa
GROUP BY C.id_categoria, C.nome
ORDER BY C.id_categoria;

-- Q10: Quantas partidas foram disputadas, quantos gols saíram e qual a media
-- de gols por partida em cada categoria?
-- (COUNT, SUM, AVG e GROUP BY)
SELECT C.nome AS categoria, COUNT(*) AS partidas_disputadas,
       SUM(PA.gols_mandante + PA.gols_visitante) AS total_gols,
       ROUND(AVG(PA.gols_mandante + PA.gols_visitante), 2) AS media_gols
FROM partida AS PA
     INNER JOIN categoria AS C ON PA.id_categoria = C.id_categoria
WHERE PA.gols_mandante IS NOT NULL
GROUP BY C.id_categoria, C.nome
ORDER BY C.id_categoria;

-- Q11: Quais times possuem pelo menos 3 atletas inscritos? (P5)
-- (GROUP BY e HAVING)
SELECT T.nome AS time, COUNT(*) AS qtd_atletas
FROM time AS T
     INNER JOIN atleta AS A ON T.id_time = A.id_time
GROUP BY T.id_time, T.nome
HAVING COUNT(*) >= 3
ORDER BY qtd_atletas DESC;

-- Q12: Qual a classificacao da fase de grupos da categoria Profissional
-- na 3a edicao da Copa Noroeste Paulista? (P3)
-- Vitoria vale 3 pontos e empate 1. A subconsulta junta os jogos como
-- mandante e como visitante para somar os pontos de cada time.
SELECT T.nome AS time, COUNT(*) AS jogos, SUM(R.pontos) AS pontos,
       SUM(R.gols_pro) AS gols_pro, SUM(R.gols_contra) AS gols_contra,
       SUM(R.gols_pro) - SUM(R.gols_contra) AS saldo
FROM (
        SELECT id_mandante AS id_time, gols_mandante AS gols_pro,
               gols_visitante AS gols_contra,
               CASE WHEN gols_mandante > gols_visitante THEN 3
                    WHEN gols_mandante = gols_visitante THEN 1
                    ELSE 0 END AS pontos
        FROM partida
        WHERE id_torneio = 3 AND id_categoria = 5 AND fase = 'Grupos'
              AND gols_mandante IS NOT NULL
        UNION ALL
        SELECT id_visitante, gols_visitante, gols_mandante,
               CASE WHEN gols_visitante > gols_mandante THEN 3
                    WHEN gols_visitante = gols_mandante THEN 1
                    ELSE 0 END
        FROM partida
        WHERE id_torneio = 3 AND id_categoria = 5 AND fase = 'Grupos'
              AND gols_mandante IS NOT NULL
     ) AS R
     INNER JOIN time AS T ON R.id_time = T.id_time
GROUP BY T.id_time, T.nome
ORDER BY pontos DESC, saldo DESC;
