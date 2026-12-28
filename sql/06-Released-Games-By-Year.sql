-- 06. Quantidade de lancamentos por ano (cada plataforma conta como um lancamento)
SELECT
    CAST(Year_of_Release AS INT) AS Release_Year,
    COUNT(*)                     AS Total_Releases
FROM [analysis-games].[dbo].[VideoGameSales]
WHERE Year_of_Release IS NOT NULL
GROUP BY CAST(Year_of_Release AS INT)
ORDER BY Release_Year;
