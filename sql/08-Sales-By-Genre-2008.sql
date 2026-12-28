-- 08. Vendas por genero em 2008 (milhoes de unidades)
SELECT
    Genre,
    ROUND(SUM(Global_Sales), 2) AS Total_Sales
FROM [analysis-games].[dbo].[VideoGameSales]
WHERE Year_of_Release = 2008 AND Genre IS NOT NULL
GROUP BY Genre
ORDER BY Total_Sales DESC;
