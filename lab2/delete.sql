DELETE FROM borrowings;
DELETE FROM books;
DELETE FROM authors;
DELETE FROM publishers;
DELETE FROM readers;
TRUNCATE authors, publishers, books, readers, borrowings RESTART IDENTITY CASCADE;
