-- 0002_status_and_status_descriptions.sql
-- Migration: replace `active` column with `status` and create `status_descriptions`

-- 1) Create status_descriptions table
CREATE TABLE IF NOT EXISTS `status_descriptions` (
  `id` SMALLINT UNSIGNED NOT NULL PRIMARY KEY,
  `key` VARCHAR(50) NOT NULL UNIQUE,
  `label` VARCHAR(100) NOT NULL,
  `description` TEXT DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- 2) Add status column to users (nullable for migration)
ALTER TABLE `users` ADD COLUMN `status` SMALLINT UNSIGNED DEFAULT NULL;

-- 3) Populate status_descriptions with initial values
INSERT INTO `status_descriptions` (`id`, `key`, `label`, `description`) VALUES
(1, 'active', 'Active', 'User account is active'),
(2, 'pending', 'Pending', 'User registration pending verification'),
(3, 'suspended', 'Suspended', 'User account suspended'),
(4, 'deleted', 'Deleted', 'User account deleted (soft)')
ON DUPLICATE KEY UPDATE `label`=VALUES(`label`), `description`=VALUES(`description`);

-- 4) Backfill status from active: active=1 -> status=1 (active); active=0 -> status=3 (suspended)
UPDATE `users` SET `status` = CASE WHEN `active` = 1 THEN 1 ELSE 3 END WHERE `status` IS NULL;

-- 5) Drop active column
ALTER TABLE `users` DROP COLUMN `active`;

-- 6) Make status NOT NULL with default active
ALTER TABLE `users` MODIFY COLUMN `status` SMALLINT UNSIGNED NOT NULL DEFAULT 1;
