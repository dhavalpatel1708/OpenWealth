/*
==============================================================================
Project     : OpenWealth
Database    : OpenWealthDB
Description : Creates the OpenWealth database
Author      : Dhaval Patel
Created On  : 2026-07-06
==============================================================================

NOTE:
Run this script using the PostgreSQL 'postgres' database or another
administrative database.

Do NOT run this script while connected to OpenWealthDB.
==============================================================================
*/

-- Create Database
CREATE DATABASE "OpenWealthDB"
WITH
(
    ENCODING = 'UTF8',
    LC_COLLATE = 'C',
    LC_CTYPE = 'C',
    TEMPLATE = template0
);