CREATE TABLE authors (
    id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    birth_year INT,
    nationality VARCHAR(50)
);

CREATE TABLE books (
    id INT PRIMARY KEY AUTO_INCREMENT,
    book_name VARCHAR(150) NOT NULL,
    category VARCHAR(50),
    author_id INT,
    price DECIMAL(10,2) CHECK (price > 0),
    publish_year INT,
    FOREIGN KEY (author_id) REFERENCES authors(id)
);

CREATE TABLE customers (
    id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(15) UNIQUE,
    registration_date DATE DEFAULT (CURRENT_DATE)
);

-- Thêm tác giả
INSERT INTO authors (full_name, birth_year, nationality)
VALUES ('Nguyễn Nhật Ánh', 1955, 'Việt Nam'),
       ('J.K. Rowling', 1965, 'Anh'),
       ('Haruki Murakami', 1949, 'Nhật Bản');

-- Thêm sách
INSERT INTO books (book_name, category, author_id, price, publish_year)
VALUES ('Mắt Biếc', 'Tiểu thuyết', 1, 95000, 1990),
       ('Harry Potter và Hòn đá Phù thủy', 'Fantasy', 2, 150000, 1997),
       ('Harry Potter và Phòng chứa bí mật', 'Fantasy', 2, 160000, 1998),
       ('Rừng Na Uy', 'Tiểu thuyết', 3, 120000, 1987),
       ('Kafka bên bờ biển', 'Huyền ảo', 3, 130000, 2002),
       ('Cho tôi xin một vé đi tuổi thơ', 'Thiếu nhi', 1, 80000, 2008),
       ('Tôi thấy hoa vàng trên cỏ xanh', 'Thiếu nhi', 1, 90000, 2010),
       ('Harry Potter và Tên tù nhân Azkaban', 'Fantasy', 2, 170000, 1999);

-- Thêm khách hàng
INSERT INTO customers (full_name, email, phone)
VALUES ('Phúc Trần', 'phuc@gmail.com', '0909123456'),
       ('Lan Nguyễn', 'lan@gmail.com', '0909988776'),
       ('Minh Lê', 'minh@gmail.com', '0912345678'),
       ('Hà Phạm', 'ha@gmail.com', '0934567890'),
       ('Tuấn Đỗ', 'tuan@example.com', '0945678901');


INSERT INTO customers (full_name, email, phone)
VALUES ('Khánh Vũ', 'phuc@gmail.com', '0987654321');

SELECT book_name, category, price
FROM books
WHERE category = 'Trinh thám' AND price < 100000;

SELECT full_name, email
FROM customers
WHERE email LIKE '%@gmail.com';

SELECT book_name, price
FROM books
ORDER BY price DESC
LIMIT 3;

UPDATE books
SET price = price * 0.9
WHERE publish_year < 2020;
