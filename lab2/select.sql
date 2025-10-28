SELECT
    book_id,
    title,
    author_id,
    publisher_id
FROM
    books
ORDER BY
    title;

SELECT
    b.title,
    a.last_name,
    a.first_name
FROM
    books b
    JOIN authors a ON b.author_id = a.author_id
ORDER BY
    b.title;

SELECT
    br.borrowing_id,
    b.title,
    r.last_name,
    r.first_name,
    br.issue_date,
    br.return_deadline
FROM
    borrowings br
    JOIN books b ON br.book_id = b.book_id
    JOIN readers r ON br.reader_id = r.reader_id
WHERE
    br.actural_return_date IS NULL
ORDER BY
    br.return_deadline;


SELECT
    r.reader_id,
    r.last_name,
    r.first_name,
    COUNT(br.borrowing_id) AS books_borrowed
FROM
    readers r
    LEFT JOIN borrowings br ON r.reader_id = br.reader_id
GROUP BY
    r.reader_id,
    r.last_name,
    r.first_name
ORDER BY
    books_borrowed DESC;


SELECT
    r.reader_id,
    r.last_name,
    r.first_name,
    COUNT(br.borrowing_id) AS books_borrowed
FROM
    readers r
    JOIN borrowings br ON r.reader_id = br.reader_id
GROUP BY
    r.reader_id,
    r.last_name,
    r.first_name
HAVING
    COUNT(br.borrowing_id) > 1
ORDER BY
    books_borrowed DESC;
