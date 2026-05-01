-- TechShop Database Initialization Script
-- Run: mysql -u root -p < database/init.sql

CREATE DATABASE IF NOT EXISTS techshop CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE techshop;

-- --------------------------------------------------------
-- Table: users
-- --------------------------------------------------------
CREATE TABLE IF NOT EXISTS users (
    id          INT AUTO_INCREMENT PRIMARY KEY,
    username    VARCHAR(50)  NOT NULL,
    email       VARCHAR(100) NOT NULL UNIQUE,
    password    VARCHAR(255) NOT NULL,
    role        ENUM('USER') NOT NULL DEFAULT 'USER',
    created_at  TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- --------------------------------------------------------
-- Table: categories
-- --------------------------------------------------------
CREATE TABLE IF NOT EXISTS categories (
    id   INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    icon VARCHAR(50)  NOT NULL DEFAULT 'box'
);

-- --------------------------------------------------------
-- Table: products
-- --------------------------------------------------------
CREATE TABLE IF NOT EXISTS products (
    id          INT AUTO_INCREMENT PRIMARY KEY,
    name        VARCHAR(200) NOT NULL,
    description TEXT,
    price       DECIMAL(12, 2) NOT NULL,
    stock       INT NOT NULL DEFAULT 0,
    category_id INT,
    FOREIGN KEY (category_id) REFERENCES categories(id) ON DELETE SET NULL
);

-- --------------------------------------------------------
-- Table: cart
-- --------------------------------------------------------
CREATE TABLE IF NOT EXISTS cart (
    user_id    INT NOT NULL,
    product_id INT NOT NULL,
    quantity   INT NOT NULL DEFAULT 1,
    PRIMARY KEY (user_id, product_id),
    FOREIGN KEY (user_id)    REFERENCES users(id)    ON DELETE CASCADE,
    FOREIGN KEY (product_id) REFERENCES products(id) ON DELETE CASCADE
);

-- --------------------------------------------------------
-- Table: orders
-- --------------------------------------------------------
CREATE TABLE IF NOT EXISTS orders (
    id         INT AUTO_INCREMENT PRIMARY KEY,
    user_id    INT NOT NULL,
    status     ENUM('PENDING','PROCESSING','SHIPPED','DELIVERED','CANCELLED') NOT NULL DEFAULT 'PENDING',
    total      DECIMAL(12, 2) NOT NULL DEFAULT 0.00,
    address    VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);

-- --------------------------------------------------------
-- Table: order_items
-- --------------------------------------------------------
CREATE TABLE IF NOT EXISTS order_items (
    id         INT AUTO_INCREMENT PRIMARY KEY,
    order_id   INT NOT NULL,
    product_id INT NOT NULL,
    quantity   INT NOT NULL,
    unit_price DECIMAL(12, 2) NOT NULL,
    FOREIGN KEY (order_id)   REFERENCES orders(id)   ON DELETE CASCADE,
    FOREIGN KEY (product_id) REFERENCES products(id) ON DELETE RESTRICT
);

-- --------------------------------------------------------
-- Seed data
-- --------------------------------------------------------
INSERT INTO categories (name, icon) VALUES
('Электроника',   'cpu'),
('Ноутбуки',      'laptop'),
('Смартфоны',     'smartphone'),
('Аксессуары',    'headphones'),
('Книги',         'book-open'),
('Спорт',         'activity');

INSERT INTO products (name, description, price, stock, category_id) VALUES
('MacBook Pro 14"',      'Ноутбук Apple M3 Pro, 18 ГБ RAM, 512 ГБ SSD — флагман для профессионалов',              149990.00, 12, 2),
('Dell XPS 15',          'Intel Core i7-13700H, 32 ГБ DDR5, RTX 4060, OLED 3.5K дисплей',                        124990.00, 8,  2),
('ASUS ROG Strix G16',   'Игровой ноутбук: Ryzen 9 7945HX, RTX 4070, 165 Гц QHD+',                               109990.00, 5,  2),
('iPhone 15 Pro',        '6.1" Super Retina XDR, чип A17 Pro, титановый корпус, USB‑C',                            99990.00, 20, 3),
('Samsung Galaxy S24 Ultra','6.8" Dynamic AMOLED 2X, Snapdragon 8 Gen 3, 200 Мп камера, S Pen',                   89990.00, 15, 3),
('Google Pixel 8',       'Tensor G3, 7 лет обновлений, лучший ИИ-фотограф в классе',                              59990.00, 10, 3),
('Sony WH-1000XM5',      'Топовое шумоподавление, 30 ч автономной работы, LDAC',                                   29990.00, 30, 4),
('iPad Air 11"',         'M2, 10.9" Liquid Retina, поддержка Apple Pencil Pro',                                    69990.00, 18, 1),
('Logitech MX Master 3S','Беспроводная мышь 8К точек/дюйм, магнитный MagSpeed скролл',                              8990.00, 50, 4),
('Keychron K2 Pro',      'Механическая клавиатура TKL, Bluetooth 5.1, горячая замена переключателей',              11990.00, 25, 4),
('Чистый код',           'Роберт Мартин — как писать читаемый, поддерживаемый код',                                 2490.00, 40, 5),
('Паттерны проектирования','GoF — 23 классических паттерна с подробным разбором',                                   2290.00, 35, 5),
('Гири 16 кг',           'Чугунные гири с виниловым покрытием, набор для тренировок',                               3490.00, 20, 6),
('Фитнес-браслет Fitbit Charge 6','GPS, ЭКГ, SpO2, 7 дней без зарядки, совместим с Android и iOS',                 14990.00, 22, 1),
('Xiaomi 23" монитор',   'IPS, 2560×1440, 165 Гц, 1 мс GTG, AMD FreeSync Premium',                                19990.00, 14, 1);
