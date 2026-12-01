BEGIN;

CREATE TABLE product_type (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    description TEXT
);

CREATE TABLE product (
    id SERIAL PRIMARY KEY,
    article TEXT NOT NULL UNIQUE,
    type_id INT NOT NULL REFERENCES product_type(id),
    name TEXT NOT NULL,
    description TEXT,
    image BYTEA,
    min_partner_price NUMERIC(10,2),
    package_length NUMERIC(10,2),
    package_width NUMERIC(10,2),
    package_height NUMERIC(10,2),
    weight_net NUMERIC(10,2),
    weight_gross NUMERIC(10,2),
    standard_number TEXT,
    production_time INT,
    production_cost NUMERIC(10,2)
);

CREATE TABLE material_type (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL
);

CREATE TABLE material (
    id SERIAL PRIMARY KEY,
    type_id INT NOT NULL REFERENCES material_type(id),
    name TEXT NOT NULL,
    description TEXT,
    unit TEXT,
    package_qty NUMERIC(10,2),
    image BYTEA,
    cost NUMERIC(10,2)
);

CREATE TABLE product_material (
    id SERIAL PRIMARY KEY,
    product_id INT NOT NULL REFERENCES product(id) ON DELETE CASCADE,
    material_id INT NOT NULL REFERENCES material(id),
    quantity NUMERIC(10,2) NOT NULL
);

CREATE TABLE product_price_history (
    id SERIAL PRIMARY KEY,
    product_id INT NOT NULL REFERENCES product(id),
    old_price NUMERIC(10,2),
    new_price NUMERIC(10,2),
    changed_at TIMESTAMP NOT NULL DEFAULT NOW()
);

COMMIT;
