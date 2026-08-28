-- Синтаксические конструкции SQL:
-- generate_series(...)

-- Запрещено:

-- Синтаксические конструкции SQL

-- NOT IN, IN, NOT EXISTS, EXISTS, UNION, EXCEPT, INTERSECT

-- Напиши SQL-запрос, который возвращает отсутствующие даты с 1 по 10 января 2022 года (включительно) для посещений людьми с идентификаторами 1 и 2 — то есть дни, пропущенные обоими.
-- Отсортируй результат по дате посещения в порядке возрастания.
-- Изучи образец ожидаемого результата ниже.

SELECT dates.missing_date::date AS missing_date
FROM generate_series(
    DATE '2022-01-01',
    DATE '2022-01-10',
    INTERVAL '1 day'
) AS dates(missing_date)

LEFT JOIN person_visits
    ON person_visits.visit_date = dates.missing_date::date
    AND (
        person_visits.person_id = 1
        OR person_visits.person_id = 2
    )

WHERE person_visits.id IS NULL

ORDER BY dates.missing_date;