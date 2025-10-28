select * from books;
select * from authors;
select * from borrowings;

drop procedure if exists mark_book_returned(integer);
CREATE OR REPLACE PROCEDURE mark_book_returned(b_id INTEGER) AS $$
BEGIN
  UPDATE borrowings
  SET actural_return_date = CURRENT_DATE
  WHERE borrowing_id = b_id;
END;
$$ LANGUAGE plpgsql;

COMMENT ON PROCEDURE mark_book_returned(INTEGER) IS
'Обновляет запись о выдаче книги, ставя фактическую дату возврата как сегодняшнюю. Используйте для обработки возврата по идентификатору.';


CALL mark_book_returned(3);