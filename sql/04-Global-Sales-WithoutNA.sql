-- 04. Vendas globais sem a America do Norte (milhoes de unidades)
-- NA = North America, nao apenas EUA
SELECT
    ROUND(SUM(NA_Sales), 2)                     AS Sales_NA,
    ROUND(SUM(Global_Sales), 2)                 AS Full_Global_Sales,
    ROUND(SUM(Global_Sales) - SUM(NA_Sales), 2) AS Global_Sales_Without_NA
FROM [analysis-games].[dbo].[VideoGameSales];
