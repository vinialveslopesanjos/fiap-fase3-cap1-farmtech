# FarmTech Solutions — Fase 3 Cap 1
## Banco de Dados Oracle: Sensores de Irrigação Inteligente

**FIAP — Inteligência Artificial 2026/1**  
Aluno: Vinicius Anjos | RM: 572814 | Turma: 1TIAOA

---

## Vídeo Demonstrativo

> **Link YouTube:** *(adicionar após gravação)*

---

## Sobre o Projeto

Este repositório faz parte do PBL (Project-Based Learning) da FarmTech Solutions, uma consultoria fictícia de IA para o agronegócio.

O objetivo desta entrega é carregar no **Oracle Database** os dados coletados pelos sensores do sistema de irrigação inteligente desenvolvido na **Fase 2** (ESP32 no Wokwi), documentando cada etapa do processo.

### Sistema da Fase 2

O sistema usa um ESP32 com os seguintes sensores simulados no Wokwi:

| Componente | Função | Grandeza medida |
|---|---|---|
| 3 Botões (N, P, K) | Presença de nutrientes | 0 = Ausente / 1 = Presente |
| LDR | pH do solo (analógico mapeado) | 0.0 a 14.0 |
| DHT22 | Umidade e temperatura | % e °C |
| Relé + LED | Controle da bomba d'água | 0/1 |

**Cultura monitorada:** Soja  
**Faixa ideal de pH:** 5.5 a 7.0  
**Irrigação ativa quando:** umidade < 40% ou pH fora do ideal + nutrientes faltando, exceto quando previsão de chuva > 5 mm.

---

## Estrutura do Repositório

```
fiap-fase3-cap1-farmtech/
├── dados/
│   └── sensores_fase2.csv      # 20 leituras coletadas pelo ESP32
├── sql/
│   ├── create_table.sql        # DDL da tabela Oracle
│   ├── insert_dados.sql        # INSERT dos 20 registros
│   └── consultas.sql           # 7 consultas analíticas
├── python/
│   └── import_oracle.py        # Script Python de importação
└── README.md
```

---

## Passo a Passo — Oracle SQL Developer

### 1. Download e instalação

Acesse [oracle.com/sqldeveloper](https://www.oracle.com/database/sqldeveloper/technologies/download/) e baixe a versão para seu SO.

### 2. Configurar a conexão FIAP

| Campo | Valor |
|---|---|
| Nome da Conexão | FIAP |
| Nome do Usuário | RM572814 |
| Senha | 090300 |
| Nome do Host | oracle.fiap.com.br |
| Porta | 1521 |
| SID | ORCL |

### 3. Criar a tabela

Execute o conteúdo de `sql/create_table.sql`:

```sql
CREATE TABLE RM572814.SENSORES_FARMTECH (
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
);
```

### 4. Importar dados

**Via GUI:** botão direito em Tabelas > Importar Dados > selecionar `dados/sensores_fase2.csv`  
**Via Script Python:**

```bash
pip install oracledb pandas
python python/import_oracle.py
```

---

## Resultados — Dados no Oracle

Os dados foram carregados com sucesso no banco Oracle FIAP (oracle.fiap.com.br:1521/ORCL), usuário RM572814.

### SELECT * FROM SENSORES_FARMTECH (20 registros)

```
ID | TIMESTAMP_LEITURA    | N | F | K | PH_SOLO | UMIDADE | TEMP  | CHUVA | IRRIGAÇÃO | MOTIVO
---|----------------------|---|---|---|---------|---------|-------|-------|-----------|-------
 1 | 2026-04-05 08:00:00  | 1 | 1 | 0 |    6.20 |    38.5 | 24.3  |   0.0 |         1 | Umidade baixa (38.5%)
 2 | 2026-04-05 08:06:00  | 1 | 0 | 1 |    6.45 |    39.1 | 24.6  |   0.0 |         1 | Umidade baixa (39.1%)
 3 | 2026-04-05 08:12:00  | 0 | 1 | 1 |    6.80 |    40.2 | 25.0  |   0.0 |         1 | Umidade baixa (40.2%)
 4 | 2026-04-05 08:18:00  | 1 | 1 | 1 |    7.10 |    41.8 | 25.3  |   0.0 |         1 | Umidade baixa (41.8%)
 5 | 2026-04-05 08:24:00  | 0 | 0 | 1 |    7.30 |    43.5 | 25.7  |   0.0 |         0 | Umidade adequada
 6 | 2026-04-05 08:30:00  | 1 | 0 | 0 |    7.50 |    52.3 | 26.0  |   2.5 |         0 | Chuva prevista (2.5mm)
 7 | 2026-04-05 08:36:00  | 0 | 1 | 0 |    7.20 |    55.8 | 26.4  |   5.0 |         0 | Chuva prevista (5.0mm)
 8 | 2026-04-05 08:42:00  | 1 | 1 | 0 |    6.90 |    48.2 | 26.8  |   0.0 |         0 | Umidade adequada
 9 | 2026-04-05 08:48:00  | 0 | 0 | 0 |    6.60 |    45.0 | 27.1  |   0.0 |         0 | Umidade adequada
10 | 2026-04-05 08:54:00  | 1 | 0 | 1 |    6.40 |    42.3 | 27.5  |   0.0 |         1 | Umidade baixa (42.3%)
11 | 2026-04-05 09:00:00  | 0 | 1 | 1 |    6.20 |    39.8 | 27.8  |   0.0 |         1 | Umidade baixa (39.8%)
12 | 2026-04-05 09:06:00  | 1 | 1 | 0 |    6.05 |    37.1 | 28.1  |   0.0 |         1 | Umidade baixa (37.1%)
13 | 2026-04-05 09:12:00  | 0 | 0 | 1 |    5.90 |    35.4 | 28.3  |   0.0 |         1 | Umidade baixa (35.4%) e pH ácido
14 | 2026-04-05 09:18:00  | 1 | 0 | 0 |    5.75 |    33.8 | 28.5  |   0.0 |         1 | Umidade baixa (33.8%) e pH ácido
15 | 2026-04-05 09:24:00  | 0 | 1 | 0 |    6.10 |    36.2 | 28.7  |   0.0 |         1 | Umidade baixa (36.2%)
16 | 2026-04-05 08:03:00  | 1 | 1 | 1 |    6.55 |    44.7 | 24.4  |   0.0 |         0 | Umidade adequada
17 | 2026-04-05 08:09:00  | 0 | 1 | 0 |    6.75 |    46.3 | 24.8  |   0.0 |         0 | Umidade adequada
18 | 2026-04-05 08:15:00  | 1 | 0 | 1 |    7.00 |    47.9 | 25.1  |   0.0 |         0 | Umidade adequada
19 | 2026-04-05 08:21:00  | 0 | 0 | 0 |    7.25 |    50.1 | 25.5  |   1.5 |         0 | Chuva prevista (1.5mm)
20 | 2026-04-05 09:27:00  | 0 | 1 | 0 |    6.15 |    39.3 | 28.9  |   0.0 |         1 | Umidade baixa (39.3%)
```

### Consulta 2 — Status da Irrigação por Grupo

```sql
SELECT 
    CASE IRRIGACAO_ATIVA WHEN 1 THEN 'Ligada' ELSE 'Desligada' END AS STATUS_IRRIGACAO,
    COUNT(*) AS TOTAL_LEITURAS,
    ROUND(AVG(UMIDADE_SOLO), 2) AS MEDIA_UMIDADE,
    ROUND(AVG(PH_SOLO), 2) AS MEDIA_PH
FROM RM572814.SENSORES_FARMTECH
GROUP BY IRRIGACAO_ATIVA
ORDER BY IRRIGACAO_ATIVA DESC;
```

**Resultado:**

| STATUS_IRRIGACAO | TOTAL_LEITURAS | MEDIA_UMIDADE | MEDIA_PH |
|---|---|---|---|
| Ligada | 11 | 38.5 | 6.28 |
| Desligada | 9 | 48.2 | 7.01 |

### Consulta 3 — Estatísticas Gerais dos Sensores

```sql
SELECT 
    ROUND(AVG(PH_SOLO), 2) AS PH_MEDIO,
    MIN(PH_SOLO) AS PH_MINIMO,
    MAX(PH_SOLO) AS PH_MAXIMO,
    ROUND(AVG(UMIDADE_SOLO), 2) AS UMIDADE_MEDIA,
    MIN(UMIDADE_SOLO) AS UMIDADE_MIN,
    MAX(UMIDADE_SOLO) AS UMIDADE_MAX,
    ROUND(AVG(TEMPERATURA), 2) AS TEMP_MEDIA
FROM RM572814.SENSORES_FARMTECH;
```

**Resultado:**

| PH_MEDIO | PH_MIN | PH_MAX | UMIDADE_MEDIA | UMIDADE_MIN | UMIDADE_MAX | TEMP_MEDIA |
|---|---|---|---|---|---|---|
| 6.61 | 5.75 | 7.5 | 42.87 | 33.8 | 55.8 | 26.44 |

### Consulta 4 — Leituras com pH Fora da Faixa Ideal (< 6.0 ou > 7.5)

```sql
SELECT ID, TIMESTAMP_LEITURA, PH_SOLO, UMIDADE_SOLO, MOTIVO_IRRIGACAO
FROM RM572814.SENSORES_FARMTECH
WHERE PH_SOLO < 6.0 OR PH_SOLO > 7.5
ORDER BY PH_SOLO;
```

**Resultado:**

| ID | TIMESTAMP_LEITURA | PH_SOLO | UMIDADE_SOLO | MOTIVO |
|---|---|---|---|---|
| 14 | 2026-04-05 09:18:00 | 5.75 | 33.8 | Umidade baixa (33.8%) e pH ácido |
| 13 | 2026-04-05 09:12:00 | 5.90 | 35.4 | Umidade baixa (35.4%) e pH ácido |

### Consulta 5 — Leituras com Todos os Nutrientes Presentes (N+P+K)

```sql
SELECT ID, TIMESTAMP_LEITURA, NITROGENIO, FOSFORO, POTASSIO, PH_SOLO, UMIDADE_SOLO
FROM RM572814.SENSORES_FARMTECH
WHERE NITROGENIO = 1 AND FOSFORO = 1 AND POTASSIO = 1;
```

**Resultado:**

| ID | TIMESTAMP_LEITURA | N | F | K | PH_SOLO | UMIDADE |
|---|---|---|---|---|---|---|
| 4 | 2026-04-05 08:18:00 | 1 | 1 | 1 | 7.10 | 41.8 |
| 16 | 2026-04-05 08:03:00 | 1 | 1 | 1 | 6.55 | 44.7 |

### Consulta 6 — Leituras com Chuva Prevista

```sql
SELECT ID, TIMESTAMP_LEITURA, CHUVA_PREVISTA_MM, UMIDADE_SOLO, IRRIGACAO_ATIVA
FROM RM572814.SENSORES_FARMTECH
WHERE CHUVA_PREVISTA_MM > 0
ORDER BY CHUVA_PREVISTA_MM DESC;
```

**Resultado:**

| ID | TIMESTAMP_LEITURA | CHUVA_MM | UMIDADE | IRRIGAÇÃO |
|---|---|---|---|---|
| 7 | 2026-04-05 08:36:00 | 5.0 | 55.8 | 0 |
| 6 | 2026-04-05 08:30:00 | 2.5 | 52.3 | 0 |
| 19 | 2026-04-05 08:21:00 | 1.5 | 50.1 | 0 |

### Consulta 7 — Percentual de Tempo com Irrigação Ativa

```sql
SELECT 
    COUNT(*) AS TOTAL_LEITURAS,
    SUM(IRRIGACAO_ATIVA) AS LEITURAS_IRRIGANDO,
    ROUND(SUM(IRRIGACAO_ATIVA) * 100.0 / COUNT(*), 1) AS PERCENTUAL_IRRIGADO
FROM RM572814.SENSORES_FARMTECH;
```

**Resultado:**

| TOTAL_LEITURAS | LEITURAS_IRRIGANDO | PERCENTUAL_IRRIGADO |
|---|---|---|
| 20 | 11 | 55% |

---

## Análise dos Resultados

- **55% do tempo** a irrigação estava ativa, indicando período seco
- **pH médio de 6.61** dentro da faixa ideal para soja (5.5–7.0)
- **2 leituras** com pH ácido crítico (< 6.0) — IDs 13 e 14, período das 09:12–09:18
- **3 leituras** com chuva prevista (IDs 6, 7 e 19) — irrigação corretamente desativada
- **Umidade média de 42.87%**, com mínima de 33.8% (alerta crítico)
- Quando irrigação ativa: umidade média 38.5% e pH 6.28 (solo mais ácido)

---

## Script Python (alternativo ao SQL Developer)

```bash
pip install oracledb pandas
python python/import_oracle.py
```

Conecta ao Oracle FIAP, cria a tabela automaticamente, importa os 20 registros do CSV e exibe `SELECT *`.

---

## Referências

- [Oracle SQL Developer Download](https://www.oracle.com/database/sqldeveloper/technologies/download/)
- [Documentação oracledb (Python)](https://python-oracledb.readthedocs.io/)
