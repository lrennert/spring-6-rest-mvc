-- Step 1: Run on the 'postgres' database
CREATE USER restadmin WITH PASSWORD 'password';
CREATE DATABASE restdb OWNER restadmin;

-- Step 2: Run on the 'restdb' database
ALTER SCHEMA public OWNER TO restadmin;

-- Even when you run CREATE DATABASE restdb OWNER restadmin;,
-- PostgreSQL still makes the postgres superuser the owner of the default public schema
-- inside it (a security change introduced in PostgreSQL 15).


--------------
-- spring-6 --
--------------
--DROP USER IF EXISTS `restadmin`@`%`;
--CREATE DATABASE IF NOT EXISTS restdb CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
--CREATE USER IF NOT EXISTS `restadmin`@`%` IDENTIFIED WITH mysql_native_password BY 'password';
--GRANT SELECT, INSERT, UPDATE, DELETE, CREATE, DROP, REFERENCES, INDEX, ALTER, EXECUTE, CREATE VIEW, SHOW VIEW,
--CREATE ROUTINE, ALTER ROUTINE, EVENT, TRIGGER ON `restdb`.* TO `restadmin`@`%`;