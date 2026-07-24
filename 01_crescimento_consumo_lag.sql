SELECT
	Paises.Id,
	Paises.Nome_Pais,
	Consumo_de_Energia.Ano,
	Consumo_de_Energia.Consumo_Energia_Primaria,
		COALESCE(
			CAST(
				LAG(Consumo_de_Energia.Consumo_Energia_Primaria, 1) OVER (
					PARTITION BY Consumo_de_Energia.ID_Pais
					ORDER BY Consumo_de_Energia.Ano ASC
				) AS VARCHAR(50)
				), 'Sem_Registro'
				) AS Consumo_Ano_Anterior

FROM Consumo_de_Energia

INNER JOIN Paises
	ON Paises.Id = Consumo_de_Energia.ID_Pais

WHERE Paises.Codigo_Pais NOT IN (
'WLD', 'HIC', 'MIC', 'LIC', 'UMC', 'LMC', 'LMY', 'LDC', 'HPC',
'EUU', 'EMU', 'OED', 'NAC', 'SAS', 'CSS', 'SST', 'CEB',
'EAS', 'EAP', 'ECS', 'ECA', 'LCN', 'LAC', 'MEA', 'MNA', 'SSF', 'SSA',
'EAR', 'LTE', 'PRE', 'PST', 'IBD', 'IBT', 'IDA', 'IDB', 'IDX', 'INX',
'TEA', 'TEC', 'TLA', 'TMN', 'TSA', 'TSS', 'AFE', 'AFW', 'ARB'
) ORDER BY Paises.Nome_Pais, Consumo_de_Energia.Ano