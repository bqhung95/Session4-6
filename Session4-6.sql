CREATE DATABASE Management_Library_Book;
CREATE SCHEMA LB;
CREATE TABLE LB.Books(
    book_id SERIAL PRIMARY KEY,
    title TEXT NOT NULL,
    author VARCHAR(100) NOT NULL,
    category VARCHAR(20) NOT NULL,
    publish_year INT NOT NULL,
    price INT NOT NULL,
    stock INT
);

INSERT INTO LB.Books(title,author,category,publish_year,price,stock)
VALUES ('Lập tình C cơ bản','Nguyễn Văn Nam','CNTT','2018','95000','20'),
       ('Học SQL qua ví dụ','Trần Thị Hạnh','CSDL','2020','125000','12'),
       ('Lập tình C cơ bản','Nguyễn Văn Nam','CNTT','2018','95000','20'),
       ('Phân tích dữ liệu vs Python','Lê Quốc Bảo','CNTT','2022','180000',NULL),
       ('Quản trị cơ sở dữ liệu','Nguyễn Thị Minh','CSDL','2021','150000','5'),
       ('Học máy cho người mới bắt đầu','Nguyễn Văn Nam','AI','2023','220000','8'),
       ('Khoa học dữ liệu cơ bản','Nguyễn Văn Nam','AI','2023','220000',NULL);
SELECT * FROM LB.Books;

--- 1. Tăng 10% cho những sách xuất bản từ 2001 trở đi và price <200000
UPDATE LB.Books
SET price = price * 1.10
WHERE publish_year > 2021 AND price < 200000;

--- 2. Với những sách có stock IS NULL, cập nhật stock = 0
UPDATE LB.Books
SET stock = 0
WHERE stock IS NULL;


--- 3. Liệt kê danh sách thuộc chủ đề CNTT hoặc AI có giá khoảng 100000 - 250000
------ Sắp xếp giảm dần theo price, tăng dần title
SELECT b.author, b.category, b.price
FROM LB.Books AS b
WHERE b.category IN ('CNTT','AI') AND b.price BETWEEN 100000 AND 250000;

SELECT b.book_id, b.title, b.author, b.category, b. publish_year, b.price, b.stock
FROM lb.books as b
ORDER BY b.price ASC, b.title DESC;

--- 4. Tìm các sách có tiêu đề chứa từ học ( k phân biệt hoa thường )
------- Gợi ý dùng ILIKE '%học%'
SELECT LB.Books.title
FROM LB.Books
WHERE LB.Books.title ILIKE '%học%';

--- 5. Liệt kê các thể loại duy nhất ( DISTINCT ) có ít nhất 1 cuốn sách xuất bản sau năm 2020
SELECT DISTINCT lb.books.category
FROM LB.Books
WHERE LB.Books.publish_year > 2020;


--- 6. CHỉ hiển thị 2 kết quá đầu tiên, bỏ qua 1 kết quả đầu tiên ( LIMIT OFFSET )
SELECT * FROM LB.Books
LIMIT 2 OFFSET 1