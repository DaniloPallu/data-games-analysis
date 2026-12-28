# Análise de vendas de videogames com SQL

Análise exploratória em SQL Server (T-SQL) de uma base pública com 16.719 lançamentos de jogos em 31 plataformas. As vendas estão em milhões de unidades.

## Principais resultados

- **América do Norte concentra 49% das vendas globais:** 4.402,62 de 8.920,30 milhões.
- **O Japão tem um perfil próprio:** responde por 38% das vendas de RPG, mas por apenas 3,7% das vendas de jogos de tiro.
- **Action é o gênero que mais vende** (1.745,27 milhões), seguido de Sports (1.332,00) e Shooter (1.052,94).
- **Mais lançamentos não significa mais vendas:** o DS é o 2º em número de lançamentos, mas o 5º em vendas. O PS2 lidera os dois rankings.
- **2008 foi o ano com mais vendas:** 671,79 milhões.
- **A crítica foi mais generosa que o público:** nos 25 lançamentos mais bem avaliados pela crítica, entre os que têm as duas notas, a nota dos usuários é sempre menor.

## Consultas

| Nº | Pergunta |
|---|---|
| 01 | Quantos valores nulos há nas colunas principais? |
| 02 | Qual é o tamanho da base e o período coberto? |
| 03 | Quanto cada gênero vendeu por região e no total? |
| 04 | Quanto foi vendido fora da América do Norte? |
| 05 | Que porcentagem de cada gênero foi vendida em cada região? |
| 06 | Quantos lançamentos houve por ano? |
| 07 | Quanto cada gênero vendeu em todo o período? |
| 08 | Quanto cada gênero vendeu em 2008? |
| 09 | Quanto cada plataforma vendeu? |
| 10 | Quais são os 10 lançamentos mais vendidos? |
| 11 | Quais são os 10 anos com mais vendas? |
| 12 | Nos 25 mais bem avaliados pela crítica, qual é a diferença para a nota dos usuários? |
| 13 | Quantos lançamentos há por gênero? |
| 14 | Quanto cada publisher vendeu? |
| 15 | Quanto foi vendido em cada região? |

## Cuidados com os dados

- Cada linha é um jogo em uma plataforma. O mesmo título em PS3 e X360 conta como dois lançamentos.
- Mais da metade dos registros não tem nota da crítica (8.582) ou dos usuários (9.129).
- A nota da crítica vai de 0 a 100 e a dos usuários, de 0 a 10. A consulta 12 converte as duas para a mesma escala.
- A base foi extraída em dezembro de 2016, então os anos mais recentes estão incompletos.

## Estrutura

- `data/`: arquivos CSV. As consultas usam `Video_Games_Sales_as_at_22_Dec_2016.csv`.
- `sql/`: as 15 consultas, numeradas.

## Como executar

1. No SQL Server, crie o banco `analysis-games`.
2. Importe o CSV para a tabela `dbo.VideoGameSales`.
3. Execute os arquivos da pasta `sql/`.
