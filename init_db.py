import sqlite3
import os

def init_database():
    print("🔄 Đang khởi tạo cơ sở dữ liệu SQLite...")
    
    # Tạo thư mục database nếu chưa có
    if not os.path.exists('database'):
        os.makedirs('database')
        
    conn = sqlite3.connect("database/smart_menu_db.db")
    cursor = conn.cursor()
    
    # 1. Đọc và chạy file cấu trúc bảng
    with open("database/schema/schema_sqlite.sql", "r", encoding="utf-8") as f:
        cursor.executescript(f.read())
        
    # 2. Kiểm tra xem đã có món ăn chưa, nếu chưa thì nạp dữ liệu chạy thử (INSERT)
    cursor.execute("SELECT COUNT(*) FROM menu")
    if cursor.fetchone()[0] == 0:
        print("📥 Đang nạp dữ liệu món ăn chạy thử vào mẫu...")
        # Lệnh insert mẫu ngắn gọn, bạn có thể bổ sung đầy đủ các món từ file quanly.docx vào đây
        menu_inserts = """
        INSERT INTO tables (id, name) VALUES (1, 'Bàn 1'), (2, 'Bàn 2'), (3, 'Bàn 3');
        INSERT INTO menu (id, type, name, price, stock) VALUES 
        (101, 'main', 'BÚN BÒ HUẾ', 69000, 50),
        (102, 'main', 'CƠM TẤM SƯỜN', 69000, 50),
        (201, 'drink', 'TRÀ ĐÀO CAM SẢ', 35000, 60);
        """
        cursor.executescript(menu_inserts)
        print("✅ Đã nạp dữ liệu chạy thử thành công!")
    else:
        print("✨ Cơ sở dữ liệu đã có sẵn dữ liệu.")
        
    conn.commit()
    conn.close()
    print("🎉 Hoàn tất chuẩn bị Database!")

if __name__ == "__main__":
    init_database()