-- 1. Stwórz Bazę „Sklep odzieżowy”
CREATE DATABASE sklep_odziezowy;
USE sklep_odziezowy;
-- 2. Utwórz tabelę „Producenci” z kolumnami:

-- id producenta
-- nazwa producenta
-- adres producenta
-- nip producenta
-- data podpisania umowy z producentem
-- Do każdej kolumny ustaw odpowiedni „constraint”

CREATE TABLE producenci (
	id_producenta INTEGER AUTO_INCREMENT PRIMARY KEY,
    nazwa_producenta VARCHAR(255) NOT NULL,
    adres_producenta VARCHAR(255) NOT NULL,
    nip_producenta CHAR(10) NOT NULL,
    data_podpisania_umowy_z_producentem DATE DEFAULT NULL,
    CONSTRAINT unique_nip UNIQUE (nip_producenta),
    CONSTRAINT check_nip_format CHECK (nip_producenta REGEXP "^[0-9]{10}$")
);

-- 3. Utwórz tabelę „Produkty” z kolumnami:

-- id produktu
-- id producenta
-- nazwa produktu
-- opis produktu
-- cena netto zakupu
-- cena brutto zakupu
-- cena netto sprzedaży
-- cena brutto sprzedaży
-- procent VAT sprzedaży
-- Do każdej kolumny ustaw odpowiedni „constraint”

CREATE TABLE produkty (
	id_produktu INTEGER AUTO_INCREMENT PRIMARY KEY,
    id_producenta INTEGER NOT NULL,
    nazwa_produktu VARCHAR(255) NOT NULL,
    opis_produktu TEXT NOT NULL,
    cena_netto_zakupu DECIMAL(10,2) NOT NULL CHECK(cena_netto_zakupu >= 0),
    cena_brutto_zakupu DECIMAL(10,2) NOT NULL CHECK(cena_brutto_zakupu >= 0),
    cena_netto_sprzedazy DECIMAL(10,2) NOT NULL CHECK(cena_netto_sprzedazy >= 0),
    cena_brutto_sprzedazy DECIMAL(10,2) NOT NULL CHECK(cena_brutto_sprzedazy >= 0),
    procent_VAT DECIMAL(4,2) NOT NULL DEFAULT 0.23
);

-- 4. Utwórz tabelę „Zamówienia” z kolumnami:

-- id zamówienia
-- id klienta
-- id produktu
-- Data zamówienia
-- Do każdej kolumny ustaw odpowiedni „constraint”

CREATE TABLE zamowienia (
	id_zamowienia INTEGER AUTO_INCREMENT PRIMARY KEY,
    id_klienta INTEGER NOT NULL,
    id_produktu INTEGER NOT NULL,
    data_zamowienia DATE NOT NULL
);

-- 5. Utwórz tabelę „Klienci” z kolumnami:

-- id klienta
-- imię
-- nazwisko
-- adres
-- Do każdej kolumny ustaw odpowiedni „constraint”

CREATE TABLE klienci (
	id_klienta INTEGER AUTO_INCREMENT PRIMARY KEY,
    imie VARCHAR(30) NOT NULL,
    nazwisko VARCHAR(40) NOT NULL,
    adres VARCHAR(255) NOT NULL
);

-- 6. Połącz tabele ze sobą za pomocą kluczy obcych:
	
-- Produkty – Producenci
-- Zamówienia – Produkty
-- Zamówienia - Klienci

ALTER TABLE produkty
ADD CONSTRAINT fk_producent FOREIGN KEY (id_producenta) REFERENCES producenci(id_producenta);

ALTER TABLE zamowienia
ADD CONSTRAINT fk_klient FOREIGN KEY (id_klienta) REFERENCES klienci(id_klienta);

ALTER TABLE zamowienia
ADD CONSTRAINT fk_produkt FOREIGN KEY (id_produktu) REFERENCES produkty(id_produktu);
    
-- 7. Każdą tabelę uzupełnij danymi wg:

-- Tabela „Producenci” – 4 pozycje

INSERT INTO producenci (nazwa_producenta, adres_producenta, nip_producenta, data_podpisania_umowy_z_producentem)
VALUES
('ModaPlus', 'ul. Kwiatowa 12, Warszawa', '1234567890', '2020-01-15'),
('Stylio', 'ul. Łąkowa 5, Kraków', '9876543210', '2019-03-10'),
('TrendWear', 'ul. Polna 23, Gdańsk', '1122334455', '2021-06-20'),
('FashionHouse', 'ul. Słoneczna 7, Poznań', '5566778899', '2018-11-05');

-- Tabela „Produkty” – 20 pozycji

INSERT INTO produkty (id_producenta, nazwa_produktu, opis_produktu, cena_netto_zakupu, cena_brutto_zakupu, cena_netto_sprzedazy, cena_brutto_sprzedazy, procent_VAT)
VALUES
(1, 'Koszulka Basic', 'Bawełniana koszulka w różnych kolorach', 20.00, 24.60, 40.00, 49.20, 0.23),
(1, 'Bluza Sportowa', 'Bluza z kapturem, materiał premium', 50.00, 61.50, 90.00, 110.70, 0.23),
(1, 'Spodnie Jeans', 'Dżinsy w klasycznym stylu', 80.00, 98.40, 150.00, 184.50, 0.23),
(1, 'Kurtka Zimowa', 'Kurtka ocieplana na zimę', 150.00, 184.50, 300.00, 369.00, 0.23),
(2, 'Sukienka Letnia', 'Lekka sukienka w kwiaty', 60.00, 73.80, 120.00, 147.60, 0.23),
(2, 'Spódnica Midi', 'Spódnica o długości midi', 45.00, 55.35, 90.00, 110.70, 0.23),
(2, 'Bluzka Elegancka', 'Elegancka bluzka do pracy', 30.00, 36.90, 60.00, 73.80, 0.23),
(2, 'Marynarka', 'Marynarka damska klasyczna', 120.00, 147.60, 250.00, 307.50, 0.23),
(3, 'T-shirt Logo', 'Koszulka z logo TrendWear', 25.00, 30.75, 50.00, 61.50, 0.23),
(3, 'Spodnie Dresowe', 'Komfortowe spodnie dresowe', 35.00, 43.05, 70.00, 86.10, 0.23),
(3, 'Kurtka Lekka', 'Lekka kurtka na wiosnę', 100.00, 123.00, 200.00, 246.00, 0.23),
(3, 'Kamizelka', 'Kamizelka pikowana', 60.00, 73.80, 120.00, 147.60, 0.23),
(3, 'Buty Sportowe', 'Buty do biegania', 80.00, 98.40, 160.00, 196.80, 0.23),
(4, 'Torba Skórzana', 'Torba elegancka, skóra naturalna', 100.00, 123.00, 220.00, 270.60, 0.23),
(4, 'Pasek Skórzany', 'Pasek klasyczny', 20.00, 24.60, 45.00, 55.35, 0.23),
(4, 'Kapelusz', 'Kapelusz damski', 30.00, 36.90, 60.00, 73.80, 0.23),
(4, 'Rękawiczki', 'Rękawiczki zimowe', 15.00, 18.45, 30.00, 36.90, 0.23),
(4, 'Szal', 'Ciepły szal', 25.00, 30.75, 50.00, 61.50, 0.23),
(4, 'Okulary Przeciwsłoneczne', 'Okulary UV', 40.00, 49.20, 80.00, 98.40, 0.23),
(4, 'Portfel', 'Skórzany portfel', 35.00, 43.05, 70.00, 86.10, 0.23);

-- Tabela „Zamówienia” – 10 pozycji

INSERT INTO zamowienia (id_klienta, id_produktu, data_zamowienia)
VALUES
(1, 1, '2025-01-10'),
(2, 5, '2025-01-12'),
(3, 5, '2025-01-15'),
(4, 13, '2025-01-15'),
(5, 2, '2025-01-15'),
(6, 5, '2025-01-22'),
(7, 10, '2025-01-25'),
(1, 1, '2025-01-28'),
(9, 20, '2025-01-30'),
(3, 1, '2025-02-01');

-- Tabela „Klienci” – 10 pozycji

INSERT INTO klienci (imie, nazwisko, adres)
VALUES
('Anna', 'Kowalska', 'ul. Długa 1, Warszawa'),
('Michał', 'Nowak', 'ul. Krótka 5, Kraków'),
('Karolina', 'Wiśniewska', 'ul. Zielona 12, Gdańsk'),
('Tomasz', 'Wójcik', 'ul. Lipowa 9, Poznań'),
('Ewa', 'Kaczmarek', 'ul. Piękna 20, Warszawa'),
('Paweł', 'Lewandowski', 'ul. Słoneczna 3, Kraków'),
('Monika', 'Kamińska', 'ul. Fabryczna 8, Gdańsk'),
('Jakub', 'Mazur', 'ul. Ogrodowa 15, Poznań'),
('Agnieszka', 'Krawczyk', 'ul. Jesionowa 7, Warszawa'),
('Marcin', 'Zieliński', 'ul. Wierzbowa 4, Kraków');

-- 8. Wyświetl wszystkie produkty z wszystkimi danymi od producenta który znajduje się na pozycji 1 w tabeli „Producenci”
CREATE VIEW produkty_producenta1 AS 
SELECT 
prod.id_produktu, 
prod.id_producenta, 
prod.nazwa_produktu, 
prod.opis_produktu, 
prod.cena_netto_zakupu, 
prod.cena_brutto_zakupu, 
prod.cena_netto_sprzedazy, 
prod.cena_brutto_sprzedazy, 
prod.procent_VAT,
p.nazwa_producenta,
p.nip_producenta,
p.data_podpisania_umowy_z_producentem
FROM produkty AS prod 
JOIN producenci AS p ON prod.id_producenta = p.id_producenta
WHERE p.id_producenta = (
	SELECT MIN(id_producenta)
    FROM producenci
);

SELECT * FROM produkty_producenta1;

	## uzylem widoku aby moc odpytac te dane kilka razy !!!
    
-- 9. Posortuj te produkty alfabetycznie po nazwie
SELECT * 
FROM produkty_producenta1 
ORDER BY nazwa_produktu;

## uzylem widoku aby moc odpytac te dane kilka razy !!!

-- 10. Wylicz średnią cenę za produktu od producenta z pozycji 1

WITH srednia AS (
SELECT ROUND(AVG(cena_brutto_sprzedazy), 2) AS srednia_cena
FROM produkty_producenta1
) 
SELECT srednia_cena
FROM srednia;

-- 11. Wyświetl dwie grupy produktów tego producenta:
-- Połowa najtańszych to grupa: „Tanie”
-- Pozostałe to grupa: „Drogie”
SELECT nazwa_produktu, cena_brutto_sprzedazy,
 CASE
	WHEN cena_brutto_sprzedazy > (
    SELECT ROUND(AVG(cena_brutto_sprzedazy),2)
    FROM produkty_producenta1)
    THEN "DROGI"
    ELSE "TANI"
    END AS grupa
FROM produkty_producenta1;

## uzylem widoku aby moc odpytac te dane kilka razy !!!

-- 12. Wyświetl produkty zamówione, wyświetlając tylko ich nazwę

SELECT DISTINCT p.nazwa_produktu
FROM zamowienia z
JOIN produkty p ON z.id_produktu = p.id_produktu;

-- 13. Wyświetl wszystkie produkty zamówione – ograniczając wyświetlanie do 5 pozycji

SELECT
prod.id_produktu, 
prod.id_producenta, 
prod.nazwa_produktu, 
prod.opis_produktu, 
prod.cena_netto_zakupu, 
prod.cena_brutto_zakupu, 
prod.cena_netto_sprzedazy, 
prod.cena_brutto_sprzedazy, 
prod.procent_VAT
FROM zamowienia z
JOIN produkty prod ON z.id_produktu = prod.id_produktu LIMIT 5;

-- 14. Policz łączną wartość wszystkich zamówień

SELECT SUM(prod.cena_brutto_sprzedazy) AS laczna_wartosc_zamowien
FROM zamowienia z
JOIN produkty prod ON prod.id_produktu = z.id_produktu;

-- 15. Wyświetl wszystkie zamówienia wraz z nazwą produktu sortując je wg daty od najstarszego do najnowszego

SELECT 
z.id_zamowienia,
z.id_klienta,
z.id_produktu,
z.data_zamowienia,
p.nazwa_produktu,
p.opis_produktu,
p.cena_brutto_sprzedazy AS cena
FROM zamowienia z 
JOIN produkty p ON p.id_produktu = z.id_produktu 
ORDER BY z.data_zamowienia ASC;

-- 16. Sprawdź czy w tabeli produkty masz uzupełnione wszystkie dane – wyświetl pozycje dla których brakuje danych

## modyfikuje dane aby zapewnic wyniki do polecenia.
ALTER TABLE produkty MODIFY opis_produktu TEXT NULL;
ALTER TABLE produkty MODIFY procent_VAT DECIMAL(4,2) NULL;

INSERT INTO produkty (id_producenta, nazwa_produktu, opis_produktu, cena_netto_zakupu, cena_brutto_zakupu, cena_netto_sprzedazy, cena_brutto_sprzedazy, procent_VAT)
VALUES
(1, 'Czapka', NULL, 15.00, 18.45, 30.00, 36.90, 0.23),
(2, 'Rękawiczki Letnie', 'Rękawiczki lekkie', 10.00, 12.30, 20.00, 24.60, NULL);
SELECT *
FROM produkty
WHERE 
    nazwa_produktu IS NULL OR
    opis_produktu IS NULL OR
    cena_netto_zakupu IS NULL OR
    cena_brutto_zakupu IS NULL OR
    cena_netto_sprzedazy IS NULL OR
    cena_brutto_sprzedazy IS NULL OR
    procent_VAT IS NULL OR
    id_producenta IS NULL;
-- 17. Wyświetl produkt najczęściej sprzedawany wraz z jego ceną

WITH liczba_produktow AS (
	SELECT 
	prod.id_produktu, 
	prod.nazwa_produktu, 
	prod.cena_brutto_sprzedazy, 
	COUNT(*) AS liczba_zamowien
	FROM zamowienia z
	JOIN produkty prod ON prod.id_produktu = z.id_produktu
	GROUP BY prod.id_produktu
)
SELECT 
id_produktu, 
nazwa_produktu, 
cena_brutto_sprzedazy, 
liczba_zamowien
FROM liczba_produktow 
WHERE liczba_zamowien = (
	SELECT MAX(liczba_zamowien)
  FROM liczba_produktow
);
-- 18. Znajdź dzień w którym najwięcej zostało złożonych zamówień

WITH peak_data AS (
    SELECT 
        data_zamowienia,
        COUNT(*) AS liczba_zamowien
    FROM zamowienia
    GROUP BY data_zamowienia
)
SELECT data_zamowienia, liczba_zamowien
FROM peak_data
WHERE liczba_zamowien = (
    SELECT MAX(liczba_zamowien)
    FROM peak_data
);
