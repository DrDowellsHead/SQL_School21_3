-- Найди имена всех женщин старше 25 лет и отсортируй результат по имени. Пример вывода приведен ниже.

SELECT name
FROM person
WHERE person.age > 25
    AND person.gender = 'female'
ORDER BY name;