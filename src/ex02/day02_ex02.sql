-- Запрещено:

-- Синтаксические конструкции SQL

-- NOT IN, IN, NOT EXISTS, EXISTS, UNION, EXCEPT, INTERSECT

-- Напишите SQL-запрос, который возвращает:

-- Полный список имен людей, посетивших (или не посетивших) пиццерии в период с 1 по 3 января 2022 года
-- Полный список названий пиццерий, которые посещались (или не посещались) в этот же период

-- Ниже приведен пример данных с указанием требуемых названий колонок.
-- Для NULL-значений в колонках person_name и pizzeria_name используй замену на '-'. Добавь сортировку по всем трем колонкам.

SELECT
    COALESCE(person.name, '-') AS person_name,
    visits.visit_date AS visit_date,
    COALESCE(pizzeria.name, '-') AS pizzeria_name
FROM person

FULL JOIN (
    SELECT person_id, pizzeria_id, visit_date
    FROM person_visits
    WHERE visit_date BETWEEN DATE '2022-01-01'
        AND DATE '2022-01-03'
) AS visits
    ON person.id = visits.person_id

FULL JOIN pizzeria
    ON visits.pizzeria_id = pizzeria.id

ORDER BY person_name, visit_date, pizzeria_name;