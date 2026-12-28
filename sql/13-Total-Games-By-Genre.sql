-- 13. Quantidade de lancamentos por genero (cada plataforma conta como um lancamento)
SELECT
    Genre,
    COUNT(*) AS Total_Releases
FROM [analysis-games].[dbo].[VideoGameSales]
WHERE Genre IS NOT NULL
GROUP BY Genre
ORDER BY Total_Releases DESC;
