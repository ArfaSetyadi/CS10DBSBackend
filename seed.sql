-- Create tables for SBD Store
DROP TABLE IF EXISTS transactions;
DROP TABLE IF EXISTS items;
DROP TABLE IF EXISTS users;

CREATE TABLE IF NOT EXISTS users (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    phone VARCHAR(20),
    password VARCHAR(255) NOT NULL,
    balance INTEGER DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS items (
    id SERIAL PRIMARY KEY,
    name VARCHAR(200) NOT NULL,
    price INTEGER NOT NULL,
    stock INTEGER NOT NULL DEFAULT 0,
    image_url TEXT,
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS transactions (
    id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    item_id INTEGER NOT NULL REFERENCES items(id) ON DELETE CASCADE,
    quantity INTEGER NOT NULL,
    total INTEGER NOT NULL,
    status VARCHAR(20) DEFAULT 'pending',
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO users (name, username, email, phone, password, balance) VALUES
('Alice', 'alice', 'alice@example.com', '+1-555-0100', '$2b$10$9DtbGXv7rqf3IXw7LUCSU.3GdeBc6mnOSVqZFvajImIlWS/DW9vC.', 50000),
('Bob', 'bob', 'bob@example.com', '+1-555-0101', '$2b$10$ilibROd7gIHhlQSWQ32n0OdGzPuPYVxQzR3LMfR7WF2GglADcuUWK', 0),
('Charlie', 'charlie', 'charlie@example.com', '+1-555-0102', '$2b$10$Ep/lp/gzriH41bSOQKGCrujr6W5lUBpbdmGupAaMJzoYB2TxGTGYO', 100000);

INSERT INTO items (name, price, stock, image_url, description) VALUES
('Elite Trainer Box', 5000000, 15, 'https://www.tcgpark.com/_next/image?url=https%3A%2F%2Fapi.tcgpark.com%2Fwp-content%2Fuploads%2F2023%2F11%2Fpaldean-fates-etb.webp&w=3840&q=75', 'Premium ETB box with exclusive sleeves and cards.'),
('TCG Booster Pack', 5000000, 100, 'https://cardbot.com.au/cdn/shop/files/s-l1600_6fad2603-9032-4b8a-9ec1-b635e64d5454.jpg?v=1764735254', 'Contains 10 random cards, including one rare or higher.'),
('Pokemon DS Game', 5000000, 5, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSwpHT_nZ9OVAlhpybfXqyd7zi7mgGFytDCKw&s', 'Classic Pokémon adventure for the Nintendo DS.'),
('Oripa Mystery Pack', 5000000, 10, 'https://tcgrepublic.com/media/binary/000/612/869/612869.jpg', 'High-stakes mystery pack with a chance for legendary cards!');