-- ============================================================
-- FarmTech Solutions - Fase 3 Cap 1
-- Consultas SQL de análise dos dados de sensores
-- Vinicius Anjos - RM572814
-- ============================================================

-- 1. Visualizar todos os dados
SELECT * FROM RM572814.SENSORES_FARMTECH;

-- 2. Contar total de leituras com irrigação ativa vs desligada
SELECT
    CASE IRRIGACAO_ATIVA
        WHEN 1 THEN 'Irrigacao Ligada'
        ELSE 'Irrigacao Desligada'
    END AS STATUS_IRRIGACAO,
    COUNT(*) AS TOTAL_LEITURAS
FROM RM572814.SENSORES_FARMTECH
GROUP BY IRRIGACAO_ATIVA
ORDER BY IRRIGACAO_ATIVA DESC;

-- 3. Estatísticas dos sensores (umidade, pH, temperatura)
SELECT
    ROUND(AVG(UMIDADE_SOLO), 2)    AS UMIDADE_MEDIA,
    ROUND(MIN(UMIDADE_SOLO), 2)    AS UMIDADE_MIN,
    ROUND(MAX(UMIDADE_SOLO), 2)    AS UMIDADE_MAX,
    ROUND(AVG(PH_SOLO), 2)         AS PH_MEDIO,
    ROUND(MIN(PH_SOLO), 2)         AS PH_MIN,
    ROUND(MAX(PH_SOLO), 2)         AS PH_MAX,
    ROUND(AVG(TEMPERATURA), 2)     AS TEMP_MEDIA
FROM RM572814.SENSORES_FARMTECH;

-- 4. Leituras com pH fora da faixa ideal para soja (5.5 a 7.0)
SELECT ID, TIMESTAMP_LEITURA, PH_SOLO, MOTIVO_IRRIGACAO
FROM RM572814.SENSORES_FARMTECH
WHERE PH_SOLO < 5.5 OR PH_SOLO > 7.0
ORDER BY TIMESTAMP_LEITURA;

-- 5. Presença de nutrientes NPK por leitura
SELECT
    ID,
    TIMESTAMP_LEITURA,
    CASE NITROGENIO WHEN 1 THEN 'Presente' ELSE 'Ausente' END AS NITROGENIO,
    CASE FOSFORO    WHEN 1 THEN 'Presente' ELSE 'Ausente' END AS FOSFORO,
    CASE POTASSIO   WHEN 1 THEN 'Presente' ELSE 'Ausente' END AS POTASSIO,
    PH_SOLO,
    UMIDADE_SOLO,
    IRRIGACAO_ATIVA
FROM RM572814.SENSORES_FARMTECH
ORDER BY TIMESTAMP_LEITURA;

-- 6. Momentos em que irrigação foi suspensa por chuva prevista
SELECT ID, TIMESTAMP_LEITURA, CHUVA_PREVISTA_MM, MOTIVO_IRRIGACAO
FROM RM572814.SENSORES_FARMTECH
WHERE CHUVA_PREVISTA_MM > 5
ORDER BY TIMESTAMP_LEITURA;

-- 7. Percentual de tempo com irrigação ativa
SELECT
    ROUND(SUM(IRRIGACAO_ATIVA) / COUNT(*) * 100, 1) AS PERCENTUAL_IRRIGADO
FROM RM572814.SENSORES_FARMTECH;
