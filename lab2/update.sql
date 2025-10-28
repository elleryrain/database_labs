UPDATE authors
SET last_name = 'Новиков'
WHERE author_id = 1;

UPDATE publishers
SET publisher_name = 'Новое издательство'
WHERE publisher_id = 2;

UPDATE books
SET title = 'Современный SQL',
    author_id = 3
WHERE book_id = 4;

UPDATE readers
SET address = 'Новосибирск, ул. Красный проспект, 1',
    phone_number = '89870000000'
WHERE reader_id = 5;

UPDATE borrowings
SET actural_return_date = '2025-10-30'
WHERE borrowing_id = 2;

UPDATE books
SET publisher_id = 4
WHERE author_id = 1;
