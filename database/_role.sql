CREATE TABLE `role` (
  `id`          TINYINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `title`       VARCHAR(32)      NOT NULL UNIQUE,
  `description` VARCHAR(255)     NULL,

  PRIMARY KEY (`id`),

  CONSTRAINT `check_role_title_not_empty` CHECK (
    CHAR_LENGTH(TRIM(`title`)) > 0
  );
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

DELIMITER $$

CREATE TRIGGER trg_role_before_insert
BEFORE INSERT ON `role`
FOR EACH ROW
BEGIN
  SET NEW.title       = LOWER(TRIM(NEW.title));
  SET NEW.description = NULLIF(TRIM(NEW.description), '');
END$$

CREATE TRIGGER trg_role_before_update
BEFORE UPDATE ON `role`
FOR EACH ROW
BEGIN
  SET NEW.title       = LOWER(TRIM(NEW.title));
  SET NEW.description = NULLIF(TRIM(NEW.description), '');
END$$

DELIMITER ;
