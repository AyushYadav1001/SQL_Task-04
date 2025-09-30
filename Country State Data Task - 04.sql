CREATE TABLE Country (
	id serial PRIMARY KEY,
	Country varchar,
	Continent varchar,
	Happiness_index int
); 

SELECT * FROM Country;

INSERT INTO Country (id, Country, continent, Happiness_index) 
VALUES
(1, 'India', 'Asia', 6),
(2, 'United States', 'North America', 7),
(3, 'Germany', 'Europe', 8),
(4, 'Brazil', 'South America', 6),
(5, 'Australia', 'Oceania', 8),
(6, 'South Africa', 'Africa', 5),
(7, 'Japan', 'Asia', 7),
(8, 'Canada', 'North America', 8),
(9, 'France', 'Europe', 7),
(10, 'Argentina', 'South America', 6);

SELECT * FROM Country;

CREATE TABLE lands (
	nation_id serial PRIMARY KEY,
	call_code int,
	formation_date date,
	famous_sport varchar,
	id int,
	FOREIGN KEY (id) REFERENCES country(id)
);

SELECT * FROM lands;

INSERT INTO lands (nation_id, call_code, formation_date, famous_sport, id)
VALUES
(1, 91, '1947-08-15', 'Cricket', 1),
(2, 1, '1776-07-04', 'Basketball', 2),
(3, 49, '1871-01-18', 'Football', 3),
(4, 55, '1822-09-07', 'Football', 4),
(5, 61, '1901-01-01', 'Cricket', 5),
(6, 27, '1910-05-31', 'Rugby', 6),
(7, 81, '1947-05-03', 'Baseball', 7),
(8, 1, '1867-07-01', 'Ice Hockey', 8),
(9, 33, '1792-09-22', 'Football', 9),
(10, 54, '1816-07-09', 'Football', 10);

SELECT * FROM lands;

SELECT * FROM lands 
JOIN Country
on Country.id = lands.nation_id

