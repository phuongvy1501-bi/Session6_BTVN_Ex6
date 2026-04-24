-- Thao tác 1: Khởi tạo bảng BOOK với ràng buộc chặt chẽ
CREATE TABLE BOOK (
    MaSach CHAR(5) PRIMARY KEY,
    TenSach VARCHAR(200) NOT NULL, 
    SoLuong INT NOT NULL,
    GiaThue DECIMAL(10, 2) DEFAULT 5000.00, 
    
    CONSTRAINT chk_soluong_non_negative CHECK (SoLuong >= 0)
);

-- Thao tác 2: Hiệu chỉnh cấu trúc bảng (Thêm cột NgayNhap)
ALTER TABLE BOOK 
ADD NgayNhap DATE;
-- Thao tác 3: Thiết lập mối quan hệ Khóa ngoại (Bảng BORROW_BOOKS)
CREATE TABLE BORROW_BOOKS (
    MaMuon INT AUTO_INCREMENT PRIMARY KEY,
    MaSach CHAR(5) NOT NULL,
    NgayMuon DATETIME DEFAULT CURRENT_TIMESTAMP,
    
    CONSTRAINT fk_borrow_book 
    FOREIGN KEY (MaSach) REFERENCES BOOK(MaSach)
);

