-- 1. Извлечение года, месяца и дня
SELECT 
    id, 
    date, 
    YEAR(date) AS order_year, 
    MONTH(date) AS order_month, 
    DAY(date) AS order_day 
FROM hw3.orders;

-- 2. Добавление одного дня к дате
SELECT 
    id, 
    date, 
    DATE_ADD(date, INTERVAL 1 DAY) AS next_day_date 
FROM hw3.orders;

-- 3. Получение UNIX Timestamp
SELECT 
    id, 
    date, 
    UNIX_TIMESTAMP(date) AS unix_seconds 
FROM hw3.orders;

-- 4. Подсчет строк в заданном промежутке времени
SELECT COUNT(*) AS total_orders
FROM hw3.orders 
WHERE date BETWEEN '1996-07-10 00:00:00' AND '1996-10-08 00:00:00';

-- 5. Формирование JSON-объекта
SELECT 
    id, 
    date, 
    JSON_OBJECT('id', id, 'date', date) AS order_json 
FROM hw3.orders;