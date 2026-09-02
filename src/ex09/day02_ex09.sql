-- Найди имена всех женщин, которые заказывали и пепперони, и сырную пиццу (в любое время и в любых пиццериях).

-- Отсортируй результат по именам в алфавитном порядке.

SELECT person.name
FROM person

JOIN person_order
    ON person_order.person_id = person.id

JOIN menu
    ON menu.id = person_order.menu_id

WHERE person.gender = 'female'
    AND menu.pizza_name = 'pepperoni pizza'

INTERSECT

SELECT person.name
FROM person

JOIN person_order
    ON person_order.person_id = person.id

JOIN menu
    ON menu.id = person_order.menu_id

WHERE person.gender = 'female'
    AND menu.pizza_name = 'pepperoni pizza'

ORDER BY name;