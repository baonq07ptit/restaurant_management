CREATE DATABASE IF NOT EXISTS smart_menu_db;
USE smart_menu_db;

-- 1. Bảng Sơ đồ bàn ăn (Đã sửa trùng khớp với thuộc tính isOccupied của bạn)
CREATE TABLE IF NOT EXISTS tables (
    id INT PRIMARY KEY AUTO_INCREMENT, -- Đồng bộ tên thuộc tính id
    name VARCHAR(50) NOT NULL,          -- Tên bàn (Bàn 1, Bàn 2...)
    isOccupied BOOLEAN DEFAULT FALSE,  -- Chuyển thành kiểu Boolean đúng theo JS của bạn
    note TEXT                          -- Ghi chú riêng của từng bàn
);

-- 2. Bảng Danh mục Thực đơn (Đã bổ sung cột type và img độ dài lớn chứa link ảnh)
CREATE TABLE IF NOT EXISTS menu (
    id INT PRIMARY KEY,                -- Đồng bộ mã món 101, 102, 201...
    type ENUM('main', 'drink', 'dessert') NOT NULL, -- Phân loại chuẩn theo hàm filterMenu của bạn
    name VARCHAR(255) NOT NULL,
    price INT NOT NULL,
    img TEXT,                          -- Dùng kiểu TEXT thay vì VARCHAR để chứa link ảnh siêu dài thoải mái
    stock INT DEFAULT 0,               -- Số lượng kho hàng
    status VARCHAR(50) DEFAULT 'Còn hàng'
);

-- 3. Bảng Quản lý Đơn hàng chung (Orders)
CREATE TABLE IF NOT EXISTS orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    table_id INT,                      -- ID bàn gọi món (để trống nếu mang về)
    total_amount INT NOT NULL,          -- Tổng tiền đơn hàng
    payment_method VARCHAR(50) DEFAULT 'Chuyển khoản QR',
    transaction_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(50) DEFAULT 'Thành công',
    global_note TEXT,                  -- Lưu text từ textarea "Ghi chú / khác" của bạn
    FOREIGN KEY (table_id) REFERENCES tables(id) ON DELETE SET NULL
);

-- 4. Bảng Chi tiết từng món trong Đơn hàng (Order Details)
CREATE TABLE IF NOT EXISTS order_details (
    detail_id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT,
    menu_id INT,
    quantity INT NOT NULL,
    price INT NOT NULL,
    FOREIGN KEY (order_id) REFERENCES orders(order_id) ON DELETE CASCADE,
    FOREIGN KEY (menu_id) REFERENCES menu(id)
);

-- 5. Bảng Lịch sử Doanh thu (Đã cấu hình JSON để lưu mảng stock_snapshot khi chốt ngày)
CREATE TABLE IF NOT EXISTS historical_revenue (
    id INT PRIMARY KEY AUTO_INCREMENT,
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    daily_total_revenue INT NOT NULL,
    stock_snapshot JSON                -- Lưu trữ mảng snapshot kho ngày cũ dạng JSON text
);