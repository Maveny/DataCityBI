/*
====================================================================
 DataCityBI - View Consolidada
====================================================================
 View "achatada" (útil pro Python/Power BI ler 1 tabela só).
 Junta a tabela fato Cidadaos com todas as tabelas de dimensão,
 trazendo as descrições (cor, escolaridade, cidade/UF) já
 resolvidas em vez dos IDs de chave estrangeira.

 Pré-requisito: rodar 01_criar_tabelas.sql antes deste script.
====================================================================
*/

USE [DataCityBI]
GO

SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE VIEW [dbo].[vw_Cidadaos_Completo] AS
SELECT
	c.id_cidadao,
	c.nome,
	c.nome_pai,
	c.nome_mae,
	c.data_nascimento,
	DATEDIFF(YEAR, c.data_nascimento, GETDATE()) AS idade,
	c.naturalidade,
	cc.cor AS cor_cabelo,
	co.cor AS cor_olhos,
	cp.cor AS cor_pele,
	c.altura_cm,
	e.nivel AS escolaridade,
	c.endereco,
	ci.cidade,
	ci.uf,
	c.cep,
	c.telefone,
	c.data_cadastro
FROM Cidadaos c
JOIN dim_CorCabelo cc ON c.cor_cabelo_id = cc.id_cor_cabelo
JOIN dim_CorOlhos co ON c.cor_olhos_id = co.id_cor_olhos
JOIN dim_CorPele cp ON c.cor_pele_id = cp.id_cor_pele
JOIN dim_Escolaridade e ON c.escolaridade_id = e.id_escolaridade
JOIN dim_Cidade ci ON c.cidade_id = ci.id_cidade;

GO
