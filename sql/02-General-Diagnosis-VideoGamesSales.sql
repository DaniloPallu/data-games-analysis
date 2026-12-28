-- 02. Visao geral da base
-- Cada linha e um jogo em uma plataforma, por isso "Releases" e nao "Games"
SELECT
    COUNT(*)                          AS Total_Releases,
    COUNT(DISTINCT Name)              AS Unique_Titles,
    COUNT(DISTINCT Platform)          AS Total_Platforms,
    COUNT(DISTINCT Genre)             AS Total_Genres,
    COUNT(DISTINCT Publisher)         AS Total_Publishers,
    MIN(CAST(Year_of_Release AS INT)) AS Oldest_Year,
    MAX(CAST(Year_of_Release AS INT)) AS Newest_Year
FROM [analysis-games].[dbo].[VideoGameSales];
