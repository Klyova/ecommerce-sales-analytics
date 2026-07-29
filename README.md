# 📊 E-Commerce Sales Analytics Dashboard

Інтерактивний аналітичний дашборд для дослідження продажів інтернет-магазину. Проєкт охоплює повний цикл роботи з даними: від первинного очищення та агрегації в PostgreSQL до побудови веб-дашборду.

📌 **Live Demo:** https://klyova.github.io/ecommerce-sales-analytics/

---

## 🛠 Стек технологій
* **Database:** PostgreSQL
* **Frontend / Visualization:** Chart.js, HTML5, Tailwind CSS
* **Source Dataset:** [Kaggle - Online Retail Dataset](https://www.kaggle.com/datasets/carrie1/ecommerce-data/data)

---

## 📂 Структурний процес розробки

1. **Data Cleaning (`sql/01_data_cleaning.sql`):**
    * Створення VIEW `clean_ecommerce_data`.
    * Фільтрація скасованих замовлень (транзакції `InvoiceNo` з префіксом 'C').
    * Видалення аномальних та безкоштовних позицій (`Quantity <= 0` або `UnitPrice <= 0`).
    * Очищення від записів без ідентифікатора клієнта (`CustomerID IS NOT NULL`).

2. **Core Analytics (`sql/02_basic_analytics.sql`):**
    * Розрахунок загальних показників продажів та популярності товарів.
    * Географічний розпил виручки (без врахування домашнього ринку UK).
    * Щомісячний моніторинг динаміки замовлень, доходу та середнього чека (AOV).

3. **Dashboard & Visualization (`index.html`):**
    * Адаптивний темний UI на Tailwind CSS.
    * Інтерактивні графіки Chart.js з форматуванням підказок (Tooltips) та подвійними осями Y.

---

## 💡 Основні бізнес-висновки (Key Insights)
* **Сезонність:** Пік продажів припадає на листопад ($1.16M виручки) через підготовку до новорічних свят.
* **Топ ринки:** Найбільшими міжнародними ринками за виручкою є Нідерланди, Ірландія та Німеччина.
* **B2B Покупці:** Постійні клієнти генерують стабільний потік чеків, демонструючи високий retention.