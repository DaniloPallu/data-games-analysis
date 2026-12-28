-- 09. Vendas por plataforma (milhoes de unidades)
SELECT
    Platform,
    ROUND(SUM(Global_Sales), 2) AS Total_Sales
FROM [analysis-games].[dbo].[VideoGameSales]
WHERE Platform IS NOT NULL
GROUP BY Platform
ORDER BY Total_Sales DESC;
