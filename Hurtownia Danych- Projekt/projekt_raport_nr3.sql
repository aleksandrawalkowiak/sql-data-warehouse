-- Projekt NR 3 – raport walutowy
-- Baza: projekt_raport_nr3
-- Tabela: kursy_walut_nr3
-- Zakres danych: 01.01.2019 – 01.01.2020

CREATE DATABASE projekt_raport_nr3;

CREATE TABLE kursy_walut_nr3 (
date DATE NOT NULL,
time TIME NOT NULL,
open NUMERIC(10,5),
high NUMERIC(10,5),
low NUMERIC(10,5),
close NUMERIC(10,5),
volume NUMERIC
);

-- Kwerendy --

SELECT AVG(high) AS srednia_high
FROM kursy_walut_nr3
WHERE date >= '2019-01-01' AND date <= '2020-01-01';


SELECT AVG(open - close) AS srednia_roznica_open_close
FROM kursy_walut_nr3
WHERE date >= '2019-01-01' AND date <= '2020-01-01';


SELECT MAX(volume) AS max_volume,
       MIN(volume) AS min_volume
FROM kursy_walut_nr3
WHERE date >= '2019-01-01' AND date <= '2020-01-01';


SELECT 
    CASE 
        WHEN close > open THEN 'wzrostowe'
        WHEN close < open THEN 'spadkowe'
        ELSE 'neutralne'
    END AS typ_swiecy,
    COUNT(*) AS liczba
FROM kursy_walut_nr3
WHERE date >= '2019-01-01' AND date <= '2020-01-01'
GROUP BY typ_swiecy;


SELECT TO_CHAR(DATE_TRUNC('month', date), 'YYYY-MM') AS miesiac,
       AVG(high) AS srednia_high
FROM kursy_walut_nr3
WHERE date >= '2019-01-01' AND date <= '2020-01-01'
GROUP BY miesiac
ORDER BY miesiac;


SELECT TO_CHAR(DATE_TRUNC('month', date), 'YYYY-MM') AS miesiac,
       AVG(open - close) AS srednia_roznica
FROM kursy_walut_nr3
WHERE date >= '2019-01-01' AND date <= '2020-01-01'
GROUP BY miesiac
ORDER BY miesiac;



