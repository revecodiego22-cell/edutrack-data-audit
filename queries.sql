-- EduTrack Data Audit
-- Queries Q1 to Q12, in order

-- Q1: Inscripciones en Intro to Python
SELECT student_name, student_email, completion_percentage
FROM enrollments
WHERE course_title = 'Intro to Python';

-- Q2: Posibles abandonos
SELECT *
FROM enrollments
WHERE completion_percentage < 10;

-- Q3: Inscripciones sin instructor
SELECT *
FROM enrollments
WHERE instructor IS NULL;

-- Q4: Top 5 estudiantes que no han aprobado
SELECT *
FROM enrollments
WHERE passed = FALSE
ORDER BY completion_percentage DESC
LIMIT 5;

-- Q5: Inscripciones desde julio de 2024
SELECT *
FROM enrollments
WHERE enrollment_date >= '2024-07-01'
ORDER BY enrollment_date DESC;

-- Q6: Insertar inscripcion faltante
INSERT INTO enrollments (id, student_id, student_name, student_email, course_id, course_title, category, enrollment_date, completion_percentage, passed, monthly_fee_paid, instructor)
VALUES (18, 3, 'Lucia Fernandes', 'lucia.fernandes@student.edutrack.com', 5, 'Advanced Python', 'Programming', '2025-04-01', 0, FALSE, 69.99, 'Carlos Vega');

-- Q7: Verificar registros sin instructor, luego actualizar
SELECT *
FROM enrollments
WHERE instructor IS NULL;

UPDATE enrollments
SET instructor = 'Pending assignment'
WHERE instructor IS NULL
RETURNING *;

-- Q8: Verificar cuentas de prueba, luego eliminar
SELECT *
FROM enrollments
WHERE student_email LIKE '%@test.com';

DELETE FROM enrollments
WHERE student_email LIKE '%@test.com'
RETURNING *;

-- Q9: Cantidad de inscripciones por categoria
SELECT category, COUNT(*) AS total_enrollments
FROM enrollments
GROUP BY category;

-- Q10: Promedio de completado por curso
SELECT course_title, AVG(completion_percentage) AS average_completion
FROM enrollments
GROUP BY course_title
ORDER BY average_completion ASC;

-- Q11: Cursos con mas de 3 inscripciones
SELECT course_title, COUNT(*) AS total_enrollments
FROM enrollments
GROUP BY course_title
HAVING COUNT(*) > 3;

-- Q12: Ingresos totales por categoria
SELECT category, SUM(monthly_fee_paid) AS total_revenue
FROM enrollments
GROUP BY category
ORDER BY total_revenue DESC;
