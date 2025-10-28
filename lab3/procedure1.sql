CREATE OR REPLACE PROCEDURE add_new_book(
  title VARCHAR,
  author_name VARCHAR,
  publisher_name VARCHAR
) AS $$
DECLARE
  aid INTEGER;
  pid INTEGER;
BEGIN
  -- Проверка автора
  SELECT author_id INTO aid FROM authors WHERE first_name = author_name OR last_name = author_name;
  IF aid IS NULL THEN
    INSERT INTO authors (first_name) VALUES (author_name) RETURNING author_id INTO aid;
  END IF;

  -- Проверка издательства (с явным указанием параметра)
  SELECT publisher_id INTO pid FROM publishers p WHERE p.publisher_name = add_new_book.publisher_name;
  IF pid IS NULL THEN
    INSERT INTO publishers (publisher_name) VALUES (publisher_name) RETURNING publisher_id INTO pid;
  END IF;

  -- Добавление книги
  INSERT INTO books (title, author_id, publisher_id) VALUES (title, aid, pid);
END;
$$ LANGUAGE plpgsql;

COMMENT ON PROCEDURE add_new_book(VARCHAR, VARCHAR, VARCHAR) IS
'Добавляет новую книгу. Если автор или издатель не существует, создает их.';



CALL add_new_book('Введение в базы данных', 'Сидорова', 'Просвещение');
CALL add_new_book('Введение в базы данных', 'уыаыва', 'Просвещ3ение');
CALL add_new_book('Data Science Best Practices', 'Kim', 'Springer');