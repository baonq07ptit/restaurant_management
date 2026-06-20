from flask import Flask, request, jsonify, render_template
import sqlite3
import json

app = Flask(__name__) # Giữ nguyên cấu hình load index.html tại thư mục gốc của bạn

# Hàm kết nối tới SQLite cục bộ (Đã test chạy mượt mọi lúc mọi nơi)
def get_db_connection():
    conn = sqlite3.connect("database/smart_menu_db.db")
    conn.row_factory = sqlite3.Row  # Trả về kết quả dạng Dictionary giống MySQL cursor(dictionary=True)
    return conn

# 1. API: Lấy danh sách món ăn đổ ra giao diện HTML
@app.route('/api/menu', methods=['GET'])
def get_menu():
    conn = get_db_connection()
    cursor = conn.cursor()
    cursor.execute("SELECT * FROM menu")
    menu_data = [dict(row) for row in cursor.fetchall()]
    cursor.close()
    conn.close()
    return jsonify(menu_data)

# 2. API: Tiếp nhận Đơn hàng mới gửi từ nút "XÁC NHẬN ĐÃ CHUYỂN"
@app.route('/api/orders', methods=['POST'])
def create_order():
    data = request.json
    table_id = data.get('table_id')
    total_amount = data.get('total_amount')
    global_note = data.get('global_note')
    cart_items = data.get('cart') 

    conn = get_db_connection()
    cursor = conn.cursor()
    try:
        # LƯU Ý: Đổi placeholder '%s' của MySQL thành '?' của SQLite
        query_order = "INSERT INTO orders (table_id, total_amount, global_note) VALUES (?, ?, ?)"
        cursor.execute(query_order, (table_id, total_amount, global_note))
        order_id = cursor.lastrowid # Lấy ID đơn hàng tự động tăng vừa sinh ra

        # Duyệt vòng lặp cart để thêm chi tiết đơn hàng & trừ kho hàng
        for item in cart_items:
            query_detail = "INSERT INTO order_details (order_id, menu_id, quantity, price) VALUES (?, ?, ?, ?)"
            cursor.execute(query_detail, (order_id, item['id'], item['quantity'], item['price']))
            
            # Khấu trừ số lượng tồn kho
            query_update_stock = "UPDATE menu SET stock = stock - ? WHERE id = ?"
            cursor.execute(query_update_stock, (item['quantity'], item['id']))

        # Cập nhật trạng thái bàn ăn (Nếu có chọn bàn)
        if table_id:
        # Đảm bảo dùng đúng tên cột 'isOccupied' và 'id' như trong schema_sqlite.sql
            query_table = "UPDATE tables SET isOccupied = 1 WHERE id = ?"
            cursor.execute(query_table, (table_id,))



        conn.commit()
        return jsonify({"status": "success", "message": "Đơn hàng đã được lưu vào SQLite!", "order_id": order_id}), 201

    except Exception as e:
        conn.rollback()
        return jsonify({"status": "error", "message": str(e)}), 500
    finally:
        cursor.close()
        conn.close()

# Route hiển thị giao diện chính
@app.route('/')
def index():
    return render_template('index.html')

if __name__ == '__main__':
    # Chạy ứng dụng tại cổng 5000 cục bộ
    app.run(debug=True, port=5000)