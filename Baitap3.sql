CREATE TABLE IF NOT EXISTS CUSTOMERS (
    CustomerID INT PRIMARY KEY AUTO_INCREMENT,
    FullName VARCHAR(100) NOT NULL,
    Email VARCHAR(100) NOT NULL UNIQUE,
    Age INT CHECK (Age >= 0)
);
CREATE TABLE ORDERS (
    OrderID INT PRIMARY KEY AUTO_INCREMENT,
    OrderDate DATE DEFAULT (CURRENT_DATE),
    TotalAmount DECIMAL(10,2) NOT NULL CHECK (TotalAmount >= 0),
    CustomerID INT NOT NULL,

    CONSTRAINT fk_customer
    FOREIGN KEY (CustomerID)
    REFERENCES CUSTOMERS(CustomerID)
);

--  Input (dữ liệu cần lưu)
-- OrderID → mã đơn → INT
-- OrderDate → ngày đặt → DATE/DATETIME
-- TotalAmount → tổng tiền → DECIMAL
-- CustomerID → mã khách → INT
--  Ràng buộc cần có
-- OrderID → PRIMARY KEY + AUTO_INCREMENT
-- OrderDate → DEFAULT CURRENT_DATE (tự lấy ngày hiện tại nếu không nhập)
-- TotalAmount → NOT NULL, >= 0
-- CustomerID → FOREIGN KEY (bắt buộc phải tồn tại trong CUSTOMERS)
-- Tất cả cột quan trọng → NOT NULL