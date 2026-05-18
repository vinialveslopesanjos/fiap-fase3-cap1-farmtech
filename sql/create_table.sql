-- ============================================================
-- FarmTech Solutions - Fase 3 Cap 1
-- Criação da tabela de sensores no Oracle Database
-- Vinicius Anjos - RM572814
-- ============================================================

CREATE TABLE RM572814.SENSORES_FARMTECH (
    ID                NUMBER(5)      PRIMARY KEY,
    TIMESTAMP_LEITURA TIMESTAMP      NOT NULL,
    NITROGENIO        NUMBER(1)      NOT NULL,  -- 0=Ausente, 1=Presente
    FOSFORO           NUMBER(1)      NOT NULL,  -- 0=Ausente, 1=Presente
    POTASSIO          NUMBER(1)      NOT NULL,  -- 0=Ausente, 1=Presente
    PH_SOLO           NUMBER(4,2)    NOT NULL,
    UMIDADE_SOLO      NUMBER(5,2)    NOT NULL,  -- %
    TEMPERATURA       NUMBER(5,2)    NOT NULL,  -- graus C
    CHUVA_PREVISTA_MM NUMBER(6,2)    DEFAULT 0, -- mm
    IRRIGACAO_ATIVA   NUMBER(1)      NOT NULL,  -- 0=Desligada, 1=Ligada
    MOTIVO_IRRIGACAO  VARCHAR2(200)
);

COMMENT ON TABLE RM572814.SENSORES_FARMTECH IS
    'Leituras do sistema de irrigacao ESP32 - FarmTech Solutions - Fase 2';
