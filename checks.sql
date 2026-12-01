SELECT p.article, p.name, pt.name AS product_type, p.min_partner_price
FROM product p JOIN product_type pt ON pt.id = p.type_id ORDER BY p.id;

SELECT p.name AS product, m.name AS material, pm.quantity, m.unit
FROM product_material pm JOIN product p ON p.id = pm.product_id
JOIN material m ON m.id = pm.material_id ORDER BY p.id, m.id;

SELECT p.article, h.old_price, h.new_price, h.changed_at
FROM product_price_history h JOIN product p ON p.id = h.product_id ORDER BY h.changed_at;

SELECT 'product_type' AS table_name, count(*) FROM product_type
UNION ALL SELECT 'product', count(*) FROM product
UNION ALL SELECT 'material_type', count(*) FROM material_type
UNION ALL SELECT 'material', count(*) FROM material
UNION ALL SELECT 'product_material', count(*) FROM product_material
UNION ALL SELECT 'product_price_history', count(*) FROM product_price_history;
