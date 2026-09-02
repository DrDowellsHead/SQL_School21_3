-- Напиши SQL-запрос, который выведет список пиццерий с их рейтингом, но только те, которые никто не посещал.

-- Запрещено:

-- Синтаксические конструкции SQL

-- NOT IN, IN, NOT EXISTS, EXISTS, UNION, EXCEPT, INTERSECT

SELECT pizzeria.name, pizzeria.rating
FROM pizzeria
LEFT JOIN person_visits
    ON pizzeria.id = person_visits.pizzeria_id
WHERE person_visits.id IS NULL;