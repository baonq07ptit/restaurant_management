-- Giả lập Đơn hàng 1: Phục vụ tại Bàn 2, tổng tiền 173,000 VND
INSERT INTO orders (order_id, table_id, total_amount, payment_method, global_note, status) VALUES
(1, 2, 173000, 'Chuyển khoản QR', 'Ít hành phở bò', 'Thành công');

-- Chi tiết đơn hàng 1 (1 Bún bò huế + 1 Phở Hà Nội + 1 Cà phê muối)
INSERT INTO order_details (order_id, menu_id, quantity, price) VALUES
(1, 101, 1, 69000),
(1, 103, 1, 59000),
(1, 202, 1, 30000);


-- Giả lập Đơn hàng 2: Khách mua mang về (table_id = NULL), tổng tiền 104,000 VND
INSERT INTO orders (order_id, table_id, total_amount, payment_method, global_note, status) VALUES
(2, NULL, 104000, 'Chuyển khoản QR', 'Mang về, cho thêm đũa thìa', 'Thành công');

-- Chi tiết đơn hàng 2 (1 Cơm tấm sườn + 1 Nước ép cam)
INSERT INTO order_details (order_id, menu_id, quantity, price) VALUES
(2, 102, 1, 69000),
(2, 203, 1, 35000);