-- 1. Bảng Sơ đồ bàn ăn
CREATE TABLE IF NOT EXISTS tables (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT NOT NULL,
    isOccupied BOOLEAN DEFAULT 0, -- SQLite dùng 0 (False) và 1 (True)
    note TEXT
);

-- 2. Bảng Danh mục Thực đơn
CREATE TABLE IF NOT EXISTS menu (
    id INTEGER PRIMARY KEY,
    type TEXT CHECK(type IN ('main', 'drink', 'dessert')) NOT NULL, -- Thay thế cho ENUM
    name TEXT NOT NULL,
    price INTEGER NOT NULL,
    img TEXT,
    stock INTEGER DEFAULT 0,
    status TEXT DEFAULT 'Còn hàng'
);

-- 3. Bảng Quản lý Đơn hàng chung
CREATE TABLE IF NOT EXISTS orders (
    order_id INTEGER PRIMARY KEY AUTOINCREMENT,
    table_id INTEGER,
    total_amount INTEGER NOT NULL,
    payment_method TEXT DEFAULT 'Chuyển khoản QR',
    transaction_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    status TEXT DEFAULT 'Thành công',
    global_note TEXT,
    FOREIGN KEY (table_id) REFERENCES tables(id) ON DELETE SET NULL
);

-- 4. Bảng Chi tiết từng món trong Đơn hàng
CREATE TABLE IF NOT EXISTS order_details (
    detail_id INTEGER PRIMARY KEY AUTOINCREMENT,
    order_id INTEGER,
    menu_id INTEGER,
    quantity INTEGER NOT NULL,
    price INTEGER NOT NULL,
    FOREIGN KEY (order_id) REFERENCES orders(order_id) ON DELETE CASCADE,
    FOREIGN KEY (menu_id) REFERENCES menu(id)
);