-- 1. Find the row by description or date (adjust table and filter as needed)
SELECT Carimbo_Original, Data_Despesa, Valor, Descricao, Notificado_Telegram, Telegram_Message_Id
FROM dw.Fact_DespesasReais
WHERE Descricao LIKE '%texto%'
ORDER BY Data_Despesa DESC;

-- 2. Update value and flag for Telegram resend (add ", Notificado_Email = 0" if Fact_Obras)
UPDATE dw.Fact_DespesasReais
SET Valor = 12.50,
    Notificado_Telegram = 0
    -- , Notificado_Email = 0
WHERE Carimbo_Original = '<carimbo>';