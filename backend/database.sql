CREATE TABLE products (
    id        INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name      VARCHAR(100) NOT NULL UNIQUE,
    category  VARCHAR(50) NOT NULL,
    price     NUMERIC(8,2) NOT NULL CHECK (price > 0),
    image     VARCHAR(100)
);

CREATE TABLE bookings (
    id            INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name          VARCHAR(100) NOT NULL,
    booking_date  DATE NOT NULL,
    guests        INTEGER NOT NULL CHECK (guests > 0),
    created_at    TIMESTAMP NOT NULL DEFAULT now()
);

INSERT INTO products (name, category, price, image)
VALUES
    ('Еспресо', 'Кава', 45, 'espresso'),
    ('Капучино', 'Кава', 70, 'cappuccino'),
    ('Лате', 'Кава', 80, 'latte'),
    ('Матча', 'Напої', 95, 'matcha'),
    ('Лимонад', 'Напої', 75, 'lemonade'),
    ('Чизкейк', 'Десерти', 110, 'cheesecake'),
    ('Круасан', 'Десерти', 65, 'croissant');