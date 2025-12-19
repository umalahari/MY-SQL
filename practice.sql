-- Create database
CREATE DATABASE college;

-- Use the database
USE college;

-- Create table in college
CREATE TABLE student2 (
    name CHAR(50),
    age INT,
    id_no BIGINT,
    roll_no MEDIUMINT,
    marks FLOAT,
    percentage DECIMAL(6,3)
);

-- Display table structure
DESCRIBE student2;

-- Insert data into the table
INSERT INTO student2 (name, age, id_no, roll_no, marks, percentage)
VALUES ('lahari11', 24, 15, 77, 84.2, 78.930);
select * from student2;


-- create database
create database school;

-- useing databse
use school;

-- creating the table inthe database
CREATE TABLE data_types_demo (
  -- Numeric Types
  id TINYINT,
  age SMALLINT,
  score MEDIUMINT,
  

  -- Date and Time Types
  birth_date DATE,
  login_time TIME,
  created_at DATETIME,
  updated_at TIMESTAMP,
  graduation_year YEAR,

  -- String Types
  code CHAR(5),
  name VARCHAR(100),
  short_note TINYTEXT,
  medium_note MEDIUMTEXT,
  description TEXT,
  long_description LONGTEXT,
  image_data BINARY(16),
  file_data VARBINARY(255),
  blob_data BLOB,
  tiny_blob_data TINYBLOB,
  size ENUM('small', 'medium', 'large'),
  tags SET('new', 'popular', 'discounted', 'limited')
);

INSERT INTO data_types_demo (
  id, age, score, birth_date, login_time, created_at, updated_at, graduation_year,
  code, name, short_note, medium_note, description, long_description,
  image_data, file_data, blob_data, tiny_blob_data, size, tags
)
VALUES (
  1, 25, 12345,
  '2000-05-15', '09:30:00', '2025-10-23 17:45:00', CURRENT_TIMESTAMP, 2022,
  'A1234', 'kaluva uma lahari', 'Quick note', 'This is a medium-length note.',
  'This is a detailed description of the record.', 'This is a very long text field used for extended descriptions or logs.',
  UNHEX('DEADBEEFDEADBEEFDEADBEEFDEADBEEF'), UNHEX('CAFEBABE'), UNHEX('A1B2C3D4'), UNHEX('FF'),
  'medium', 'new,popular'
);
select * from data_types_demo;
