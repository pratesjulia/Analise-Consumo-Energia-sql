-- Selecione os países que em 2020 tinham mais de 50% de sua área coberta por florestas  E que também tinham mais de 30% de 
-- sua matriz energética vinda de fontes renováveis

SELECT DISTINCT
Paises.Nome_Pais,
Porcentagem_Area_Florestal.Ano,
Porcentagem_Area_Florestal.[Area_Florestal%],
Consumo_Energia_Renovavel.Ano,
Consumo_Energia_Renovavel.[Energia_Renovavel%]

FROM Paises

INNER JOIN Porcentagem_Area_Florestal
	ON Porcentagem_Area_Florestal.ID_Pais = Paises.Id

INNER JOIN Consumo_Energia_Renovavel
	ON Consumo_Energia_Renovavel.ID_Pais = Porcentagem_Area_Florestal.ID_Pais
	AND Consumo_Energia_Renovavel.Ano = Porcentagem_Area_Florestal.Ano

WHERE Porcentagem_Area_Florestal.[Area_Florestal%] > 50 
	AND Consumo_Energia_Renovavel.[Energia_Renovavel%] > 30
	AND Porcentagem_Area_Florestal.Ano = '2020'




