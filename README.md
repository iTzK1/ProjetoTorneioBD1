# Banco de Dados para Gerenciamento de Torneios de Futebol

Projeto final da disciplina **Banco de Dados I** do curso de Bacharelado em Engenharia de Computação do **IFSP Campus Birigui**.

- **Aluno:** Kauan da Costa Barros (BI3033872)
- **Professor:** Murilo Varges da Silva
- **SGBD:** PostgreSQL 18

## Sobre o projeto

Banco de dados para uma organização regional que realiza torneios anuais de futebol com várias categorias (Sub-17, Sub-20, Profissional). Ele substitui o controle feito em planilhas e centraliza torneios, categorias, times, atletas, técnicos e partidas, permitindo consultar inscrições, jogos pendentes e a classificação de cada fase.

O projeto cobre o levantamento de requisitos, o DER conceitual, o modelo lógico, a criação das tabelas (DDL), a carga e manipulação de dados (DML) e as consultas (DQL).

## Modelo

**DER conceitual** (brModelo 3)

![DER conceitual](diagramas/der_conceitual.png)

**Modelo lógico** (brModelo 3)

![Modelo lógico](diagramas/modelo_logico.png)

### Tabelas

| Tabela | Descrição |
|---|---|
| `torneio` | Edições dos torneios; nome e edição formam uma combinação única |
| `categoria` | Categorias por idade, com idade máxima opcional |
| `time` | Times participantes, com cidade e estado |
| `pessoa` | Dados comuns de atletas e técnicos (nome e data de nascimento) |
| `atleta` | Especialização de pessoa: time, categoria, posição e número da camisa |
| `tecnico` | Especialização de pessoa: licença CBF, CREF e time comandado |
| `partida` | Jogos entre mandante e visitante, com fase, data, estádio e placar |

### Regras de exclusão

- `ON DELETE CASCADE` de `pessoa` para `atleta` e `tecnico`: o cadastro especializado não existe sem a pessoa.
- `ON DELETE SET NULL` em `tecnico.id_time`: o técnico continua cadastrado se o time for removido.
- `ON DELETE RESTRICT` nas demais chaves: impede apagar torneios, categorias ou times que tenham registros dependentes.

## Estrutura do repositório

| Arquivo | Conteúdo |
|---|---|
| `01_estrutura.sql` | Cria o banco `torneio_bi3033872`, as tabelas e as restrições |
| `02_alteracoes.sql` | Alterações estruturais com `ALTER TABLE` |
| `03_dados.sql` | Carga inicial de dados fictícios |
| `04_consultas.sql` | Consultas Q01 a Q12 comentadas |
| `05_manipulacao.sql` | `UPDATE` e `DELETE` com consultas de conferência |
| `06_testes_integridade.sql` | Testes intencionalmente inválidos (todos devem gerar erro) |
| `99_limpeza.sql` | Script destrutivo e opcional que remove as tabelas |
| `diagramas/` | DER conceitual e modelo lógico (`.brM3` editável e `.png`) |
| `prints/` | Capturas do psql executando as consultas Q01 a Q12 |
| `relatorio.pdf` | Relatório completo em formato ABNT |
| `LEIA-ME.txt` | Instruções de execução |

## Como executar

Abra o psql na pasta do projeto:

```
psql -U postgres
```

Execute os scripts nesta ordem:

```
\i 01_estrutura.sql
\i 02_alteracoes.sql
\i 03_dados.sql
\i 04_consultas.sql
\i 05_manipulacao.sql
```

O `01_estrutura.sql` apaga e recria o banco, então para reiniciar o projeto basta executar 01, 02 e 03 novamente.

As consultas do `04` e os testes do `06` partem da carga inicial. Rode-os antes do `05`, que altera placares, datas e exclui alguns registros.

> Use `\i` para executar os arquivos em vez de copiar e colar o conteúdo no terminal, assim os acentos são lidos corretamente.

## Consultas

| Código | Pergunta | Recursos |
|---|---|---|
| Q01 | Quais pessoas nasceram entre 2006 e 2009? | comparação e `AND` |
| Q02 | Quais times têm "atlético" no nome ou são de fora de SP? | `ILIKE` e `OR` |
| Q03 | Quais partidas da fase de grupos foram em outubro de 2026? | `BETWEEN` |
| Q04 | Quais partidas ainda não foram disputadas? | `IS NULL` |
| Q05 | Quais são as três partidas com mais gols? | `ORDER BY` e `LIMIT` |
| Q06 | Qual técnico comanda cada time? | `INNER JOIN` com três tabelas |
| Q07 | Quais atletas estão inscritos em cada time e categoria? | `INNER JOIN` com quatro tabelas |
| Q08 | Quais times estão sem técnico? | `LEFT JOIN` |
| Q09 | Quantos atletas há em cada categoria? | `COUNT`, `MAX` e `GROUP BY` |
| Q10 | Partidas, gols e média de gols por categoria | `COUNT`, `SUM`, `AVG` e `GROUP BY` |
| Q11 | Quais times têm pelo menos três atletas? | `GROUP BY` e `HAVING` |
| Q12 | Classificação da fase de grupos | subconsulta, `UNION ALL` e `CASE` |

Exemplo, a classificação da fase de grupos (Q12):

![Consulta Q12](prints/q12.png)

Os prints de todas as consultas estão na pasta [`prints/`](prints/) e o detalhamento completo está no [relatório](relatorio.pdf).
