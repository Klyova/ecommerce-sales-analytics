SELECT * FROM public.clean_ecommerce_data

-- ==========================================
-- ОСНОВНИЙ АНАЛІЗ ПРОДАЖІВ ТА КЛІЄНТІВ (E-COMMERCE)
-- Джерело: clean_ecommerce_data (очищені дані)
-- ==========================================

-- 1. Топ-10 найпопулярніших товарів за кількістю продажів
SELECT
    description,                                -- Назва товару
    SUM(quantity) AS total_sold                 -- Додаємо кількість проданих одиниць для кожного товару
FROM clean_ecommerce_data
GROUP BY description                            -- Об'єднуємо однакові товари в один рядок
ORDER BY total_sold DESC                        -- Сортуємо від найбільшої кількості до найменшої
LIMIT 10;                                       -- Залишаємо тільки перші 10 позицій


-- 2. Топ-5 країн за виручкою (без урахування Великобританії)
SELECT
    country,                                    -- Назва країни
    ROUND(SUM(revenue), 2) AS total_revenue     -- Рахуємо загальну виручку та округлюємо до 2 знаків
FROM clean_ecommerce_data
WHERE country != 'United Kingdom'               -- Відсікаємо домашній ринок (UK), щоб побачити міжнародні ринки
GROUP BY country                                -- Групуємо транзакції за країнами
ORDER BY total_revenue DESC                     -- Сортуємо від найприбутковішої країни
LIMIT 5;                                        -- Залишаємо Топ-5


-- 3. Щомісячна динаміка виручки та кількості замовлень
SELECT
    DATE_TRUNC('month', invoice_date)::date AS month, -- Обрізаємо дату до 1-го числа місяця і прибираємо час
    COUNT(DISTINCT invoice_no) AS total_orders,        -- Рахуємо кількість унікальних чеків (замовлень)
    ROUND(SUM(revenue), 2) AS monthly_revenue          -- Рахуємо загальну виручку за весь місяць
FROM clean_ecommerce_data
GROUP BY DATE_TRUNC('month', invoice_date)             -- Групуємо всі покупки за місяцями
ORDER BY month;                                        -- Сортуємо за хронологією (від найстарішого місяця)


-- 4. Клієнти з найбільшою кількістю замовлень (Топ-5 постійних покупців)
SELECT
    customer_id,                                -- ID клієнта
    COUNT(DISTINCT invoice_no) AS total_orders, -- Рахуємо, скільки унікальних замовлень зробив клієнт
    ROUND(SUM(revenue), 2) AS total_spent       -- Рахуємо загальну суму, яку витратив клієнт
FROM clean_ecommerce_data
GROUP BY customer_id                            -- Групуємо дані за кожним окремим клієнтом
ORDER BY total_orders DESC                      -- Сортуємо від найактивнішого покупця
LIMIT 5;                                        -- Залишаємо Топ-5


-- 5. Розрахунок середнього чека (AOV — Average Order Value) за місяцями
SELECT
    DATE_TRUNC('month', invoice_date)::date AS order_month,
    ROUND(SUM(revenue) / COUNT(DISTINCT invoice_no), 2) AS avg_order_value
FROM clean_ecommerce_data
GROUP BY DATE_TRUNC('month', invoice_date)
ORDER BY order_month;