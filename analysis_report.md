# EduTrack Data Audit - Analysis Report

## Q1 - Inscripciones en 'Intro to Python'

Resultado: 5 inscripciones (consulta ejecutada antes de eliminar las cuentas de prueba)

- Emily Watson, emily.watson@student.edutrack.com: 85
- Klaus Weber, klaus.weber@student.edutrack.com: 92
- Marco Rossi, marco.rossi@student.edutrack.com: 88
- James Miller, james.miller@test.com: 30
- Priya Sharma, priya.sharma@student.edutrack.com: 55

## Q2 - Posibles abandonos (completion_percentage menor a 10)

Resultado: 4 inscripciones

- id 5: Lucia Fernandes, Web Design Basics
- id 6: Lucia Fernandes, Digital Marketing 101
- id 10: Yuki Nakamura, UI/UX Fundamentals
- id 11: Pierre Dubois, UI/UX Fundamentals

## Q3 - Inscripciones con instructor NULL

Resultado: 2 inscripciones (conteo previo al UPDATE de Q7)

- id 10: Yuki Nakamura, UI/UX Fundamentals
- id 11: Pierre Dubois, UI/UX Fundamentals

## Q4 - Top 5 con mayor completado que no han aprobado

Resultado:

1. Emily Watson, Web Design Basics: 60
2. Priya Sharma, Intro to Python: 55
3. Yuki Nakamura, Data Analysis with SQL: 45
4. Emily Watson, Advanced Python: 40
5. James Miller, Intro to Python: 30 (cuenta de prueba, eliminada en Q8)

## Q5 - Inscripciones desde 2024-07-01

Resultado: 9 inscripciones, ordenadas de la mas reciente a la mas antigua

- id 17: Emily Watson, Advanced Python, 2025-03-05
- id 16: Pierre Dubois, Data Analysis with SQL, 2025-02-20
- id 15: Priya Sharma, Intro to Python, 2025-01-10
- id 12: Priya Sharma, Digital Marketing 101, 2024-12-01
- id 11: Pierre Dubois, UI/UX Fundamentals, 2024-11-05
- id 10: Yuki Nakamura, UI/UX Fundamentals, 2024-10-11
- id 9: Yuki Nakamura, Data Analysis with SQL, 2024-09-03
- id 8: Marco Rossi, Intro to Python, 2024-08-09
- id 6: Lucia Fernandes, Digital Marketing 101, 2024-07-01

## Q6 - Inscripcion faltante agregada

Resultado: 1 fila insertada (id 18: Lucia Fernandes, Advanced Python, Programming, 2025-04-01, completado 0, no aprobado, 69.99, instructor Carlos Vega)

## Q7 - Instructor asignado a Pending assignment

Resultado: 2 filas actualizadas (ids 10 y 11)

## Q8 - Cuentas de prueba eliminadas

Resultado: 2 filas eliminadas

- id 13: James Miller, james.miller@test.com
- id 14: Alex Chen, alex.chen@test.com

La tabla queda con 16 inscripciones.

## Q9 - Inscripciones por categoria

Resultado:

- Programming: 7
- Design: 4
- Data: 3
- Marketing: 2

## Q10 - Promedio de completado por curso (de menor a mayor)

Resultado:

- UI/UX Fundamentals: 0
- Web Design Basics: 32.5
- Digital Marketing 101: 36.5
- Advanced Python: 45
- Data Analysis with SQL: 47.67
- Intro to Python: 80

## Q11 - Cursos con mas de 3 inscripciones

Resultado:

- Intro to Python: 4

## Q12 - Ingresos totales por categoria (de mayor a menor)

Resultado:

- Programming: 409.93
- Data: 179.97
- Design: 169.96
- Marketing: 59.98
