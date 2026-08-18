/*
====================================================================
 DataCityBI - Criação das Tabelas
====================================================================
 Modelo dimensional simples: uma tabela fato (Cidadaos) e cinco
 tabelas de dimensão (dim_Cidade, dim_CorCabelo, dim_CorOlhos,
 dim_CorPele, dim_Escolaridade).

 Ordem de execução: as dimensões são criadas primeiro, pois a
 tabela Cidadaos referencia todas elas através de chaves
 estrangeiras.
====================================================================
*/

USE [DataCityBI]
GO

-- ====================================================================
-- 1. dim_Cidade
-- ====================================================================
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE TABLE [dbo].[dim_Cidade](
	[id_cidade] [int] IDENTITY(1,1) NOT NULL,
	[cidade] [varchar](100) NOT NULL,
	[uf] [char](2) NOT NULL,
PRIMARY KEY CLUSTERED
(
	[id_cidade] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY],
 CONSTRAINT [UQ_Cidade] UNIQUE NONCLUSTERED
(
	[cidade] ASC,
	[uf] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO

-- ====================================================================
-- 2. dim_CorCabelo
-- ====================================================================
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE TABLE [dbo].[dim_CorCabelo](
	[id_cor_cabelo] [int] IDENTITY(1,1) NOT NULL,
	[cor] [varchar](30) NOT NULL,
PRIMARY KEY CLUSTERED
(
	[id_cor_cabelo] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY],
UNIQUE NONCLUSTERED
(
	[cor] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO

-- ====================================================================
-- 3. dim_CorOlhos
-- ====================================================================
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE TABLE [dbo].[dim_CorOlhos](
	[id_cor_olhos] [int] IDENTITY(1,1) NOT NULL,
	[cor] [varchar](30) NOT NULL,
PRIMARY KEY CLUSTERED
(
	[id_cor_olhos] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY],
UNIQUE NONCLUSTERED
(
	[cor] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO

-- ====================================================================
-- 4. dim_CorPele
-- ====================================================================
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE TABLE [dbo].[dim_CorPele](
	[id_cor_pele] [int] IDENTITY(1,1) NOT NULL,
	[cor] [varchar](30) NOT NULL,
PRIMARY KEY CLUSTERED
(
	[id_cor_pele] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY],
UNIQUE NONCLUSTERED
(
	[cor] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO

-- ====================================================================
-- 5. dim_Escolaridade
-- ====================================================================
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE TABLE [dbo].[dim_Escolaridade](
	[id_escolaridade] [int] IDENTITY(1,1) NOT NULL,
	[nivel] [varchar](50) NOT NULL,
PRIMARY KEY CLUSTERED
(
	[id_escolaridade] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY],
UNIQUE NONCLUSTERED
(
	[nivel] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO

-- ====================================================================
-- 6. Cidadaos (tabela fato - referencia todas as dimensões acima)
-- ====================================================================
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE TABLE [dbo].[Cidadaos](
	[id_cidadao] [int] IDENTITY(1,1) NOT NULL,
	[nome] [varchar](150) NOT NULL,
	[nome_pai] [varchar](150) NULL,
	[nome_mae] [varchar](150) NOT NULL,
	[data_nascimento] [date] NOT NULL,
	[naturalidade] [varchar](100) NOT NULL,
	[cor_cabelo_id] [int] NOT NULL,
	[cor_olhos_id] [int] NOT NULL,
	[cor_pele_id] [int] NOT NULL,
	[altura_cm] [smallint] NOT NULL,
	[escolaridade_id] [int] NOT NULL,
	[endereco] [varchar](200) NOT NULL,
	[cidade_id] [int] NOT NULL,
	[cep] [char](8) NOT NULL,
	[telefone] [varchar](20) NULL,
	[data_cadastro] [datetime] NOT NULL,
PRIMARY KEY CLUSTERED
(
	[id_cidadao] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO

ALTER TABLE [dbo].[Cidadaos] ADD  DEFAULT (getdate()) FOR [data_cadastro]
GO

ALTER TABLE [dbo].[Cidadaos]  WITH CHECK ADD  CONSTRAINT [FK_Cidade] FOREIGN KEY([cidade_id])
REFERENCES [dbo].[dim_Cidade] ([id_cidade])
GO
ALTER TABLE [dbo].[Cidadaos] CHECK CONSTRAINT [FK_Cidade]
GO

ALTER TABLE [dbo].[Cidadaos]  WITH CHECK ADD  CONSTRAINT [FK_CorCabelo] FOREIGN KEY([cor_cabelo_id])
REFERENCES [dbo].[dim_CorCabelo] ([id_cor_cabelo])
GO
ALTER TABLE [dbo].[Cidadaos] CHECK CONSTRAINT [FK_CorCabelo]
GO

ALTER TABLE [dbo].[Cidadaos]  WITH CHECK ADD  CONSTRAINT [FK_CorOlhos] FOREIGN KEY([cor_olhos_id])
REFERENCES [dbo].[dim_CorOlhos] ([id_cor_olhos])
GO
ALTER TABLE [dbo].[Cidadaos] CHECK CONSTRAINT [FK_CorOlhos]
GO

ALTER TABLE [dbo].[Cidadaos]  WITH CHECK ADD  CONSTRAINT [FK_CorPele] FOREIGN KEY([cor_pele_id])
REFERENCES [dbo].[dim_CorPele] ([id_cor_pele])
GO
ALTER TABLE [dbo].[Cidadaos] CHECK CONSTRAINT [FK_CorPele]
GO

ALTER TABLE [dbo].[Cidadaos]  WITH CHECK ADD  CONSTRAINT [FK_Escolaridade] FOREIGN KEY([escolaridade_id])
REFERENCES [dbo].[dim_Escolaridade] ([id_escolaridade])
GO
ALTER TABLE [dbo].[Cidadaos] CHECK CONSTRAINT [FK_Escolaridade]
GO
