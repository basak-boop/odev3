dml.sql içeriği; 

BEGIN;

SELECT product_id, name, price FROM product
WHERE category = 'Sıcak İçecek' ORDER BY product_id;
-- önce: Çay 20.00 / Türk Kahvesi 35.00 / Latte 60.00

UPDATE product SET price = price + 5
WHERE category = 'Sıcak İçecek';

SELECT product_id, name, price FROM product
WHERE category = 'Sıcak İçecek' ORDER BY product_id;
-- sonra: Çay 25.00 / Türk Kahvesi 40.00 / Latte 65.00

INSERT INTO order_item (order_id, product_id, quantity)
VALUES (1, 999, 1);
-- beklenen hata: ERROR: insert or update on table "order_item" violates
-- foreign key constraint ... DETAIL: Key (product_id)=(999) is not present
-- in table "product".  SQLSTATE: 23503

ROLLBACK;

SELECT product_id, name, price FROM product
WHERE category = 'Sıcak İçecek' ORDER BY product_id;
-- rollback sonrası: Çay 20.00 / Türk Kahvesi 35.00 / Latte 60.00 (başa döndü)
