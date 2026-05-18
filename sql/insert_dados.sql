-- ============================================================
-- FarmTech Solutions - Fase 3 Cap 1
-- Inserção dos dados coletados pelos sensores ESP32
-- Vinicius Anjos - RM572814
-- ============================================================

INSERT INTO RM572814.SENSORES_FARMTECH VALUES (1,  TIMESTAMP '2026-04-05 08:00:00', 1, 1, 0, 6.20, 38.5, 24.3, 0.0,  1, 'Umidade baixa (38.5%). Solo precisa de agua.');
INSERT INTO RM572814.SENSORES_FARMTECH VALUES (2,  TIMESTAMP '2026-04-05 08:03:00', 1, 1, 0, 6.25, 42.1, 24.5, 0.0,  0, 'Condicoes adequadas. Sem necessidade de irrigacao.');
INSERT INTO RM572814.SENSORES_FARMTECH VALUES (3,  TIMESTAMP '2026-04-05 08:06:00', 1, 0, 0, 6.10, 40.8, 24.7, 0.0,  0, 'Condicoes adequadas. Sem necessidade de irrigacao.');
INSERT INTO RM572814.SENSORES_FARMTECH VALUES (4,  TIMESTAMP '2026-04-05 08:09:00', 1, 0, 1, 5.90, 37.2, 25.0, 0.0,  1, 'Umidade baixa (37.2%). Solo precisa de agua.');
INSERT INTO RM572814.SENSORES_FARMTECH VALUES (5,  TIMESTAMP '2026-04-05 08:12:00', 0, 1, 1, 6.40, 44.3, 25.2, 0.0,  0, 'Condicoes adequadas. Sem necessidade de irrigacao.');
INSERT INTO RM572814.SENSORES_FARMTECH VALUES (6,  TIMESTAMP '2026-04-05 08:15:00', 0, 0, 0, 4.80, 41.5, 25.4, 0.0,  1, 'pH=4.8 (fora do ideal) + nutrientes faltando.');
INSERT INTO RM572814.SENSORES_FARMTECH VALUES (7,  TIMESTAMP '2026-04-05 08:18:00', 1, 1, 1, 6.70, 39.0, 25.6, 0.0,  1, 'Umidade baixa (39.0%). Solo precisa de agua.');
INSERT INTO RM572814.SENSORES_FARMTECH VALUES (8,  TIMESTAMP '2026-04-05 08:21:00', 1, 1, 1, 6.80, 46.2, 25.8, 2.0,  0, 'Condicoes adequadas. Sem necessidade de irrigacao.');
INSERT INTO RM572814.SENSORES_FARMTECH VALUES (9,  TIMESTAMP '2026-04-05 08:24:00', 0, 1, 0, 6.30, 35.7, 26.0, 0.0,  1, 'Umidade baixa (35.7%). Solo precisa de agua.');
INSERT INTO RM572814.SENSORES_FARMTECH VALUES (10, TIMESTAMP '2026-04-05 08:27:00', 1, 0, 0, 7.10, 43.8, 26.2, 0.0,  0, 'Condicoes adequadas. Sem necessidade de irrigacao.');
INSERT INTO RM572814.SENSORES_FARMTECH VALUES (11, TIMESTAMP '2026-04-05 09:00:00', 1, 1, 0, 6.50, 36.4, 27.1, 0.0,  1, 'Umidade baixa (36.4%). Solo precisa de agua.');
INSERT INTO RM572814.SENSORES_FARMTECH VALUES (12, TIMESTAMP '2026-04-05 09:03:00', 1, 1, 1, 6.60, 48.9, 27.3, 8.0,  0, 'Chuva prevista (8.0mm). Irrigacao suspensa.');
INSERT INTO RM572814.SENSORES_FARMTECH VALUES (13, TIMESTAMP '2026-04-05 09:06:00', 0, 0, 1, 5.20, 33.1, 27.5, 0.0,  1, 'Umidade baixa (33.1%). Solo precisa de agua.');
INSERT INTO RM572814.SENSORES_FARMTECH VALUES (14, TIMESTAMP '2026-04-05 09:09:00', 1, 1, 0, 6.90, 41.0, 27.7, 0.0,  0, 'Condicoes adequadas. Sem necessidade de irrigacao.');
INSERT INTO RM572814.SENSORES_FARMTECH VALUES (15, TIMESTAMP '2026-04-05 09:12:00', 0, 1, 1, 6.20, 38.8, 27.9, 0.0,  1, 'Umidade baixa (38.8%). Solo precisa de agua.');
INSERT INTO RM572814.SENSORES_FARMTECH VALUES (16, TIMESTAMP '2026-04-05 09:15:00', 1, 0, 1, 6.35, 50.2, 28.1, 12.5, 0, 'Chuva prevista (12.5mm). Irrigacao suspensa.');
INSERT INTO RM572814.SENSORES_FARMTECH VALUES (17, TIMESTAMP '2026-04-05 09:18:00', 1, 1, 1, 6.55, 42.7, 28.3, 0.0,  0, 'Condicoes adequadas. Sem necessidade de irrigacao.');
INSERT INTO RM572814.SENSORES_FARMTECH VALUES (18, TIMESTAMP '2026-04-05 09:21:00', 0, 0, 0, 4.50, 37.9, 28.5, 0.0,  1, 'pH=4.5 (fora do ideal) + nutrientes faltando.');
INSERT INTO RM572814.SENSORES_FARMTECH VALUES (19, TIMESTAMP '2026-04-05 09:24:00', 1, 1, 0, 6.75, 44.6, 28.7, 0.0,  0, 'Condicoes adequadas. Sem necessidade de irrigacao.');
INSERT INTO RM572814.SENSORES_FARMTECH VALUES (20, TIMESTAMP '2026-04-05 09:27:00', 0, 1, 0, 6.15, 39.3, 28.9, 0.0,  1, 'Umidade baixa (39.3%). Solo precisa de agua.');

COMMIT;
