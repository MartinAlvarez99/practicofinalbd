--consultas

​--​¿Cuál es el nombre y la superficie terrestre de cada continente?​
SELECT Name, Area
FROM Continent;
--​¿Cuál es la superficie y la profundidad del lago Malawi?​
SELECT Area, Depth
FROM Lake
WHERE Name = 'Lake Malawi';

-- ¿Cuáles son los nombres y la superficie de todos los lagos en orden decreciente de profundidad?
SELECT Name, Area
FROM Lake
ORDER BY Depth DESC;

-- ​¿Cuál es el nombre de los países donde la agricultura representa al menos el 50% del producto interno​ bruto?

SELECT Country.Name
FROM Country
INNER JOIN Economy ON Country.Code = Economy.Country
WHERE Economy.Agriculture >= 50;

--¿Cómo se llama el río más largo?
SELECT Name
FROM River
WHERE Length = (SELECT MAX(Length) FROM River);
