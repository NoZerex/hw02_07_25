CREATE TABLE Curators
(
    id   INT PRIMARY KEY NOT NULL,
    name VARCHAR(128) NOT NULL,
    surname VARCHAR(128) NOT NULL
);

CREATE TABLE Departments
(
    id   SERIAL PRIMARY KEY NOT NULL,
    name VARCHAR(100) NOT NULL,
    financing MONEY NOT NULL DEFAULT 0 CHECK (financing >= 0)
);

CREATE TABLE Faculties
(
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    finance MONEY NOT NULL DEFAULT 0 CHECK (finance >= 0)
);

CREATE TABLE Groups
(
    id SERIAL PRIMARY KEY,
    name VARCHAR(10) NOT NULL UNIQUE,
    course_year INT NOT NULL CHECK (course_year >= 1 AND course_year <= 5)
);

CREATE TABLE Lectures
(
    id SERIAL PRIMARY KEY,
    lecture_room VARCHAR(128) NOT NULL CHECK ( lecture_room > 0 )
);

CREATE TABLE Subjects
(
    id SERIAL PRIMARY KEY,
    name VARCHAR(128) NOT NULL UNIQUE
);

CREATE TABLE Teachers
(
    id SERIAL PRIMARY KEY,
    name VARCHAR(128) NOT NULL,
    surname VARCHAR(128) NOT NULL,
    salary MONEY NOT NULL DEFAULT 0 CHECK (salary >= 0)
);