--Crie uma consulta que calcule o PIB Per Capita (Dividir o valor da tabela CountryGDP pela tabela CountryPopulation) 
--para todos os países da América do Sul no ano de 2022. 

SELECT 
Paises.Nome_Pais,
PIB_Pais.Ano,
PIB_Pais.PIB AS 'PIB Total',
Populacao_Pais.Populacao AS 'Populacao Total',
CASE
	WHEN Populacao_Pais.Populacao > 0 THEN (PIB_Pais.PIB / Populacao_Pais.Populacao)
	ELSE 0
END AS 'PIB Per Capita'
FROM Paises
INNER JOIN PIB_Pais
	ON Paises.Id = PIB_Pais.ID_Pais
INNER JOIN Populacao_Pais
	ON Populacao_Pais.ID_Pais = PIB_Pais.ID_Pais
	AND PIB_Pais.Ano = Populacao_Pais.Ano
WHERE Paises.Nome_Pais IN ('Argentina', 'Brazil', 'Bolivia', 'Chile', 'Colombia', 'Ecuador', 'Guyana', 'Paraguay', 'Peru', 
'Suriname', 'Uruguay','Venezuela, RB')
	AND PIB_Pais.Ano = '2022'
