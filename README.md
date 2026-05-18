# FarmTech Solutions — Fase 3 Cap 1
## Banco de Dados Oracle: Sensores de Irrigação Inteligente

**FIAP — Inteligência Artificial 2026/1**  
Aluno: Vinicius Anjos | RM: 572814 | Turma: 1TIAOA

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
│   └── import_oracle.py        # Script Python alternativo de importação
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
| Senha | 090300 (DDMMYY da data de nascimento) |
| Nome do Host | oracle.fiap.com.br |
| Porta | 1521 |
| SID | ORCL |

### 3. Criar a tabela

Abra um novo worksheet e execute o conteúdo de `sql/create_table.sql`:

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

### 4. Importar dados via GUI

1. Clique com o botão direito em **Tabelas (Filtrado)**
2. Selecione **Importar Dados**
3. Clique em **Procurar** e selecione `dados/sensores_fase2.csv`
4. Defina o nome da tabela: `SENSORES_FARMTECH`
5. Clique em **Finalizar** e aguarde a confirmação

**Alternativa via SQL:** execute o conteúdo de `sql/insert_dados.sql` diretamente no worksheet.

### 5. Verificar importação

```sql
SELECT * FROM RM572814.SENSORES_FARMTECH;
```

Espera-se 20 registros com leituras do período 08:00–09:27 de 05/04/2026.

---

## Consultas SQL

As consultas analíticas estão em `sql/consultas.sql`. Exemplos:

**Total de ativações de irrigação:**
```sql
SELECT
    CASE IRRIGACAO_ATIVA WHEN 1 THEN 'Irrigação Ligada' ELSE 'Irrigação Desligada' END AS STATUS,
    COUNT(*) AS TOTAL
FROM RM572814.SENSORES_FARMTECH
GROUP BY IRRIGACAO_ATIVA;
```

**Leituras com pH fora do ideal para soja:**
```sql
SELECT ID, TIMESTAMP_LEITURA, PH_SOLO, MOTIVO_IRRIGACAO
FROM RM572814.SENSORES_FARMTECH
WHERE PH_SOLO < 5.5 OR PH_SOLO > 7.0;
```

**Estatísticas dos sensores:**
```sql
SELECT
    ROUND(AVG(UMIDADE_SOLO), 2) AS UMIDADE_MEDIA,
    ROUND(AVG(PH_SOLO), 2)      AS PH_MEDIO,
    ROUND(AVG(TEMPERATURA), 2)  AS TEMP_MEDIA
FROM RM572814.SENSORES_FARMTECH;
```

---

## Script Python (alternativo)

Para importar usando Python em vez da GUI:

```bash
pip install oracledb pandas
python python/import_oracle.py
```

O script conecta ao Oracle FIAP, cria a tabela automaticamente se não existir, importa todos os 20 registros do CSV e exibe o resultado do `SELECT *`.

---

## Referências

- [Repositório Fase 2 (ESP32)](https://github.com/vinialveslopesanjos/farmtech-fase2)
- [Oracle SQL Developer Download](https://www.oracle.com/database/sqldeveloper/technologies/download/)
- [Documentação oracledb (Python)](https://python-oracledb.readthedocs.io/)

---

> **Vídeo demonstrativo:** *(link do YouTube será adicionado após a gravação)*
