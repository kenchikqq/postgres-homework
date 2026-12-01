BEGIN;
INSERT INTO product_type (name, description) VALUES
('Декоративные панели', 'Панели для внутренней отделки'),
('Декоративные элементы', 'Элементы оформления интерьера');
INSERT INTO material_type (name) VALUES ('Древесные материалы'), ('Лакокрасочные материалы');
INSERT INTO product (article, type_id, name, description, min_partner_price, package_length, package_width, package_height, weight_net, weight_gross, standard_number, production_time, production_cost) VALUES
('PANEL-001', 1, 'Панель дуб', 'Декоративная панель с покрытием под дуб', 1200.00, 100.00, 30.00, 5.00, 2.50, 2.80, 'Учебный стандарт', 60, 800.00),
('DECOR-001', 2, 'Декоративная планка', 'Планка для отделки интерьера', 450.00, 100.00, 10.00, 3.00, 0.80, 1.00, 'Учебный стандарт', 30, 250.00);
INSERT INTO material (type_id, name, description, unit, package_qty, cost) VALUES
(1, 'Плита МДФ', 'Основа для декоративных изделий', 'м²', 1.00, 500.00),
(2, 'Лак', 'Защитное покрытие', 'л', 1.00, 600.00);
INSERT INTO product_material (product_id, material_id, quantity) VALUES
(1, 1, 0.30), (1, 2, 0.10), (2, 1, 0.10), (2, 2, 0.05);
INSERT INTO product_price_history (product_id, old_price, new_price, changed_at) VALUES
(1, 1100.00, 1200.00, '2026-01-15 10:00:00');
COMMIT;
