-- Найди полную информацию обо всех возможных вариантах пиццерий и ценах на пиццу с грибами или пепперони.
-- Отсортируй результаты по названию пиццы и названию пиццерии.
-- Пример ожидаемого результата с названиями колонок приведен ниже (используй те же имена колонок в своем SQL-запросе).

SELECT menu.pizza_name, pizzeria.name AS pizzeria_name, menu.price
FROM menu

JOIN pizzeria
    ON menu.pizzeria_id = pizzeria.id

WHERE menu.pizza_name = 'mushroom pizza'
    OR menu.pizza_name = 'pepperoni pizza'

ORDER BY menu.pizza_name, pizzeria.name;