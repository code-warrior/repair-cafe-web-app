CREATE TABLE `member_status` (
  `member_id`  INT UNSIGNED     NOT NULL,
  `status_id`  TINYINT UNSIGNED NOT NULL,
  `changed_at` TIMESTAMP        NOT NULL DEFAULT CURRENT_TIMESTAMP,

  PRIMARY KEY (`member_id`, `status_id`),

  CONSTRAINT `fk_member_status_member`
    FOREIGN KEY (`member_id`) REFERENCES `member` (`id`)
    ON DELETE CASCADE
    ON UPDATE CASCADE,

  CONSTRAINT `fk_member_status_status`
    FOREIGN KEY (`status_id`) REFERENCES `status` (`id`)
    ON DELETE RESTRICT
    ON UPDATE CASCADE,

  INDEX `idx_member_status_status_id` (`status_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
