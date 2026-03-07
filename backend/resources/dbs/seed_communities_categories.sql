-- Seed categories and task_categories from live_export/tasks_categories.json
START TRANSACTION;
SET NAMES utf8mb4 COLLATE utf8mb4_general_ci;
SET character_set_client = 'utf8mb4';
SET character_set_results = 'utf8mb4';
SET character_set_connection = 'utf8mb4';
SET collation_connection = 'utf8mb4_general_ci';

-- categories
INSERT INTO `categories` (`name`) VALUES
('Model in the loop'),
('NLP'),
('Speech'),
('Vision')
ON DUPLICATE KEY UPDATE `name`=VALUES(`name`);

-- task_categories
-- Uses category name lookup so category IDs do not need to be hardcoded.
INSERT INTO `task_categories` (`id_task`, `id_category`) SELECT 1, c.id FROM `categories` c WHERE c.name='Model in the loop' AND NOT EXISTS (SELECT 1 FROM `task_categories` tc WHERE tc.id_task=1 AND tc.id_category=c.id);
INSERT INTO `task_categories` (`id_task`, `id_category`) SELECT 1, c.id FROM `categories` c WHERE c.name='NLP' AND NOT EXISTS (SELECT 1 FROM `task_categories` tc WHERE tc.id_task=1 AND tc.id_category=c.id);
INSERT INTO `task_categories` (`id_task`, `id_category`) SELECT 2, c.id FROM `categories` c WHERE c.name='Model in the loop' AND NOT EXISTS (SELECT 1 FROM `task_categories` tc WHERE tc.id_task=2 AND tc.id_category=c.id);
INSERT INTO `task_categories` (`id_task`, `id_category`) SELECT 2, c.id FROM `categories` c WHERE c.name='NLP' AND NOT EXISTS (SELECT 1 FROM `task_categories` tc WHERE tc.id_task=2 AND tc.id_category=c.id);
INSERT INTO `task_categories` (`id_task`, `id_category`) SELECT 3, c.id FROM `categories` c WHERE c.name='Model in the loop' AND NOT EXISTS (SELECT 1 FROM `task_categories` tc WHERE tc.id_task=3 AND tc.id_category=c.id);
INSERT INTO `task_categories` (`id_task`, `id_category`) SELECT 3, c.id FROM `categories` c WHERE c.name='NLP' AND NOT EXISTS (SELECT 1 FROM `task_categories` tc WHERE tc.id_task=3 AND tc.id_category=c.id);
INSERT INTO `task_categories` (`id_task`, `id_category`) SELECT 5, c.id FROM `categories` c WHERE c.name='Model in the loop' AND NOT EXISTS (SELECT 1 FROM `task_categories` tc WHERE tc.id_task=5 AND tc.id_category=c.id);
INSERT INTO `task_categories` (`id_task`, `id_category`) SELECT 5, c.id FROM `categories` c WHERE c.name='NLP' AND NOT EXISTS (SELECT 1 FROM `task_categories` tc WHERE tc.id_task=5 AND tc.id_category=c.id);
INSERT INTO `task_categories` (`id_task`, `id_category`) SELECT 12, c.id FROM `categories` c WHERE c.name='NLP' AND NOT EXISTS (SELECT 1 FROM `task_categories` tc WHERE tc.id_task=12 AND tc.id_category=c.id);
INSERT INTO `task_categories` (`id_task`, `id_category`) SELECT 12, c.id FROM `categories` c WHERE c.name='Vision' AND NOT EXISTS (SELECT 1 FROM `task_categories` tc WHERE tc.id_task=12 AND tc.id_category=c.id);
INSERT INTO `task_categories` (`id_task`, `id_category`) SELECT 25, c.id FROM `categories` c WHERE c.name='NLP' AND NOT EXISTS (SELECT 1 FROM `task_categories` tc WHERE tc.id_task=25 AND tc.id_category=c.id);
INSERT INTO `task_categories` (`id_task`, `id_category`) SELECT 27, c.id FROM `categories` c WHERE c.name='Vision' AND NOT EXISTS (SELECT 1 FROM `task_categories` tc WHERE tc.id_task=27 AND tc.id_category=c.id);
INSERT INTO `task_categories` (`id_task`, `id_category`) SELECT 38, c.id FROM `categories` c WHERE c.name='Vision' AND NOT EXISTS (SELECT 1 FROM `task_categories` tc WHERE tc.id_task=38 AND tc.id_category=c.id);
INSERT INTO `task_categories` (`id_task`, `id_category`) SELECT 39, c.id FROM `categories` c WHERE c.name='NLP' AND NOT EXISTS (SELECT 1 FROM `task_categories` tc WHERE tc.id_task=39 AND tc.id_category=c.id);
INSERT INTO `task_categories` (`id_task`, `id_category`) SELECT 40, c.id FROM `categories` c WHERE c.name='Speech' AND NOT EXISTS (SELECT 1 FROM `task_categories` tc WHERE tc.id_task=40 AND tc.id_category=c.id);
INSERT INTO `task_categories` (`id_task`, `id_category`) SELECT 41, c.id FROM `categories` c WHERE c.name='NLP' AND NOT EXISTS (SELECT 1 FROM `task_categories` tc WHERE tc.id_task=41 AND tc.id_category=c.id);
INSERT INTO `task_categories` (`id_task`, `id_category`) SELECT 53, c.id FROM `categories` c WHERE c.name='Model in the loop' AND NOT EXISTS (SELECT 1 FROM `task_categories` tc WHERE tc.id_task=53 AND tc.id_category=c.id);

COMMIT;
