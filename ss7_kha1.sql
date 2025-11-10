CREATE TABLE ss7_kha1.books (
    book_id SERIAL PRIMARY KEY ,
    title VARCHAR(255),
    author VARCHAR(100),
    genre VARCHAR(50),
    price DECIMAL(10, 2),
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
--1
CREATE INDEX idx_books_author ON ss7_kha1.books(author);
CREATE INDEX idx_books_genre ON ss7_kha1.books(genre);

--2
EXPLAIN ANALYSE SELECT * FROM ss7_kha1.books WHERE author ILIKE '%Rowling';
EXPLAIN ANALYSE SELECT * FROM ss7_kha1.books WHERE genre ILIKE 'Fantasy';

--3
CREATE INDEX idx_genre ON ss7_kha1.books USING btree (genre);
--
--
CREATE INDEX idx_title ON ss7_kha1.books USING gin (title);
CREATE INDEX idx_des ON ss7_kha1.books USING gin (description);

--4
CLUSTER books USING idx_books_author;