# Sistema de Reservas de Viagens — Banco de Dados Relacional (SQL)

Projeto prático desenvolvido durante o curso de **Introdução a Bancos de Dados Relacionais** da [DIO (Digital Innovation One)](https://dio.me), aplicando conceitos fundamentais de modelagem de dados, integridade referencial e consultas em SQL.

## Objetivo
Estruturar um banco de dados relacional simples e funcional para gerenciar usuários, destinos turísticos e reservas de viagens, validando os relacionamentos por meio de inserção de dados e consultas analíticas.

## Estrutura do Banco de Dados
O projeto é composto por três tabelas principais conectadas por chaves primárias (`PRIMARY KEY`) e estrangeiras (`FOREIGN KEY`):

* **`usuarios`**: Armazena os dados cadastrais e de endereço dos clientes (`id`, `nome`, `email`, `data_nascimento`, `pais`, `estado`, `cidade`, `bairro`, `rua`, `numero`).
* **`destino`**: Cadastro dos pacotes e locais turísticos disponíveis (`id`, `nome`, `descricao`).
* **`reservas`**: Tabela associativa que registra as viagens agendadas, vinculando usuários e destinos (`id`, `id_usuario`, `id_destino`, `data`, `status`).

## Conceitos e Comandos Praticados
* **DDL (Data Definition Language):** Criação de tabelas (`CREATE TABLE`), definição de tipos de dados, restrições (`NOT NULL`, `UNIQUE`, `DEFAULT`) e relacionamentos (`PRIMARY KEY`, `FOREIGN KEY`).
* **DML (Data Manipulation Language):** População das tabelas com 20 registros fictícios utilizando `INSERT INTO`.
* **DQL (Data Query Language):**
  * Consultas simples com `SELECT`.
  * Junção de tabelas relacionadas utilizando `INNER JOIN`.
  * Filtragem de registros específicos e por status com `WHERE`.

## Como Executar
1. Baixe o arquivo `viagens.sql` deste repositório.
2. Execute o script em qualquer SGBD relacional (SQLite, MySQL, PostgreSQL) ou via terminal no SQLite:
   ```bash
   sqlite3 viagens.db < viagens.sql
   ```
