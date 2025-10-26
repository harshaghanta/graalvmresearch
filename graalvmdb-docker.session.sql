CREATE TABLE TestEntity (
    id INT PRIMARY KEY IDENTITY(1,1),
    name NVARCHAR(100) NOT NULL
);

INSERT INTO TestEntity (name) VALUES ('Sample Name 1');
INSERT INTO TestEntity (name) VALUES ('Sample Name 2');
INSERT INTO TestEntity (name) VALUES ('Sample Name 3');

SELECT * from TestEntity;

-- drop TABLE test_entity;