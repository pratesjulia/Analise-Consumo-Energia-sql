WITH AnosValidos AS 
    (SELECT 
        PIB_Pais.ID_Pais, 
        MAX(PIB_Pais.Ano) AS UltimoAnoComum
    FROM PIB_Pais 
    INNER JOIN Consumo_de_Energia
        ON PIB_Pais.ID_Pais = Consumo_de_Energia.ID_Pais 
        AND PIB_Pais.Ano = Consumo_de_Energia.Ano
    WHERE --PIB_Pais.PIB > 0 
      --AND 
      Consumo_de_Energia.Consumo_Energia_Primaria IS NOT NULL
    GROUP BY PIB_Pais.ID_Pais)

SELECT DISTINCT
    Paises.Nome_Pais,
    PIB_Pais.Ano,
    PIB_Pais.PIB,
    Consumo_de_Energia.Consumo_Energia_Primaria AS [Consumo Energia Primaria],
    [Energia Per PIB] = Consumo_de_Energia.Consumo_Energia_Primaria/PIB_Pais.PIB

FROM Paises
INNER JOIN AnosValidos
    ON Paises.Id = AnosValidos.ID_Pais

INNER JOIN PIB_Pais
    ON Paises.Id = PIB_Pais.ID_Pais
    AND PIB_Pais.Ano = AnosValidos.UltimoAnoComum

INNER JOIN Consumo_de_Energia
    ON Consumo_de_Energia.ID_Pais = PIB_Pais.ID_Pais
    AND Consumo_de_Energia.Ano = PIB_Pais.Ano

WHERE Paises.Codigo_Pais NOT IN 
        ('WLD', 'HIC', 'MIC', 'LIC', 'UMC', 'LMC', 'LMY', 'LDC', 'HPC',
        'EUU', 'EMU', 'OED', 'NAC', 'SAS', 'CSS', 'SST', 'CEB',
        'EAS', 'EAP', 'ECS', 'ECA', 'LCN', 'LAC', 'MEA', 'MNA', 'SSF', 'SSA',
        'EAR', 'LTE', 'PRE', 'PST', 'IBD', 'IBT', 'IDA', 'IDB', 'IDX', 'INX',
        'TEA', 'TEC', 'TLA', 'TMN', 'TSA', 'TSS', 'AFE', 'AFW', 'ARB')
  
  AND PIB_Pais.PIB > 0 
  AND Consumo_de_Energia.Consumo_Energia_Primaria IS NOT NULL

ORDER BY [Energia Per PIB] ASC;