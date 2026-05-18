# ============================================================
# FarmTech Solutions - Fase 3 Cap 1
# Script Python para importar dados CSV para o Oracle Database
# Vinicius Anjos - RM572814
# ============================================================
# Requisitos:
#   pip install oracledb pandas
#
# Conexão Oracle FIAP:
#   Host: oracle.fiap.com.br | Porta: 1521 | SID: ORCL
#   Usuário: RM572814 | Senha: DDMMYY da data de nascimento
# ============================================================

import oracledb
import pandas as pd
import os

DB_HOST = "oracle.fiap.com.br"
DB_PORT = 1521
DB_SID  = "ORCL"
DB_USER = "RM572814"
DB_PASS = "090300"  # DDMMYY

CSV_PATH = os.path.join(os.path.dirname(__file__), "..", "dados", "sensores_fase2.csv")


def conectar():
    dsn = oracledb.makedsn(DB_HOST, DB_PORT, sid=DB_SID)
    conn = oracledb.connect(user=DB_USER, password=DB_PASS, dsn=dsn)
    print(f"[OK] Conectado como {DB_USER}")
    return conn


def criar_tabela(cursor):
    cursor.execute("SELECT COUNT(*) FROM USER_TABLES WHERE TABLE_NAME = 'SENSORES_FARMTECH'")
    if cursor.fetchone()[0]:
        print("[INFO] Tabela já existe.")
        return
    cursor.execute("""
        CREATE TABLE SENSORES_FARMTECH (
            ID                NUMBER(5)      PRIMARY KEY,
            TIMESTAMP_LEITURA TIMESTAMP      NOT NULL,
            NITROGENIO        NUMBER(1)      NOT NULL,
            FOSFORO           NUMBER(1)      NOT NULL,
            POTASSIO          NUMBER(1)      NOT NULL,
            PH_SOLO           NUMBER(4,2)    NOT NULL,
            UMIDADE_SOLO      NUMBER(5,2)    NOT NULL,
            TEMPERATURA       NUMBER(5,2)    NOT NULL,
            CHUVA_PREVISTA_MM NUMBER(6,2)    DEFAULT 0,
            IRRIGACAO_ATIVA   NUMBER(1)      NOT NULL,
            MOTIVO_IRRIGACAO  VARCHAR2(200)
        )
    """)
    print("[OK] Tabela SENSORES_FARMTECH criada.")


def importar(cursor, conn):
    df = pd.read_csv(CSV_PATH, parse_dates=["timestamp"])
    print(f"[INFO] {len(df)} registros no CSV.")
    sql = """
        INSERT INTO SENSORES_FARMTECH
            (ID, TIMESTAMP_LEITURA, NITROGENIO, FOSFORO, POTASSIO,
             PH_SOLO, UMIDADE_SOLO, TEMPERATURA, CHUVA_PREVISTA_MM,
             IRRIGACAO_ATIVA, MOTIVO_IRRIGACAO)
        VALUES (:1,:2,:3,:4,:5,:6,:7,:8,:9,:10,:11)
    """
    rows = [
        (int(r.id), r.timestamp, int(r.nitrogenio), int(r.fosforo), int(r.potassio),
         float(r.ph_solo), float(r.umidade_solo), float(r.temperatura),
         float(r.chuva_prevista_mm), int(r.irrigacao_ativa), str(r.motivo_irrigacao))
        for _, r in df.iterrows()
    ]
    cursor.executemany(sql, rows)
    conn.commit()
    print(f"[OK] {len(rows)} registros inseridos.")


def verificar(cursor):
    cursor.execute("SELECT * FROM SENSORES_FARMTECH ORDER BY ID")
    rows = cursor.fetchall()
    cols = [d[0] for d in cursor.description]
    print("\nSELECT * FROM SENSORES_FARMTECH")
    print(" | ".join(cols))
    print("-" * 80)
    for row in rows:
        print(" | ".join(str(v) for v in row))
    print(f"\nTotal: {len(rows)} registros.")


if __name__ == "__main__":
    conn = None
    try:
        conn = conectar()
        cur = conn.cursor()
        criar_tabela(cur)
        importar(cur, conn)
        verificar(cur)
    except Exception as e:
        print(f"[ERRO] {e}")
    finally:
        if conn:
            conn.close()
