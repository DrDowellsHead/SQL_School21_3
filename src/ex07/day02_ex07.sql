-- Определи название пиццерии, которую Дмитрий посетил 8 января 2022 года, где он мог заказать пиццу дешевле 800 рублей.

SELECT pizzeria.name
FROM pizzeria

JOIN person_visits
    ON person_visits.pizzeria_id = pizzeria.id

JOIN person
    ON person.id = person_visits.person_id

JOIN menu
    ON menu.pizzeria_id = pizzeria.id

WHERE person.name = 'Dmitriy'
    AND menu.price < 800
    AND person_visits.visit_date = '2022-01-08';