-- 12. Top 25 jogos por nota da critica e diferenca para a nota dos usuarios
-- Critic_Score vai de 0 a 100 e User_Score de 0 a 10: a nota do usuario e multiplicada por 10
SELECT TOP 25
    Name,
    Publisher,
    Platform,
    Year_of_Release,
    Critic_Score,
    ROUND(User_Score * 10, 0)                AS User_Score_100,
    ROUND(User_Score * 10 - Critic_Score, 0) AS Difference_User_Critic
FROM [analysis-games].[dbo].[VideoGameSales]
WHERE Critic_Score IS NOT NULL
  AND User_Score IS NOT NULL
ORDER BY Critic_Score DESC, Name, Platform;
