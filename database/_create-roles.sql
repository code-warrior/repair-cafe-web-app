-- 1. Create the three privilege roles
CREATE ROLE IF NOT EXISTS
      `app_read`,
      `app_write`,
      `app_developer`;

-- 2. app_read: Read-only access to tables and views
GRANT SELECT
  ON `repair-cafe--LOCATION`.*
  TO `app_read`;

-- 3. app_write: Standard application CRUD access (no schema changes)
GRANT SELECT, INSERT, UPDATE, EXECUTE
  ON `repair-cafe--LOCATION`.*
  TO `app_write`;

-- 4. app_developer: Full DDL/DML access to manage tables, triggers,
--    views, and routines
GRANT SELECT, INSERT, UPDATE, DELETE,
      CREATE, ALTER, DROP, INDEX,
      CREATE EVENT,
      CREATE VIEW, SHOW VIEW,
      CREATE ROUTINE, ALTER ROUTINE, EXECUTE,
      TRIGGER, REFERENCES
  ON `repair-cafe--LOCATION`.*
  TO `app_developer`;

-- Create accounts for each tier
CREATE USER IF NOT EXISTS `reader`@`localhost`
       IDENTIFIED BY 'ENTER_STRONG_PASSWORD__READ';
CREATE USER IF NOT EXISTS `writer`@`localhost`
       IDENTIFIED BY 'ENTER_STRONG_PASSWORD__WRITE';
CREATE USER IF NOT EXISTS `developer`@`localhost`
       IDENTIFIED BY 'ENTER_STRONG_PASSWORD__DEV';

-- Assign the roles to the corresponding users
GRANT `app_read`      TO `reader`@`localhost`;
GRANT `app_write`     TO `writer`@`localhost`;
GRANT `app_developer` TO `developer`@`localhost`;

-- Make the roles active automatically whenever the users connect
SET DEFAULT ROLE `app_read`      TO `reader`@`localhost`;
SET DEFAULT ROLE `app_write`     TO `writer`@`localhost`;
SET DEFAULT ROLE `app_developer` TO `developer`@`localhost`;

FLUSH PRIVILEGES;
