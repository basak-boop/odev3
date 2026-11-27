sorgular.sql içeriği

-- Q1: 50 TL'den pahalı ürünler nelerdir, en pahalıdan en ucuza?
-- Ne işe yarar: Kafenin "pahalı" ürünlerini fiyat sırasıyla görmek için.
SELECT name, price
FROM product
WHERE price > 50
ORDER BY price DESC;
-- Club Sandviç 90.00 / Cheesecake 85.00 / Tost 70.00 / Latte 60.00

-- Q2: YBS bölümündeki müşteriler kimlerdir, alfabetik sırayla?
-- Ne işe yarar: Belirli bir bölümdeki müşteri listesini almak için.
SELECT full_name
FROM customer
WHERE department = 'YBS'
ORDER BY full_name;
-- Ayşe Demir / Elif Yıldız / Emre Şahin / Mehmet Kaya

-- Q3: Her siparişin numarası, tarihi ve müşterinin adı nedir?
-- Ne işe yarar: Siparişleri kime ait olduklarıyla birlikte listelemek için.
SELECT o.order_id, o.order_date, c.full_name
FROM orders o
INNER JOIN customer c ON o.customer_id = c.customer_id
ORDER BY o.order_id;
-- 12 satır (sipariş 1..12), örn: 1 | 2026-11-02 | Ayşe Demir

-- Q4: Her sipariş kalemindeki ürün adı ve miktarı nedir?
-- Ne işe yarar: Sipariş detaylarını ürün adıyla okunabilir hale getirmek için.
SELECT oi.order_id, p.name, oi.quantity
FROM order_item oi
INNER JOIN product p ON oi.product_id = p.product_id
ORDER BY oi.order_id, p.name;
-- 25 satır, örn: 1 | Latte | 1

-- Q5: Her müşterinin kaç siparişi var, müşteri adıyla birlikte?
-- Ne işe yarar: En sık sipariş veren müşterileri görmek için.
SELECT c.full_name, COUNT(o.order_id) AS siparis_sayisi
FROM customer c
INNER JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.full_name
ORDER BY siparis_sayisi DESC;
-- Ayşe Demir 3, Mehmet Kaya 2, Elif Yıldız 2, Zeynep Aksoy 2, Can Arslan 1, Burak Çelik 1, Selin Öztürk 1
-- NOT: Emre Şahin'in hiç siparişi yok, INNER JOIN ile listede görünmez.
-- (0 siparişi de göstermek istersen LEFT JOIN + COALESCE(COUNT(o.order_id),0) kullan.)

-- Q6: Kategoriye göre ortalama ürün fiyatı nedir?
-- Ne işe yarar: Hangi kategorinin genelde daha pahalı olduğunu görmek için.
SELECT category, ROUND(AVG(price), 2) AS ortalama_fiyat
FROM product
GROUP BY category
ORDER BY ortalama_fiyat DESC;
-- Tatlı 85.00, Sandviç 80.00, Sıcak İçecek 38.33, Soğuk İçecek 35.00
