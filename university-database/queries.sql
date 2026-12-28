-- Analytical queries for the university database (Oracle SQL).
-- Run schema_and_data.sql first.

-- 1. Students with their group, programme and faculty
--    (join of 4 tables)
SELECT s.imie, s.nazwisko, g.nazwa AS grupa, k.nazwa AS kierunek, w.nazwa AS wydzial
FROM Student s
JOIN Grupa g ON s.grupa_id = g.grupa_id
JOIN Kierunek k ON g.kierunek_id = k.kierunek_id
JOIN Wydzial w ON k.wydzial_id = w.wydzial_id
ORDER BY w.nazwa, k.nazwa, g.nazwa, s.nazwisko;

-- 2. Average grade per student, 0 when there are no grades
--    (LEFT JOIN, AVG, NVL)
SELECT s.imie, s.nazwisko, NVL(ROUND(AVG(o.wartosc), 2), 0) AS srednia_ocen
FROM Student s
LEFT JOIN Ocena o ON s.student_id = o.student_id
GROUP BY s.imie, s.nazwisko
ORDER BY srednia_ocen DESC;

-- 3. Number of enrolled students per class, with course and lecturer
--    (COUNT over a LEFT JOIN)
SELECT z.zajecia_id, p.nazwa AS przedmiot,
       pr.imie || ' ' || pr.nazwisko AS prowadzacy,
       COUNT(sz.student_id) AS liczba_studentow
FROM Zajecia z
JOIN Przedmiot p ON z.przedmiot_id = p.przedmiot_id
JOIN Pracownik pr ON z.prowadzacy_id = pr.pracownik_id
LEFT JOIN Student_Zajecia sz ON z.zajecia_id = sz.zajecia_id
GROUP BY z.zajecia_id, p.nazwa, pr.imie, pr.nazwisko
ORDER BY liczba_studentow DESC;

-- 4. Grades above the overall average
--    (uncorrelated subquery in WHERE)
SELECT s.imie, s.nazwisko, p.nazwa AS przedmiot, o.wartosc
FROM Student s
JOIN Ocena o ON s.student_id = o.student_id
JOIN Zajecia z ON o.zajecia_id = z.zajecia_id
JOIN Przedmiot p ON z.przedmiot_id = p.przedmiot_id
WHERE o.wartosc > (SELECT AVG(wartosc) FROM Ocena)
ORDER BY o.wartosc DESC;

-- 5. Rooms used by courses with "b" in the name, with total classes per room
--    (correlated subquery in SELECT, text filter)
SELECT sa.numer, sa.budynek, p.nazwa AS przedmiot,
       (SELECT COUNT(*) FROM Zajecia z2 WHERE z2.sala_id = sa.sala_id) AS liczba_zajec
FROM Sala sa
JOIN Zajecia z ON sa.sala_id = z.sala_id
JOIN Przedmiot p ON z.przedmiot_id = p.przedmiot_id
WHERE LOWER(p.nazwa) LIKE '%b%'
ORDER BY liczba_zajec DESC, sa.numer, p.nazwa;

-- 6. ECTS points earned per student, counting only passed classes (grade 3.0 or higher)
--    (SUM over a join of 6 tables)
SELECT s.imie, s.nazwisko, g.nazwa AS grupa, SUM(p.ects) AS suma_ects
FROM Student s
JOIN Grupa g ON s.grupa_id = g.grupa_id
JOIN Student_Zajecia sz ON s.student_id = sz.student_id
JOIN Zajecia z ON sz.zajecia_id = z.zajecia_id
JOIN Przedmiot p ON z.przedmiot_id = p.przedmiot_id
JOIN Ocena o ON s.student_id = o.student_id AND z.zajecia_id = o.zajecia_id
WHERE o.wartosc >= 3.0
GROUP BY s.imie, s.nazwisko, g.nazwa
ORDER BY suma_ects DESC, s.nazwisko, s.imie;

-- 7. Students with at least one failed class
--    (COUNT DISTINCT, HAVING, the sample data has no failing grades, so no rows)
SELECT s.imie, s.nazwisko, COUNT(DISTINCT z.zajecia_id) AS liczba_niezaliczonych
FROM Student s
JOIN Ocena o ON s.student_id = o.student_id
JOIN Zajecia z ON o.zajecia_id = z.zajecia_id
WHERE o.wartosc < 3.0
GROUP BY s.imie, s.nazwisko
HAVING COUNT(DISTINCT z.zajecia_id) > 0
ORDER BY liczba_niezaliczonych DESC, s.nazwisko;

-- 8. Equipment bought in the last 2 years, by type
--    (date arithmetic, the sample purchases are from 2020-2023, so the result depends on today's date)
SELECT UPPER(typ) AS typ_sprzetu, COUNT(*) AS liczba_sztuk
FROM Sprzet
WHERE data_zakupu >= ADD_MONTHS(SYSDATE, -24)
GROUP BY UPPER(typ)
ORDER BY liczba_sztuk DESC, typ_sprzetu;
