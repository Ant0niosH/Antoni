# University database

A relational database that supports basic university administration: faculties, programmes, groups, students, courses, classes, rooms, staff, enrolments, grades and equipment. All people and e-mail addresses in the data are made-up sample records. Table and column names are in Polish.

## Files

| File | Contents |
|---|---|
| `schema_and_data.sql` | Oracle SQL export: sequences, tables, views, sample data, primary and foreign keys |
| `report_pl.docx` | Project report in Polish: entity-relationship model, relational diagram, table descriptions and 8 use cases with queries |

## Tables

| Table | Meaning | References |
|---|---|---|
| `WYDZIAL` | Faculties | |
| `KIERUNEK` | Degree programmes | `WYDZIAL` |
| `GRUPA` | Student groups | `KIERUNEK` |
| `STUDENT` | Students | `GRUPA` (logical link, no foreign key set) |
| `PRACOWNIK` | Staff | `WYDZIAL` |
| `PRZEDMIOT` | Courses with ECTS points | `KIERUNEK` |
| `SALA` | Rooms | |
| `ZAJECIA` | Classes: course + lecturer + room | `PRZEDMIOT`, `PRACOWNIK`, `SALA` |
| `STUDENT_ZAJECIA` | Enrolments (many-to-many) | `STUDENT`, `ZAJECIA` |
| `OCENA` | Grades | `STUDENT_ZAJECIA` |
| `SPRZET` | Equipment | |

## Views

| View | Question it answers |
|---|---|
| `VW_STUDENCI_GRUPY` | Which group, programme and faculty does each student belong to? |
| `VW_SREDNIA_OCEN_STUDENTOW` | What is each student's average grade? |
| `VW_STUDENCI_PONAD_SREDNIA` | Which grades are above the overall average? |
| `VW_STUDENCI_NIEZALICZONE` | Who has failed classes, and how many? |
| `VW_SUMA_ECTS_STUDENTOW` | How many ECTS points has each student earned? |
| `VW_ZAJECIA_LICZBA_STUDENTOW` | How many students are enrolled in each class? |
| `VW_SALA_PRZEDMIOT_LICZBA_ZAJEC` | How heavily are rooms used, for courses with "b" in the name? |
| `VW_SPRZET_OSTATNIE_2_LATA` | What equipment was bought in the last two years? |

## How to run

1. In an Oracle database, create a user (schema) named `UNIVERSITY` and connect as that user.
2. Sample grades use a decimal comma, so first run `ALTER SESSION SET NLS_NUMERIC_CHARACTERS = ', ';`
3. Run `schema_and_data.sql` in SQL Developer.
