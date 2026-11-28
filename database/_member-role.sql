CREATE TABLE `member_role` (
  `member_id`   INT UNSIGNED     NOT NULL,
  `role_id`     TINYINT UNSIGNED NOT NULL,
  `assigned_at` TIMESTAMP        NOT NULL DEFAULT CURRENT_TIMESTAMP,

  PRIMARY KEY (`member_id`, `role_id`),

  CONSTRAINT `fk_member_role_member`
    FOREIGN KEY (`member_id`)
    REFERENCES `member` (`id`)
    ON DELETE CASCADE
    ON UPDATE CASCADE,

  CONSTRAINT `fk_member_role_role`
    FOREIGN KEY (`role_id`)
    REFERENCES `role` (`id`)
    ON DELETE RESTRICT
    ON UPDATE CASCADE,

  INDEX `idx_member_role_role_id` (`role_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
