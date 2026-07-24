DROP TABLE #TMP_AnosValidos
DROP TABLE #TMP_Continente
GO

SELECT 
        PIB_Pais.ID_Pais, 
        MAX(PIB_Pais.Ano) AS UltimoAnoComum
INTO #TMP_AnosValidos
    FROM PIB_Pais 
    INNER JOIN Consumo_de_Energia
        ON PIB_Pais.ID_Pais = Consumo_de_Energia.ID_Pais 
        AND PIB_Pais.Ano = Consumo_de_Energia.Ano
    WHERE --PIB_Pais.PIB > 0 
      --AND 
      Consumo_de_Energia.Consumo_Energia_Primaria IS NOT NULL
    GROUP BY PIB_Pais.ID_Pais

CREATE TABLE #TMP_Continente
(SIGLA VARCHAR(10))
INSERT INTO #TMP_Continente SELECT 'WLD' 
INSERT INTO #TMP_Continente SELECT 'HIC' 
INSERT INTO #TMP_Continente SELECT 'MIC' 
INSERT INTO #TMP_Continente SELECT 'LIC' 
INSERT INTO #TMP_Continente SELECT 'UMC' 
INSERT INTO #TMP_Continente SELECT 'LMC' 
INSERT INTO #TMP_Continente SELECT 'LMY' 
INSERT INTO #TMP_Continente SELECT 'LDC'
INSERT INTO #TMP_Continente SELECT 'HPC'
INSERT INTO #TMP_Continente SELECT 'EUU' 
INSERT INTO #TMP_Continente SELECT 'EMU' 
INSERT INTO #TMP_Continente SELECT 'OED' 
INSERT INTO #TMP_Continente SELECT 'NAC' 
INSERT INTO #TMP_Continente SELECT 'SAS' 
INSERT INTO #TMP_Continente SELECT 'CSS'
INSERT INTO #TMP_Continente SELECT 'SST' 
INSERT INTO #TMP_Continente SELECT 'CEB'
INSERT INTO #TMP_Continente SELECT 'EAS' 
INSERT INTO #TMP_Continente SELECT 'EAP' 
INSERT INTO #TMP_Continente SELECT 'ECS' 
INSERT INTO #TMP_Continente SELECT 'ECA' 
INSERT INTO #TMP_Continente SELECT 'LCN' 
INSERT INTO #TMP_Continente SELECT 'LAC' 
INSERT INTO #TMP_Continente SELECT 'MEA' 
INSERT INTO #TMP_Continente SELECT 'MNA' 
INSERT INTO #TMP_Continente SELECT 'SSF' 
INSERT INTO #TMP_Continente SELECT 'SSA'
INSERT INTO #TMP_Continente SELECT 'EAR' 
INSERT INTO #TMP_Continente SELECT 'LTE' 
INSERT INTO #TMP_Continente SELECT 'PRE' 
INSERT INTO #TMP_Continente SELECT 'PST' 
INSERT INTO #TMP_Continente SELECT 'IBD' 
INSERT INTO #TMP_Continente SELECT 'IBT' 
INSERT INTO #TMP_Continente SELECT 'IDA' 
INSERT INTO #TMP_Continente SELECT 'IDB' 
INSERT INTO #TMP_Continente SELECT 'IDX' 
INSERT INTO #TMP_Continente SELECT 'INX'
INSERT INTO #TMP_Continente SELECT 'TEA' 
INSERT INTO #TMP_Continente SELECT 'TEC' 
INSERT INTO #TMP_Continente SELECT 'TLA' 
INSERT INTO #TMP_Continente SELECT 'TMN' 
INSERT INTO #TMP_Continente SELECT 'TSA' 
INSERT INTO #TMP_Continente SELECT 'TSS' 
INSERT INTO #TMP_Continente SELECT 'AFE' 
INSERT INTO #TMP_Continente SELECT 'AFW' 
INSERT INTO #TMP_Continente SELECT 'ARB'  

SELECT DISTINCT
    P.Nome_Pais,
    PIB.Ano,
    PIB.PIB,
    C.Consumo_Energia_Primaria AS [Consumo Energia Primaria],
    [Energia Per PIB] = C.Consumo_Energia_Primaria/PIB.PIB

FROM Paises P
INNER JOIN #TMP_AnosValidos A
    ON P.Id = A.ID_Pais

INNER JOIN PIB_Pais PIB
    ON P.Id = PIB.ID_Pais
    AND PIB.Ano = A.UltimoAnoComum

INNER JOIN Consumo_de_Energia C
    ON C.ID_Pais = PIB.ID_Pais
    AND C.Ano = PIB.Ano

LEFT JOIN #TMP_Continente CO
    ON P.Codigo_Pais = CO.SIGLA


WHERE 
--CO.SIGLA IS NULL 
  --AND 
  PIB.PIB > 0 
AND C.Consumo_Energia_Primaria IS NOT NULL

ORDER BY [Energia Per PIB] ASC;


--SELECT *
--FROM PIB_Pais
--WHERE ID_Pais IN (
--    SELECT ID
--    FROM Paises
--    WHERE Codigo_Pais IN (
--        SELECT SIGLA FROM #TMP_Continente
--        )
--   )

