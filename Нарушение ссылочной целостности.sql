-- Таблица из лабы 2
CREATE TABLE groups (
    group_number VARCHAR(10) PRIMARY KEY,
    group_name VARCHAR(50) NOT NULL,
    course INT NOT NULL,
    is_paid BOOLEAN NOT NULL,
    faculty_code INT
);

CREATE TABLE students (
    student_id SERIAL PRIMARY KEY,
    last_name VARCHAR(50) NOT NULL,
    first_name VARCHAR(50) NOT NULL,
    birth_date DATE,
    address TEXT,
    phone VARCHAR(20),
    group_number VARCHAR(10) REFERENCES groups(group_number) ON UPDATE CASCADE ON DELETE CASCADE
);

INSERT INTO groups (group_number, group_name, course, is_paid, faculty_code) VALUES
('ИС-21', 'Информационные системы', 1, FALSE, 1),
('ИС-22', 'Информационные системы', 2, FALSE, 1),
('ИС-23', 'Информационные системы', 1, TRUE, 1),
('ПИ-21', 'Прикладная информатика', 1, FALSE, 2),
('ПИ-22', 'Прикладная информатика', 2, FALSE, 2),
('ПИ-23', 'Прикладная информатика', 1, TRUE, 2),
('ЭК-21', 'Экономика', 1, FALSE, 3),
('ЭК-22', 'Экономика', 2, FALSE, 3),
('ЮР-21', 'Юриспруденция', 1, TRUE, 4),
('ЮР-22', 'Юриспруденция', 2, FALSE, 4);

INSERT INTO students (student_id, last_name, first_name, birth_date, address, phone, group_number) VALUES
(1, 'Иванов', 'Иван', '2003-05-12', 'Москва, ул. Ленина, 1', '+79001112233', 'ИС-21'),
(2, 'Петров', 'Пётр', '2006-06-15', 'Тверь, ул. Мира, 2', '+79002223344', 'ИС-23'),
(3, 'Сидоров', 'Семён', '2002-11-01', 'Москва, ул. Гагарина, 3', '+79003334455', 'ПИ-23'),
(4, 'Кузнецов', 'Кирилл', '2007-02-20', NULL, '+79004445566', 'ИС-21'),
(5, 'Смирнов', 'Сергей', '2001-09-10', 'Москва, ул. Чехова, 5', NULL, 'ПИ-21'),
(6, 'Волков', 'Владимир', '2003-01-05', 'Тула, ул. Толстого, 6', '+79006667788', 'ИС-22'),
(7, 'Морозов', 'Максим', '2004-12-12', 'Москва, ул. Некрасова, 7', NULL, 'ПИ-23'),
(8, 'Новиков', 'Никита', '2005-03-18', NULL, '+79008889900', 'ЭК-21'),
(9, 'Фёдоров', 'Фёдор', '2003-07-07', 'Калуга, ул. Тургенева, 9', '+79009990011', 'ЮР-21'),
(10, 'Егоров', 'Егор', '2000-08-08', 'Москва, ул. Бунина, 10', NULL, 'ЮР-21');

-- Нарушение сц
ALTER TABLE students DROP CONSTRAINT students_group_number_fkey;
INSERT INTO students (student_id, last_name, first_name, group_number)
VALUES (999, 'Сидоров', 'Семён', 'ФИЗ-21');