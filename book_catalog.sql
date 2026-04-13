CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    full_name VARCHAR(255),
    email VARCHAR(255),
    login VARCHAR(100),
    password VARCHAR(255),
    role VARCHAR(50),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE books (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255),
    description TEXT,
    user_id INTEGER,
    FOREIGN KEY (user_id) REFERENCES users(id)
);
CREATE TABLE book_loans (
    id SERIAL PRIMARY KEY,
    user_id INTEGER,
    book_id INTEGER,
    loan_date DATE,
    FOREIGN KEY (user_id) REFERENCES users(id),
    FOREIGN KEY (book_id) REFERENCES books(id)
);
INSERT INTO users (full_name, email, login, password, role)
VALUES
('Александров Игорь Сергеевич', 'igor@mail.ru', 'igor123', '123456', 'user'),
('Коваленко Марина Викторовна', 'marina@mail.ru', 'marina123', '123456', 'admin'),
('Петренко Олег Андреевич', 'oleg@mail.ru', 'oleg123', '123456', 'user'),
('Бондарь Екатерина Павловна', 'katya@mail.ru', 'katya123', '123456', 'user'),
('Мельник Артём Игоревич', 'artem@mail.ru', 'artem123', '123456', 'user');
SELECT * FROM users;

INSERT INTO books (title, description, user_id)
VALUES
('Мастер и Маргарита', 'Роман Михаила Булгакова о добре и зле, любви и предательстве, с элементами мистики и сатиры.', 1),

('Преступление и наказание', 'Психологический роман Фёдора Достоевского о студенте, совершившем преступление и переживающем внутренний конфликт.', 2),

('Гарри Поттер и философский камень', 'Первая книга о юном волшебнике Гарри Поттере, который узнаёт о своём предназначении.', 3),

('Хоббит, или Туда и обратно', 'Приключенческая история о путешествии хоббита Бильбо Бэггинса в мир драконов и сокровищ.', 4),

('Три товарища', 'Роман Эриха Марии Ремарка о дружбе, любви и жизни в послевоенной Германии.', 5);
SELECT * FROM books;

INSERT INTO book_loans (user_id, book_id, loan_date)
VALUES
(1, 1, CURRENT_DATE),
(2, 2, CURRENT_DATE),
(3, 3, CURRENT_DATE),
(4, 4, CURRENT_DATE),
(5, 5, CURRENT_DATE),
(1, 3, CURRENT_DATE);

SELECT 
    users.full_name,
    books.title,
    book_loans.loan_date
FROM book_loans
JOIN users ON users.id = book_loans.user_id
JOIN books ON books.id = book_loans.book_id;

DROP TABLE IF EXISTS book_loans;
DROP TABLE IF EXISTS books;
DROP TABLE IF EXISTS users;