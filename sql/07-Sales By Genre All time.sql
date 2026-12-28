-- 07. Vendas por genero em todo o periodo (milhoes de unidades)
SELECT
    Genre,
    ROUND(SUM(Global_Sales), 2) AS Total_Sales
FROM [analysis-games].[dbo].[VideoGameSales]
WHERE Genre IS NOT NULL
GROUP BY Genre
ORDER BY Total_Sales DESC;
