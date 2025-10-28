drop table if exists authors;
create table authors (
	author_id serial primary key,
	last_name character varying(50),
	first_name character varying(50),
	birth_date date
);

drop table if exists publishers;
create table publishers (
	publisher_id serial primary key,
	publisher_name character varying(100)
);

drop table if exists books;
create table books (
	book_id serial primary key,
	title character varying(100),
	author_id integer
		references authors(author_id),
	publisher_id integer
		references publishers(publisher_id)
);

drop table if exists readers;
create table readers (
	reader_id serial primary key,
	last_name character varying(100),
	first_name character varying(100),
	middle_name character varying(100),
	address text,
	phone_number character varying(20)
);

drop table if exists borrowings;
create table borrowings (
	borrowing_id serial primary key,
	book_id integer
		references books(book_id),
	reader_id integer
		references readers(reader_id),
	issue_date date,
	return_deadline date,
	actural_return_date date
);


create index idx_readers_last_name on readers(last_name);
create index idx_readers_phone_number on readers(phone_number);

CREATE INDEX idx_books_author_id ON books(author_id);
CREATE INDEX idx_books_publisher_id ON books(publisher_id);
CREATE INDEX idx_borrowings_book_id ON borrowings(book_id);
CREATE INDEX idx_borrowings_reader_id ON borrowings(reader_id);