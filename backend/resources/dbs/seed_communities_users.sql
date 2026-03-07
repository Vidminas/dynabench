-- Seed ownership for all seeded community tasks.
-- This script creates/updates one canonical user matching db.sql example fields,
-- removes existing owner mappings for the seeded tasks, and assigns that user as owner.

START TRANSACTION;
SET NAMES utf8mb4 COLLATE utf8mb4_general_ci;
SET character_set_client = 'utf8mb4';
SET character_set_results = 'utf8mb4';
SET character_set_connection = 'utf8mb4';
SET collation_connection = 'utf8mb4_general_ci';

-- Canonical user matching db.sql example user (password changed to dynabench hash)
-- Plaintext password for this seeded user: dynabench
INSERT INTO `users` (
  `id`,
  `username`,
  `email`,
  `password`,
  `realname`,
  `affiliation`,
  `examples_verified_correct`,
  `examples_submitted`,
  `examples_verified`,
  `avatar_url`,
  `models_submitted`,
  `unseen_notifications`,
  `streak_days`,
  `streak_examples`,
  `admin`,
  `total_fooled`,
  `total_verified_fooled`,
  `total_retracted`,
  `api_token`,
  `metadata_json`,
  `total_verified_not_correct_fooled`
) VALUES (
  1,
  'user1',
  'user1@example.com',
  'scrypt:32768:8:1$pozjjVHIyjb0EVCK$705a90b457f9b8443b82c700216d089ad37015cacad5e5c9bf4f486bc9f72244c3c4e1107d1bdba30d3d007a13b0dbcc459c6b872482565d5938588eb9d13625',
  'John Doe',
  'Company A',
  10,
  20,
  15,
  'https://example.com/avatar1.jpg',
  5,
  2,
  30,
  50,
  0,
  8,
  6,
  2,
  'token1',
  '{"key1": "value1"}',
  3
)
ON DUPLICATE KEY UPDATE
  `username`=VALUES(`username`),
  `email`=VALUES(`email`),
  `password`=VALUES(`password`),
  `realname`=VALUES(`realname`),
  `affiliation`=VALUES(`affiliation`),
  `examples_verified_correct`=VALUES(`examples_verified_correct`),
  `examples_submitted`=VALUES(`examples_submitted`),
  `examples_verified`=VALUES(`examples_verified`),
  `avatar_url`=VALUES(`avatar_url`),
  `models_submitted`=VALUES(`models_submitted`),
  `unseen_notifications`=VALUES(`unseen_notifications`),
  `streak_days`=VALUES(`streak_days`),
  `streak_examples`=VALUES(`streak_examples`),
  `admin`=VALUES(`admin`),
  `total_fooled`=VALUES(`total_fooled`),
  `total_verified_fooled`=VALUES(`total_verified_fooled`),
  `total_retracted`=VALUES(`total_retracted`),
  `api_token`=VALUES(`api_token`),
  `metadata_json`=VALUES(`metadata_json`),
  `total_verified_not_correct_fooled`=VALUES(`total_verified_not_correct_fooled`);

-- Resolve the actual owner user id in case username/email already existed with a different id.
SET @owner_uid := (
  SELECT `id` FROM `users`
  WHERE `email`='user1@example.com' OR `username`='user1'
  ORDER BY `id` ASC
  LIMIT 1
);

-- Task IDs from seed_communities_tasks.sql
-- 1,2,3,5,12,16,17,18,25,27,31,38,39,40,41,42,46,47,49,50,51,52,53,54,55,56,58,63,64,65,67,68,70,71

-- Remove existing owners for these tasks
DELETE FROM `task_user_permissions`
WHERE `type`='owner'
  AND `tid` IN (1,2,3,5,12,16,17,18,25,27,31,38,39,40,41,42,46,47,49,50,51,52,53,54,55,56,58,63,64,65,67,68,70,71);

-- Assign canonical user as owner for all seeded tasks (idempotent, safe without unique constraint).
INSERT INTO `task_user_permissions` (`uid`, `type`, `tid`)
SELECT @owner_uid, 'owner', t.id
FROM `tasks` t
WHERE t.id IN (1,2,3,5,12,16,17,18,25,27,31,38,39,40,41,42,46,47,49,50,51,52,53,54,55,56,58,63,64,65,67,68,70,71)
  AND NOT EXISTS (
    SELECT 1
    FROM `task_user_permissions` tup
    WHERE tup.`uid`=@owner_uid AND tup.`type`='owner' AND tup.`tid`=t.id
  );

COMMIT;
