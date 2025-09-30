CREATE TABLE Perfume (
	id serial primary key,
	Perfume_brand varchar, 
	Launch_date date
);

SELECT * FROM Perfume;

INSERT INTO Perfume (id, Perfume_brand, Launch_date) 
VALUES
(1, 'Chanel No.5', '1921-05-05'),
(2, 'Dior Sauvage', '2015-09-01'),
(3, 'Gucci Bloom', '2017-08-01'),
(4, 'Calvin Klein Eternity', '1988-01-01'),
(5, 'Versace Eros', '2012-01-01'),
(6, 'Armani Acqua di Gio', '1996-01-01'),
(7, 'YSL Black Opium', '2014-09-01'),
(8, 'Burberry Her', '2018-10-01'),
(9, 'Tom Ford Black Orchid', '2006-11-01'),
(10, 'Prada Candy', '2011-08-01');

SELECT * FROM Perfume;

CREATE TABLE P1 (
	P1_id serial PRIMARY KEY,
	Perfume_variant varchar,
	Price float,
	Country_origin varchar,
	id int,
	FOREIGN KEY (id) REFERENCES perfume(id)
);

SELECT * FROM P1;

INSERT INTO P1 (P1_id, Perfume_variant, Price, Country_origin, id) 
VALUES
(1, 'Chanel No.5 Eau de Parfum', 150.00, 'France', 1),
(2, 'Dior Sauvage Eau de Toilette', 120.00, 'France', 2),
(3, 'Gucci Bloom Nettare di Fiori', 110.00, 'Italy', 3),
(4, 'Calvin Klein Eternity for Men', 85.00, 'USA', 4),
(5, 'Versace Eros Flame', 95.00, 'Italy', 5),
(6, 'Armani Acqua di Gio Profumo', 130.00, 'Italy', 6),
(7, 'YSL Black Opium Neon', 125.00, 'France', 7),
(8, 'Burberry Her Blossom', 100.00, 'UK', 8),
(9, 'Tom Ford Black Orchid Parfum', 180.00, 'USA', 9),
(10, 'Prada Candy Gloss', 115.00, 'Italy', 10);

SELECT * FROM Perfume;

SELECT * FROM P1;

SELECT * FROM P1 
JOIN Perfume
on P1.P1_id = Perfume.id

