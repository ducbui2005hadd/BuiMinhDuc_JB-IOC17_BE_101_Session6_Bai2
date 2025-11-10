CREATE TABLE Employee (
    id SERIAL PRIMARY KEY,
    full_name VARCHAR(100),
    department VARCHAR(50),
    salary NUMERIC(10, 2),
    hire_date DATE
);

INSERT INTO Employee (full_name, department, salary, hire_date) VALUES
('Nguyễn Văn An', 'IT', 10000000, '2022-01-01'),
('Trần Bích An', 'IT', 5000000, '2023-03-15'), 
('Lê Minh Hùng', 'HR', 4000000, '2023-05-20'), 
('Phạm Thị Lan', 'Finance', 8000000, '2021-06-10'),
('Đặng Hữu Toàn', 'IT', 15000000, '2023-07-01'),
('Bùi Quốc Việt', 'HR', 7000000, '2022-11-30');

UPDATE Employee
SET salary = salary * 1.10
WHERE department = 'IT';

DELETE FROM Employee
WHERE salary < 6000000;

SELECT *
FROM Employee
WHERE full_name ILIKE '%An%';

SELECT *
FROM Employee
WHERE hire_date BETWEEN '2023-01-01' AND '2023-12-31';