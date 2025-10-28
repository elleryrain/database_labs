CREATE OR REPLACE FUNCTION get_books_by_author(author_name VARCHAR)
RETURNS TABLE(book_id INT, title VARCHAR, publisher_name VARCHAR) AS $$
BEGIN
  RETURN QUERY
    SELECT b.book_id, b.title, p.publisher_name
    FROM books b
    JOIN authors a ON b.author_id = a.author_id
    JOIN publishers p ON b.publisher_id = p.publisher_id
    WHERE a.first_name = author_name OR a.last_name = author_name;
END;
$$ LANGUAGE plpgsql;

COMMENT ON FUNCTION get_books_by_author(VARCHAR) IS
'Возвращает список книг, написанных автором с заданным именем. Использует объединение books, authors и publishers. Аргумент author_name — имя или фамилия автора.';

SELECT get_books_by_author('Kim');
SELECT get_books_by_author('Романов');