use employees;

select count(*) as total_empleados from employees;

select max(salary) as salario_maximo, min(salary) as salario_minimo from salaries;

select avg(salary) As salario_promedio from salaries;

select gender, count(*) As cantidad from employees group by gender;

select title, count(*) as cantidad from titles group by title order by title;

select title, count(*) as cantidad from titles group by title having count(*) > 75000; 

SELECT title, gender, COUNT(*) AS cantidad FROM titles t 
JOIN employees e ON t.emp_no = e.emp_no 
GROUP BY title, gender ORDER BY title, gender;

SELECT e.emp_no, e.first_name, d.dept_name FROM employees e 
JOIN dept_emp de ON e.emp_no = de.emp_no JOIN departments d ON de.dept_no = d.dept_no
 WHERE de.to_date = '9999-01-01';

SELECT e.first_name, e.last_name
 FROM employees e JOIN dept_emp de ON e.emp_no = de.emp_no 
 JOIN departments d ON de.dept_no = d.dept_no
 WHERE d.dept_name = 'Marketing'  AND de.to_date = '9999-01-01';

SELECT dm.emp_no, e.first_name, e.last_name, d.dept_name
FROM dept_manager dm
JOIN employees e ON dm.emp_no = e.emp_no
JOIN departments d ON dm.dept_no = d.dept_no
WHERE dm.to_date = '9999-01-01';

SELECT 
    d.dept_name,
    ROUND(AVG(s.salary), 2) AS salario_promedio
FROM departments d
JOIN dept_emp de 
    ON d.dept_no = de.dept_no
JOIN salaries s 
    ON de.emp_no = s.emp_no
WHERE de.to_date = '9999-01-01'   -- empleados actuales en ese departamento
  AND s.to_date = '9999-01-01'    -- salario actual
GROUP BY d.dept_name
ORDER BY salario_promedio DESC;

SELECT 
    title,
    from_date,
    to_date
FROM titles
WHERE emp_no = 10006;

SELECT 
    d.dept_no,
    d.dept_name
FROM departments d
LEFT JOIN dept_emp de 
    ON d.dept_no = de.dept_no
WHERE de.emp_no IS NULL;

SELECT 
    e.first_name,
    e.last_name,
    s.salary
FROM employees e
JOIN salaries s 
    ON e.emp_no = s.emp_no
WHERE s.to_date = '9999-01-01';

SELECT 
    e.emp_no,
    e.first_name,
    e.last_name,
    s.salary
FROM employees e
JOIN salaries s 
    ON e.emp_no = s.emp_no
WHERE s.to_date = '9999-01-01'  -- salario actual
  AND s.salary > (
        SELECT AVG(salary)
        FROM salaries
        WHERE to_date = '9999-01-01' -- promedio de salarios actuales
      )
ORDER BY s.salary DESC;

SELECT 
    first_name,
    last_name
FROM employees
WHERE emp_no IN (
    SELECT emp_no
    FROM dept_manager
);
SELECT emp_no FROM dept_manager;

SELECT 
    e.emp_no,
    e.first_name,
    e.last_name
FROM employees e
WHERE e.emp_no NOT IN (
    SELECT emp_no
    FROM dept_manager
);

SELECT emp_no FROM dept_manager;

SELECT e.emp_no, e.first_name, e.last_name FROM employees e
WHERE e.emp_no NOT IN ("..");

SELECT 
    first_name,
    last_name,
    hire_date
FROM employees
ORDER BY hire_date DESC
LIMIT 1;


SELECT 
    e.first_name,
    e.last_name
FROM employees e
JOIN dept_manager dm 
    ON e.emp_no = dm.emp_no
JOIN departments d 
    ON dm.dept_no = d.dept_no
WHERE d.dept_name = 'Development';

SELECT 
    e.emp_no,
    e.first_name,
    e.last_name,
    s.salary
FROM employees e
JOIN salaries s 
    ON e.emp_no = s.emp_no
WHERE s.salary = (
    SELECT MAX(salary) 
    FROM salaries
);

SELECT MAX(salary) FROM salaries;

SELECT e.first_name, e.last_name, s.salary
FROM employees e
JOIN salaries s ON e.emp_no = s.emp_no
WHERE s.salary = ("...subconsulta...");

SELECT 
    CONCAT(first_name, ' ', last_name) AS nombre_completo
FROM employees
LIMIT 100;

SELECT 
    emp_no,
    TIMESTAMPDIFF(YEAR, hire_date, CURDATE()) AS antiguedad_en_anios
FROM employees;

SELECT 
    e.emp_no,
    e.first_name,
    e.last_name,
    s.salary,
    CASE
        WHEN s.salary < 50000 THEN 'Bajo'
        WHEN s.salary BETWEEN 50000 AND 90000 THEN 'Medio'
        WHEN s.salary > 90000 THEN 'Alto'
    END AS categoria_salarial
FROM employees e
JOIN salaries s ON e.emp_no = s.emp_no
WHERE s.to_date = '9999-01-01';  -- Solo salario actual

SELECT 
    MONTHNAME(hire_date) AS mes_contratacion,
    COUNT(*) AS cantidad_empleados
FROM employees
GROUP BY MONTH(hire_date)
ORDER BY MONTH(hire_date);

SELECT 
    emp_no,
    first_name,
    last_name,
    CONCAT(SUBSTRING(first_name,1,1), '.', SUBSTRING(last_name,1,1), '.') AS iniciales
FROM employees;

SELECT 
    d.dept_name AS departamento,
    AVG(s.salary) AS salario_promedio
FROM departments d
JOIN dept_emp de ON d.dept_no = de.dept_no
JOIN salaries s ON de.emp_no = s.emp_no
WHERE s.to_date = '9999-01-01'  -- Solo salario actual
  AND de.to_date = '9999-01-01' -- Solo empleados actuales
GROUP BY d.dept_name
ORDER BY salario_promedio DESC
LIMIT 1;

SELECT 
    e.first_name,
    e.last_name,
    DATEDIFF(dm.to_date, dm.from_date) AS dias_en_cargo
FROM employees e
JOIN dept_manager dm ON e.emp_no = dm.emp_no
ORDER BY dias_en_cargo DESC
LIMIT 1;

SELECT 
    e.emp_no,
    e.first_name,
    e.last_name,
    (SELECT s.salary 
     FROM salaries s 
     WHERE s.emp_no = e.emp_no 
     ORDER BY s.from_date ASC 
     LIMIT 1) AS primer_salario,
    (SELECT s.salary 
     FROM salaries s 
     WHERE s.emp_no = e.emp_no 
       AND s.to_date = '9999-01-01') AS salario_actual,
    ((SELECT s.salary 
      FROM salaries s 
      WHERE s.emp_no = e.emp_no 
      ORDER BY s.from_date ASC 
      LIMIT 1)
     -
     (SELECT s.salary 
      FROM salaries s 
      WHERE s.emp_no = e.emp_no 
        AND s.to_date = '9999-01-01')) AS diferencia
FROM employees e
WHERE e.emp_no = 10001;


SELECT 
    e1.emp_no AS emp_no_1,
    e1.first_name AS nombre_1,
    e1.last_name AS apellido_1,
    e2.emp_no AS emp_no_2,
    e2.first_name AS nombre_2,
    e2.last_name AS apellido_2,
    e1.hire_date AS fecha_contratacion
FROM employees e1
JOIN employees e2 
    ON e1.hire_date = e2.hire_date  -- misma fecha
    AND e1.emp_no < e2.emp_no       -- evita duplicados (1,2) y (2,1)
ORDER BY e1.hire_date;

SELECT 
    e.first_name,
    e.last_name,
    s.salary
FROM employees e
JOIN titles t ON e.emp_no = t.emp_no
JOIN salaries s ON e.emp_no = s.emp_no
WHERE t.title = 'Senior Engineer'
  AND t.to_date = '9999-01-01'   -- Título actual
  AND s.to_date = '9999-01-01'   -- Salario actual
ORDER BY s.salary DESC
LIMIT 1;

























