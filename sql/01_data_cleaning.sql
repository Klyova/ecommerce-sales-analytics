SELECT * FROM public.ecommerce_data LIMIT 10;

-- Створення очищеного представлення (VIEW) для подальшої аналітики
CREATE VIEW clean_ecommerce_data AS
SELECT
    invoice_no,
    stock_code,
    description,
    quantity,
    invoice_date,
    unit_price,
    customer_id,
    country,
    (quantity * unit_price) AS revenue
FROM ecommerce_data
WHERE customer_id IS NOT NULL               -- Прибираємо записи без ID клієнта
  AND quantity > 0                          -- Виключаємо від'ємні значення (повернення)
  AND unit_price > 0                        -- Виключаємо безкоштовні/помилкові позиції
  AND invoice_no NOT LIKE 'C%';             -- Виключаємо скасовані транзакції (де номер починається з 'C')
