INSERT INTO authors (last_name, first_name, birth_date) VALUES
('Петров', 'Алексей', '1975-06-15'),
('Сидорова', 'Мария', '1988-11-03'),
('Ivanov', 'Boris', '1960-02-21'),
('Кузнецова', 'Ольга', '1983-03-24'),
('Smith', 'John', '1979-09-17'),
('Романов', 'Сергей', '1991-12-01'),
('Kim', 'Jiho', '1970-04-12');

INSERT INTO publishers (publisher_name) VALUES
('Эксмо'),
('АСТ'),
('Penguin Books'),
('Феникс'),
('HarperCollins'),
('Просвещение'),
('Springer');

INSERT INTO books (title, author_id, publisher_id) VALUES
('Мечта программиста', 1, 1),
('SQL для новичков', 2, 2),
('Python Cookbook', 3, 3),
('Секреты работы с данными', 1, 2),
('Machine Learning Basics', 5, 5),
('Дипломная работа без стресса', 4, 4),
('Теория графов', 6, 7),
('Эффективный менеджмент', 7, 6),
('Кодирование на C++', 3, 1);

INSERT INTO readers (last_name, first_name, middle_name, address, phone_number) VALUES
('Орлов', 'Дмитрий', 'Игоревич', 'Москва, ул. Ленина, 10', '89261234567'),
('Lee', 'Anna', 'Mikhailovna', 'Санкт-Петербург, пр. Мира, 44', '89174250505'),
('Smirnova', 'Olga', 'Petrovna', 'Воронеж, ул. Пушкина, 8', '89867654321'),
('Lewis', 'Robert', 'James', 'London, Baker Street 12', '447700900123'),
('Гусева', 'Татьяна', 'Алексеевна', 'Казань, ул. Тельмана, 23', '89560098756'),
('Bon', 'Mathieu', 'Michel', 'Paris, rue Rivoli 7', '33112345678'),
('Chen', 'Ying', 'Xiao', 'Shanghai, Nanjing Rd 409', '8613800111223');

INSERT INTO borrowings (book_id, reader_id, issue_date, return_deadline, actural_return_date) VALUES
(1, 1, '2025-10-01', '2025-10-15', NULL),
(2, 1, '2025-09-20', '2025-10-04', '2025-10-04'),
(3, 2, '2025-10-05', '2025-10-20', NULL),
(4, 3, '2025-09-30', '2025-10-10', '2025-10-16'),
(5, 4, '2025-10-10', '2025-10-25', NULL),
(6, 5, '2025-09-26', '2025-10-03', '2025-10-05'),
(7, 6, '2025-10-06', '2025-10-20', '2025-10-19'),
(8, 7, '2025-10-12', '2025-10-27', NULL),
(9, 3, '2025-10-17', '2025-10-27', NULL);
