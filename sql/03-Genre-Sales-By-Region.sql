-- 03. Vendas de cada genero por regiao e no total (milhoes de unidades)
SELECT
    Genre,
    ROUND(SUM(NA_Sales), 2)     AS Sales_NA,
    ROUND(SUM(EU_Sales), 2)     AS Sales_EU,
    ROUND(SUM(JP_Sales), 2)     AS Sales_JP,
    ROUND(SUM(Other_Sales), 2)  AS Sales_Other_Regions,
    ROUND(SUM(Global_Sales), 2) AS Total_Sales
FROM [analysis-games].[dbo].[VideoGameSales]
WHERE Genre IS NOT NULL
GROUP BY Genre
ORDER BY Total_Sales DESC;
