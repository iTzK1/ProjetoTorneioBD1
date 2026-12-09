
-- 06_testes_integridade.sql

-- Testes INTENCIONALMENTE INVALIDOS. Todos devem ser rejeitados.


\c torneio_bi3033872

-- T01: duplicidade de chave primaria
-- Regra: id_time e chave primaria de time (o id 1 ja existe)
-- Esperado: rejeicao por violacao de PRIMARY KEY
INSERT INTO time VALUES (1, 'Novo Horizonte FC', 'Birigui', 'SP');
-- Observado:
-- ERRO:  duplicar valor da chave viola a restrição de unicidade "time_pkey"
-- DETALHE:  Chave (id_time)=(1) já existe.

-- T02: duplicidade de valor unico
-- Regra: RN03, o nome da categoria e unico
-- Esperado: rejeicao por violacao de UNIQUE
INSERT INTO categoria VALUES (6, 'Sub-20', 20);
-- Observado:
-- ERRO:  duplicar valor da chave viola a restrição de unicidade "categoria_nome_key"
-- DETALHE:  Chave (nome)=(Sub-20) já existe.

-- T03: referencia a registro inexistente
-- Regra: RN05, o atleta deve pertencer a um time cadastrado (time 99 nao existe)
-- Esperado: rejeicao por violacao de FOREIGN KEY
INSERT INTO pessoa VALUES (21, 'Lucas Prado', '2004-06-10');
INSERT INTO atleta VALUES (21, 99, 5, 'Atacante', 10);
-- Observado:
-- ERRO:  inserção ou atualização em tabela "atleta" viola restrição de chave estrangeira "atleta_id_time_fkey"
-- DETALHE:  Chave (id_time)=(99) não está presente na tabela "time".
-- Restauracao: remover a pessoa auxiliar inserida acima
DELETE FROM pessoa WHERE id_pessoa = 21;

-- T04: ausencia de valor obrigatorio
-- Regra: RN04, a data de nascimento da pessoa e obrigatoria
-- Esperado: rejeicao por violacao de NOT NULL
INSERT INTO pessoa VALUES (22, 'Igor Santana', NULL);
-- Observado:
-- ERRO:  o valor nulo na coluna "data_nascimento" da relação "pessoa" viola a restrição de não-nulo
-- DETALHE:  Registro que falhou contém (22, Igor Santana, null).

-- T05: violacao de CHECK
-- Regra: RN08, uma partida deve ter dois times diferentes
-- Esperado: rejeicao por violacao de CHECK
INSERT INTO partida VALUES (16, 3, 5, 2, 2, '2026-12-20', 'Grupos', NULL, NULL, NULL);
-- Observado:
-- ERRO:  a nova linha da relação "partida" viola a restrição de verificação "partida_check"
-- DETALHE:  Registro que falhou contém (16, 3, 5, 2, 2, 2026-12-20, Grupos, null, null, null).

-- T06: violacao de CHECK criado pelo ALTER TABLE
-- Regra: RN06, o numero da camisa deve estar entre 1 e 99
-- Esperado: rejeicao por violacao de CHECK
UPDATE atleta SET numero_camisa = 120 WHERE id_pessoa = 2;
-- Observado:
-- ERRO:  a nova linha da relação "atleta" viola a restrição de verificação "atleta_numero_camisa_check"
-- DETALHE:  Registro que falhou contém (2, 1, 5, Atacante, 120).

-- T07: exclusao de registro referenciado
-- Regra: RN09, nao se exclui time que possui atletas ou partidas (ON DELETE RESTRICT)
-- Esperado: rejeicao por violacao de FOREIGN KEY
DELETE FROM time WHERE id_time = 1;
-- Observado:
-- ERRO:  update or delete on table "time" violates RESTRICT setting of foreign key constraint "atleta_id_time_fkey" on table "atleta"
-- DETALHE:  Key (id_time)=(1) is referenced from table "atleta".
-- (o PostgreSQL 18 ainda nao traduz esta mensagem para o portugues)
