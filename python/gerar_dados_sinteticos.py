"""
DataCityBI - Gerador de Dados Sintéticos
==========================================
Gera cidadãos fictícios usando a biblioteca Faker e insere no banco
SQL Server (DataCityBI), respeitando as tabelas de dimensão já
cadastradas (dim_CorCabelo, dim_CorOlhos, dim_CorPele, dim_Escolaridade,
dim_Cidade).

Pré-requisitos:
    pip install faker pyodbc

Antes de rodar:
    - As tabelas de dimensão (dim_*) já devem existir e estar populadas
      (ver pasta /sql).
    - Ajuste a string de conexão (SERVER, DATABASE) conforme seu ambiente.
"""

import random
import pyodbc
from faker import Faker
from datetime import date

fake = Faker("pt_BR")

# ---------------------------------------------------------------
# CONFIGURAÇÃO DA CONEXÃO
# ---------------------------------------------------------------
SERVER = r"localhost\SQLEXPRESS"
DATABASE = "DataCityBI"

CONN_STRING = (
    f"DRIVER={{ODBC Driver 17 for SQL Server}};"
    f"SERVER={SERVER};"
    f"DATABASE={DATABASE};"
    f"Trusted_Connection=yes;"
)

QTD_CIDADAOS = 200


def conectar():
    return pyodbc.connect(CONN_STRING)


def carregar_dimensoes(cursor):
    """Carrega os IDs existentes nas tabelas de dimensão."""
    cursor.execute("SELECT id_cor_cabelo FROM dim_CorCabelo")
    cores_cabelo = [row[0] for row in cursor.fetchall()]

    cursor.execute("SELECT id_cor_olhos FROM dim_CorOlhos")
    cores_olhos = [row[0] for row in cursor.fetchall()]

    cursor.execute("SELECT id_cor_pele FROM dim_CorPele")
    cores_pele = [row[0] for row in cursor.fetchall()]

    cursor.execute("SELECT id_escolaridade FROM dim_Escolaridade")
    escolaridades = [row[0] for row in cursor.fetchall()]

    cursor.execute("SELECT id_cidade FROM dim_Cidade")
    cidades = [row[0] for row in cursor.fetchall()]

    return {
        "cor_cabelo": cores_cabelo,
        "cor_olhos": cores_olhos,
        "cor_pele": cores_pele,
        "escolaridade": escolaridades,
        "cidade": cidades,
    }


def gerar_cidadao(dimensoes):
    """Gera um dicionário com os dados de um cidadão fictício."""
    data_nascimento = fake.date_of_birth(minimum_age=18, maximum_age=90)

    return {
        "nome": fake.name(),
        "nome_pai": fake.name_male(),
        "nome_mae": fake.name_female(),
        "data_nascimento": data_nascimento,
        "naturalidade": fake.city(),
        "cor_cabelo_id": random.choice(dimensoes["cor_cabelo"]),
        "cor_olhos_id": random.choice(dimensoes["cor_olhos"]),
        "cor_pele_id": random.choice(dimensoes["cor_pele"]),
        "altura_cm": random.randint(150, 200),
        "escolaridade_id": random.choice(dimensoes["escolaridade"]),
        "endereco": fake.street_address(),
        "cidade_id": random.choice(dimensoes["cidade"]),
        "cep": fake.postcode().replace("-", ""),  # coluna é char(8): sem traço
        "telefone": fake.phone_number()[:20],  # coluna é varchar(20): garante limite
        "data_cadastro": fake.date_time_between(start_date="-2y", end_date="now"),
    }


def inserir_cidadao(cursor, cidadao):
    sql = """
        INSERT INTO Cidadaos (
            nome, nome_pai, nome_mae, data_nascimento, naturalidade,
            cor_cabelo_id, cor_olhos_id, cor_pele_id, altura_cm,
            escolaridade_id, endereco, cidade_id, cep, telefone, data_cadastro
        )
        VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
    """
    cursor.execute(
        sql,
        cidadao["nome"],
        cidadao["nome_pai"],
        cidadao["nome_mae"],
        cidadao["data_nascimento"],
        cidadao["naturalidade"],
        cidadao["cor_cabelo_id"],
        cidadao["cor_olhos_id"],
        cidadao["cor_pele_id"],
        cidadao["altura_cm"],
        cidadao["escolaridade_id"],
        cidadao["endereco"],
        cidadao["cidade_id"],
        cidadao["cep"],
        cidadao["telefone"],
        cidadao["data_cadastro"],
    )


def main():
    print(f"Conectando ao banco {DATABASE}...")
    conn = conectar()
    cursor = conn.cursor()

    print("Carregando tabelas de dimensão...")
    dimensoes = carregar_dimensoes(cursor)

    print(f"Gerando {QTD_CIDADAOS} cidadãos fictícios...")
    for i in range(QTD_CIDADAOS):
        cidadao = gerar_cidadao(dimensoes)
        inserir_cidadao(cursor, cidadao)
        if (i + 1) % 50 == 0:
            print(f"  {i + 1}/{QTD_CIDADAOS} inseridos...")

    conn.commit()
    cursor.close()
    conn.close()
    print("Concluído! Dados sintéticos inseridos com sucesso.")


if __name__ == "__main__":
    main()
