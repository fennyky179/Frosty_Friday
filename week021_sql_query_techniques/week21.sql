use warehouse snowflake_learning_wh;
use database frosty_friday;
create schema week021;

use schema week021;

create or replace table hero_powers (
hero_name VARCHAR(50),
flight VARCHAR(50),
laser_eyes VARCHAR(50),
invisibility VARCHAR(50),
invincibility VARCHAR(50),
psychic VARCHAR(50),
magic VARCHAR(50),
super_speed VARCHAR(50),
super_strength VARCHAR(50)
);
insert into hero_powers (hero_name, flight, laser_eyes, invisibility, invincibility, psychic, magic, super_speed, super_strength) values ('The Impossible Guard', '++', '-', '-', '-', '-', '-', '-', '+');
insert into hero_powers (hero_name, flight, laser_eyes, invisibility, invincibility, psychic, magic, super_speed, super_strength) values ('The Clever Daggers', '-', '+', '-', '-', '-', '-', '-', '++');
insert into hero_powers (hero_name, flight, laser_eyes, invisibility, invincibility, psychic, magic, super_speed, super_strength) values ('The Quick Jackal', '+', '-', '++', '-', '-', '-', '-', '-');
insert into hero_powers (hero_name, flight, laser_eyes, invisibility, invincibility, psychic, magic, super_speed, super_strength) values ('The Steel Spy', '-', '++', '-', '-', '+', '-', '-', '-');
insert into hero_powers (hero_name, flight, laser_eyes, invisibility, invincibility, psychic, magic, super_speed, super_strength) values ('Agent Thundering Sage', '++', '+', '-', '-', '-', '-', '-', '-');
insert into hero_powers (hero_name, flight, laser_eyes, invisibility, invincibility, psychic, magic, super_speed, super_strength) values ('Mister Unarmed Genius', '-', '-', '-', '-', '-', '-', '-', '-');
insert into hero_powers (hero_name, flight, laser_eyes, invisibility, invincibility, psychic, magic, super_speed, super_strength) values ('Doctor Galactic Spectacle', '-', '-', '-', '++', '-', '-', '-', '+');
insert into hero_powers (hero_name, flight, laser_eyes, invisibility, invincibility, psychic, magic, super_speed, super_strength) values ('Master Rapid Illusionist', '-', '-', '-', '-', '++', '-', '+', '-');
insert into hero_powers (hero_name, flight, laser_eyes, invisibility, invincibility, psychic, magic, super_speed, super_strength) values ('Galactic Gargoyle', '+', '-', '-', '-', '-', '-', '++', '-');
insert into hero_powers (hero_name, flight, laser_eyes, invisibility, invincibility, psychic, magic, super_speed, super_strength) values ('Alley Cat', '-', '++', '-', '-', '-', '-', '-', '+');

select
    hero_name,
    case
        when flight = '++' then 'FLIGHT'
        when laser_eyes = '++' then 'LASER_EYES'
        when invisibility = '++' then 'INVISIBILITY'
        when invincibility = '++' then 'INVINCIBILITY'
        when psychic = '++' then 'PSYCHIC'
        when magic = '++' then 'MAGIC'
        when super_speed = '++' then 'SUPER_SPEED'
        when super_strength = '++' then 'SUPER_STRENGTH'
        end as main_power,
        case
        when flight = '+' then 'FLIGHT'
        when laser_eyes = '+' then 'LASER_EYES'
        when invisibility = '+' then 'INVISIBILITY'
        when invincibility = '+' then 'INVINCIBILITY'
        when psychic = '+' then 'PSYCHIC'
        when magic = '+' then 'MAGIC'
        when super_speed = '+' then 'SUPER_SPEED'
        when super_strength = '+' then 'SUPER_STRENGTH'
        end as secondary_power
from hero_powers
where main_power is not null or secondary_power is not null;