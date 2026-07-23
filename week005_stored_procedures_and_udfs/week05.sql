-- https://www.frostyfri.day/en/challenges/blog/2022/07/15/week-5-stored-procedures-udfs

USE WAREHOUSE SNOWFLAKE_LEARNING_WH;
USE DATABASE FROSTY_FRIDAY;
CREATE OR REPLACE SCHEMA week005;

CREATE TABLE week005 (number NUMBER);

DESCRIBE TABLE week005;

INSERT INTO week005 VALUES (1), (2), (3), (4), (5);

SELECT * fROM week005;

CREATE FUNCTION multiply_by3(n NUMBER)
    RETURNS NUMBER
    AS
    $$
    BEGIN
      RETURN n * 3;
    END
    $$;

SELECT
    number AS ORIGINAL_NUM,
    multiply_by3(number)
from week005;