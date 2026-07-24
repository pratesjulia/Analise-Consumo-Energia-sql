Análise de Consumo Global de Energia, Eficiência Econômica e Sustentabilidade em SQL Server

# 1- Sobre o Projeto e Minha Abordagem
Desenvolvi este projeto em **SQL Server** com o objetivo de analisar o histórico global de consumo de energia primária e suas correlações com indicadores econômicos (PIB) e ambientais (Área Florestal e Matriz Renovável). 

Para responder a perguntas estratégicas de negócio, estruturei consultas SQL focadas em eficiência energética, sustentabilidade e variação temporal, aplicando boas práticas de modelagem e otimização de queries.

# 2- Minhas Decisões Técnicas e Lógica de Desenvolvimento

# Neste projeto, apliquei conceitos avançados de SQL para resolver problemas reais de manipulação de dados:

**2.1 Análise Temporal com `LAG` e `COALESCE`:** UtilizeI a função de janela `LAG` para calcular a evolução do consumo ano a ano. Apliquei `COALESCE` para tratar a ausência de histórico no primeiro ano registrado de cada país, garantindo um resultado limpo e sem valores `NULL` incoerentes.
**2.2 Otimização de Performance com Tabelas Temporárias (`#TMP`):** Para evitar consultas repetitivas e lentas em bases de grande volume, estruturei tabelas temporárias para isolar siglas regionais/agregadas e pré-calcular o último ano válido de cada país antes de realizar os `JOINs` finais.
**2.3 Código Defensivo com `CASE WHEN`:** Preveni erros comuns de execução, como divisão por zero no cálculo do PIB per Capita, assegurando a estabilidade dos scripts mesmo diante de inconsistências na base.
**2.4 Filtragem Estratégica e Limpeza de Dados:** Apliquei filtros como `WHERE NOT IN` para remover códigos de agregados regionais (ex: 'WLD', 'HIC'), focando os resultados exclusivamente no nível de países.

# 3- Estrutura dos Scripts no Repositório

| Arquivo | Descrição da Análise | Principais Recursos Utilizados |
| :--- | :--- | :--- |
| **`01_crescimento_consumo_lag.sql`** | Mede a variação do consumo de energia ao longo dos anos por país. | `LAG() OVER`, `PARTITION BY`, `COALESCE` |
| **`02_consumo_energia_pib.sql`** | Avalia a intensidade energética (consumo de energia por unidade de PIB). | `CTE (WITH)`, `MAX()`, `GROUP BY` |
| **`03_intensidade_pib_tabela_temporaria.sql`** | Reestrutura a consulta de intensidade energética focando em otimização de performance. | Tabelas Temporárias (`#TMP`), `INTO` |
| **`04_matriz_renovavel_e_florestas.sql`** | Identifica países com matriz limpa (>30%) e alta preservação florestal (>50%). | `INNER JOIN`, Filtros Compostos (`AND`) |
| **`05_pib_per_capita_america_sul.sql`** | Compara o PIB per capita entre nações da América do Sul em 2022. | `CASE WHEN` (Divisão Defensiva), `IN()` |

# 4- Principais Insights que Extraí das Consultas

1. **Eficiência vs. Volume:** Países com alto consumo absoluto de energia nem sempre são os menos eficientes; a relação `Consumo / PIB` revela quais economias geram mais riqueza por unidade de energia consumida.
2. **Sustentabilidade Real:** Ao cruzar dados ambientais, identifiquei um grupo seleto de nações que conseguem manter alta cobertura florestal simultaneamente a uma matriz energética predominantemente renovável.

**Projeto autoral desenvolvido para demonstrar o uso prático de SQL na resolução de problemas de negócio, extração de insights socioeconômicos e análise de eficiência.**
