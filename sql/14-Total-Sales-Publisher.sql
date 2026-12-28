-- 14. Vendas por publisher (milhoes de unidades)
SELECT
    Publisher,
    ROUND(SUM(Global_Sales), 2) AS Total_Sales
FROM [analysis-games].[dbo].[VideoGameSales]
WHERE Publisher IS NOT NULL
GROUP BY Publisher
ORDER BY Total_Sales DESC;
