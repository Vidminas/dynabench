-- Seed challenge types from live_export/global/challenges_types.json
START TRANSACTION;
SET NAMES utf8mb4 COLLATE utf8mb4_general_ci;
SET character_set_client = 'utf8mb4';
SET character_set_results = 'utf8mb4';
SET character_set_connection = 'utf8mb4';
SET collation_connection = 'utf8mb4_general_ci';

INSERT INTO `challenges_types` (`id`, `name`, `url`) VALUES
(1, 'DADC', 'dadc'),
(2, 'Dataperf', 'dataperf'),
(3, 'BabyLM', 'babylm'),
(4, 'LLM', 'llmms'),
(5, 'Flores', 'flores'),
(6, 'Others', 'others_tasks'),
(7, 'Translation', 'translation')
ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `url`=VALUES(`url`);

COMMIT;
