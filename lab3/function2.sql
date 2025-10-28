

CREATE OR REPLACE FUNCTION overdue_books_count(reader_id INTEGER)
RETURNS INTEGER AS $$
DECLARE
  cnt INTEGER := 0;
BEGIN
  SELECT COUNT(*) INTO cnt
  FROM borrowings b
  WHERE b.reader_id = overdue_books_count.reader_id AND (
    (b.actural_return_date IS NULL AND CURRENT_DATE > b.return_deadline) OR
    (b.actural_return_date > b.return_deadline)
  );
  RETURN cnt;
END;
$$ LANGUAGE plpgsql;

COMMENT ON FUNCTION overdue_books_count(INTEGER) IS
'Возвращает количество просроченных книг у заданного читателя. Проверяет, где дата возврата отсутствует или фактическая дата возврата превышает дедлайн.';



SELECT overdue_books_count(1);
SELECT overdue_books_count(5);
