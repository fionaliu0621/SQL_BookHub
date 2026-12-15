-- 1. 使用者資料表 (Users)
CREATE TABLE IF NOT EXISTS users (
    id            SERIAL PRIMARY KEY,
    name          VARCHAR(100) NOT NULL,
    email         VARCHAR(255) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    role          VARCHAR(10), -- 保留供舊版/fallback 相容，主角色由 user_roles 管理
    seller_bio    TEXT,
    created_at    TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE UNIQUE INDEX IF NOT EXISTS users_name_unique_idx
    ON users (LOWER(name));

-- 2. 使用者角色表 (User Roles)
CREATE TABLE IF NOT EXISTS user_roles (
    user_id    INT NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    role       VARCHAR(10) NOT NULL CHECK (role IN ('BUYER', 'SELLER')),
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    PRIMARY KEY (user_id, role)
);

-- 3. 書籍資料表 (Books)
CREATE TABLE IF NOT EXISTS books (
    id             SERIAL PRIMARY KEY,
    seller_id      INT NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    title          VARCHAR(255) NOT NULL,
    price          NUMERIC(10, 2) NOT NULL CHECK (price > 0 AND price <= 99999999.99),
    condition      VARCHAR(10) NOT NULL CHECK (condition IN ('NEW', 'LIKE_NEW', 'GOOD', 'FAIR')),
    status         VARCHAR(10) NOT NULL DEFAULT 'AVAILABLE'
                   CHECK (status IN ('AVAILABLE', 'RESERVED', 'SOLD')),
    image_url      TEXT,
    college        VARCHAR(50) NOT NULL,
    condition_note TEXT,
    created_at     TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- 4. 購物車資料表 (Cart Items)
CREATE TABLE IF NOT EXISTS cart_items (
    id         SERIAL PRIMARY KEY,
    buyer_id   INT NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    book_id    INT NOT NULL REFERENCES books(id) ON DELETE CASCADE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    CONSTRAINT cart_items_buyer_book_unique UNIQUE (buyer_id, book_id)
);

-- 5. 訂單資料表 (Checkout Orders)
CREATE TABLE IF NOT EXISTS checkout_orders (
    id             SERIAL PRIMARY KEY,
    buyer_id       INT NOT NULL REFERENCES users(id) ON DELETE RESTRICT,
    total_amount   NUMERIC(10, 2) NOT NULL CHECK (total_amount >= 0),
    payment_method VARCHAR(10) NOT NULL DEFAULT 'CARD'
                   CONSTRAINT checkout_orders_payment_method_check
                   CHECK (payment_method IN ('COD', 'CARD')),
    payment_status VARCHAR(10) NOT NULL DEFAULT 'PAID'
                   CONSTRAINT checkout_orders_payment_status_check
                   CHECK (payment_status IN ('PENDING', 'PAID')),
    card_last4     CHAR(4),
    created_at     TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- 6. 訂單明細資料表 (Checkout Order Items)
CREATE TABLE IF NOT EXISTS checkout_order_items (
    id        SERIAL PRIMARY KEY,
    order_id  INT NOT NULL REFERENCES checkout_orders(id) ON DELETE CASCADE,
    book_id   INT NOT NULL REFERENCES books(id) ON DELETE RESTRICT,
    title     VARCHAR(255) NOT NULL,
    price     NUMERIC(10, 2) NOT NULL CHECK (price >= 0),
    image_url TEXT
);

-- 7. 賣家評價資料表 (Seller Reviews)
CREATE TABLE IF NOT EXISTS seller_reviews (
    id            SERIAL PRIMARY KEY,
    order_item_id INT NOT NULL UNIQUE REFERENCES checkout_order_items(id) ON DELETE CASCADE,
    buyer_id      INT NOT NULL REFERENCES users(id) ON DELETE RESTRICT,
    seller_id     INT NOT NULL REFERENCES users(id) ON DELETE RESTRICT,
    rating        SMALLINT NOT NULL CHECK (rating BETWEEN 1 AND 5),
    comment       TEXT,
    created_at    TIMESTAMPTZ NOT NULL DEFAULT NOW()
);