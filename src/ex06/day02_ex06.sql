-- Найдите все названия пицц (и соответствующие названия пиццерий из таблицы menu), которые заказывали Денис или Анна.

-- Отсортируй результат по обеим колонкам.

SELECT menu.pizza_name, pizzeria.name AS pizzeria_name
FROM menu

JOIN person_order
    ON person_order.menu_id = menu.id

JOIN person
    ON person.id = person_order.person_id

JOIN pizzeria
    ON pizzeria.id = menu.pizzeria_id

WHERE person.name = 'Denis'
    OR person.name = 'Anna'
    
ORDER BY pizza_name, pizzeria_name;