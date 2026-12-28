-- 01. Quantidade de valores nulos nas colunas principais
SELECT
    COUNT(*) - COUNT(Name)            AS Null_Names,
    COUNT(*) - COUNT(Genre)           AS Null_Genres,
    COUNT(*) - COUNT(Platform)        AS Null_Platforms,
    COUNT(*) - COUNT(Year_of_Release) AS Null_Year,
    COUNT(*) - COUNT(Publisher)       AS Null_Publisher,
    COUNT(*) - COUNT(Critic_Score)    AS Null_Critic_Score,
    COUNT(*) - COUNT(User_Score)      AS Null_User_Score
FROM [analysis-games].[dbo].[VideoGameSales];
