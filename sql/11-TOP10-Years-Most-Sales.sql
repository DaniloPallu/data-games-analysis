-- 11. Top 10 anos com mais vendas (milhoes de unidades)
SELECT TOP 10
    CAST(Year_of_Release AS INT) AS Release_Year,
    ROUND(SUM(Global_Sales), 2) AS Total_Sales
FROM [analysis-games].[dbo].[VideoGameSales]
WHERE Year_of_Release IS NOT NULL
GROUP BY CAST(Year_of_Release AS INT)
ORDER BY Total_Sales DESC;
