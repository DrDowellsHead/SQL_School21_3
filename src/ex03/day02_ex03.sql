-- Синтаксические конструкции SQL:
-- generate_series(...)

-- Запрещено:

-- Синтаксические конструкции SQL

-- NOT IN, IN, NOT EXISTS, EXISTS, UNION, EXCEPT, INTERSECT

-- Вернись к Заданию 01 и перепиши SQL-запрос, используя CTE (Common Table Expression). В CTE-блоке реализуй генератор дат. Результат должен совпадать с результатом из Задания 01.

WITH dates AS (
    SELECT generated_date::date AS missing_date
FROM generate_series(
    DATE '2022-01-01',
    DATE '2022-01-10',
    INTERVAL '1 day'
    ) AS generated_dates(generated_date)
)

SELECT dates.missing_date
FROM dates
LEFT JOIN person_visits
    ON person_visits.visit_date = dates.missing_date::date
    AND (
        person_visits.person_id = 1
        OR person_visits.person_id = 2
    )

WHERE person_visits.id IS NULL

ORDER BY dates.missing_date;