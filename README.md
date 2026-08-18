# DataCityBI

Pipeline de dados ponta a ponta simulando um sistema de atendimento ao cidadão em uma cidade fictícia — do banco de dados relacional até um dashboard analítico interativo.

![Dashboard Preview](imagens/DataCityBI%20Image.jpg)

## 📋 Sobre o projeto

O **DataCityBI** foi criado para demonstrar, na prática, um fluxo completo de trabalho em Business Intelligence: modelagem de dados, geração de massa de dados sintética, consolidação analítica e visualização.

Os dados são **100% fictícios**, gerados artificialmente — não há qualquer vínculo com sistemas reais de atendimento público.

## 🏗️ Arquitetura

```
SQL Server (modelo dimensional)
        ↓
Python + Faker (geração de dados sintéticos)
        ↓
View consolidada (achatada)
        ↓
Power BI (modelo + dashboard)
```

### Modelo de dados

O banco segue um modelo dimensional simples, com uma tabela fato e cinco tabelas de dimensão:

| Tabela | Tipo | Descrição |
|---|---|---|
| `Cidadaos` | Fato | Registro de cada cidadão atendido |
| `dim_Cidade` | Dimensão | Cidade e UF |
| `dim_CorCabelo` | Dimensão | Cor de cabelo |
| `dim_CorOlhos` | Dimensão | Cor dos olhos |
| `dim_CorPele` | Dimensão | Cor da pele |
| `dim_Escolaridade` | Dimensão | Nível de escolaridade |

Uma **view consolidada** (`vw_Cidadaos_Completo`) junta a tabela fato com todas as dimensões, resolvendo os IDs em descrições legíveis — facilitando o consumo tanto pelo Python quanto pelo Power BI.

## 🛠️ Tecnologias utilizadas

- **SQL Server** — banco de dados relacional e modelagem dimensional
- **Python** (Faker, pyodbc) — geração de dados sintéticos realistas
- **Power BI** — modelagem, medidas DAX e dashboard interativo
- **DAX** — colunas calculadas para ordenação customizada (ex: faixa etária)

## 📊 O dashboard

O painel apresenta um perfil demográfico dos cidadãos atendidos, com:

- **KPIs em destaque**: total de cidadãos e idade média
- **Distribuição por nível de escolaridade** (gráfico de barras)
- **Distribuição por [AJUSTAR: atributo correto]** (gráfico de pizza)
- Identidade visual customizada (tema de cores, cards com bordas e sombra)

## ⚙️ Pré-requisitos

- SQL Server (2019+) com uma instância acessível
- Driver ODBC para SQL Server instalado
- Python 3.x
- Power BI Desktop

## 🚀 Como reproduzir

### 1. Criar o banco de dados

Execute os scripts na pasta `sql/`, na ordem:

```bash
sql/01_criar_tabelas.sql   # cria as 6 tabelas (5 dimensões + fato)
sql/02_criar_view.sql      # cria a view consolidada
```

> As tabelas de dimensão (`dim_*`) precisam estar populadas manualmente com os valores possíveis (ex: níveis de escolaridade, cores) antes de gerar os dados de cidadãos.

### 2. Gerar os dados sintéticos

Instale as dependências:

```bash
pip install faker pyodbc
```

Ajuste a string de conexão em `python/gerar_dados_sinteticos.py` (servidor e nome do banco) e execute:

```bash
python python/gerar_dados_sinteticos.py
```

Isso gera 200 cidadãos fictícios e insere no banco.

### 3. Abrir o dashboard

Abra `power bi/DataCityBI.pbix` no Power BI Desktop, aponte a conexão para o seu SQL Server local e atualize os dados.

## 📁 Estrutura do repositório

```
DataCityBI/
├── sql/
│   ├── 01_criar_tabelas.sql
│   └── 02_criar_view.sql
├── python/
│   └── gerar_dados_sinteticos.py
├── power bi/
│   └── DataCityBI.pbix
├── imagens/
│   └── DataCityBI Image.jpg
└── README.md
```

## 👤 Autor

**José Mateus Ventura do Nascimento**

Projeto desenvolvido como parte da transição de carreira para Análise de Dados / Business Intelligence.

- Mateus Nascimento(<img width="1634" height="709" alt="image" src="https://github.com/user-attachments/assets/4ee1b55d-d7f8-4230-bc25-ec3944bf615d" />
)
  

---

*Este é um projeto de portfólio com dados 100% sintéticos, sem qualquer vínculo com sistemas reais de atendimento ao cidadão.*
