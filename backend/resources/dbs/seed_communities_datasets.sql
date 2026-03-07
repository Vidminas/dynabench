-- Seed datasets from live_export/tasks/*/datasets.json
START TRANSACTION;
SET NAMES utf8mb4 COLLATE utf8mb4_general_ci;
SET character_set_client = 'utf8mb4';
SET character_set_results = 'utf8mb4';
SET character_set_connection = 'utf8mb4';
SET collation_connection = 'utf8mb4_general_ci';

INSERT INTO `datasets` (`id`, `name`, `tid`, `rid`, `desc`, `access_type`, `longdesc`, `source_url`, `log_access_type`, `tags`, `has_downstream`, `weight`) VALUES
(1, 'mnli-dev-mismatched', 1, 0, NULL, 'standard', 'The Multi-Genre Natural Language Inference (MultiNLI)
dataset. The "mismatched" genre dev set (9/11, Face-to-face, Letters, Oxford
University Press, Verbatim).', 'https://cims.nyu.edu/~sbowman/multinli/paper.pdf', 'owner', 1, 0, NULL),
(2, 'mnli-dev-matched', 1, 0, NULL, 'standard', 'The Multi-Genre Natural Language Inference (MultiNLI)
dataset. The "matched" genre dev set (Goverment, Fiction, Telephone, Travel, Slate).', 'https://cims.nyu.edu/~sbowman/multinli/paper.pdf', 'owner', 1, 0, NULL),
(3, 'snli-dev', 1, 0, NULL, 'standard', 'The Stanford Natural Language Inference (SNLI)
dataset dev set.', 'https://nlp.stanford.edu/pubs/snli_paper.pdf', 'owner', 1, 0, NULL),
(4, 'snli-test', 1, 1, NULL, 'scoring', 'The Stanford Natural Language Inference (SNLI)
dataset test set.', 'https://nlp.stanford.edu/pubs/snli_paper.pdf', 'owner', 1, 0, NULL),
(5, 'anli-r1-dev', 1, 1, NULL, 'standard', 'The Adversarial Natural Language Inference (ANLI)
dataset, round 1, dev set.', 'https://arxiv.org/abs/1910.14599', 'owner', 1, 0, NULL),
(7, 'anli-r2-dev', 1, 2, NULL, 'standard', 'The Adversarial Natural Language Inference (ANLI)
dataset, round 2, dev set.', 'https://arxiv.org/abs/1910.14599', 'owner', 1, 0, NULL),
(8, 'anli-r2-test', 1, 3, NULL, 'scoring', 'The Adversarial Natural Language Inference (ANLI)
dataset, round 2, test set.', 'https://arxiv.org/abs/1910.14599', 'owner', 1, 0, NULL),
(10, 'anli-r3-test', 1, 4, NULL, 'scoring', 'The Adversarial Natural Language Inference (ANLI)
dataset, round 3, test set.', 'https://arxiv.org/abs/1910.14599', 'owner', 1, 0, NULL),
(11, 'dynasent-r1-test', 3, 1, NULL, 'scoring', 'The DynaSent dynamic benchmark for Sentiment
Analysis, round 1, test set.', 'https://arxiv.org/abs/2012.15349', 'owner', 1, 0, NULL),
(12, 'dynasent-r2-test', 3, 2, NULL, 'scoring', 'The DynaSent dynamic benchmark for Sentiment
Analysis, round 2, test set.', 'https://arxiv.org/abs/2012.15349', 'owner', 1, 0, NULL),
(13, 'aqa-r1-test', 2, 2, NULL, 'scoring', 'The Adversarial QA dataset from "Beat the AI",
round 1, combined test set.', 'https://arxiv.org/abs/2002.00293', 'owner', 1, 0, NULL),
(20, 'dynasent-r1-dev', 3, 1, NULL, 'standard', 'The DynaSent dynamic benchmark for Sentiment Analysis,
round 1, dev set.', 'https://arxiv.org/abs/2012.15349', 'owner', 1, 0, NULL),
(21, 'dynasent-r2-dev', 3, 2, NULL, 'standard', 'The DynaSent dynamic benchmark for Sentiment
Analysis, round 2, dev set.', 'https://arxiv.org/abs/2012.15349', 'owner', 1, 0, NULL),
(22, 'amazon-review-test', 3, 0, NULL, 'standard', 'Three-label Amazon review dataset from
"Character-level Convolutional Networks for Text Classification",
subsampled test set.', 'https://arxiv.org/abs/1509.01626', 'owner', 1, 0, NULL),
(23, 'amazon-review-dev', 3, 0, NULL, 'standard', 'Three-label Amazon review dataset from "Character-level
Convolutional Networks for Text Classification", subsampled dev set.', 'https://arxiv.org/abs/1509.01626', 'owner', 1, 0, NULL),
(24, 'yelp-review-test', 3, 0, NULL, 'standard', 'Three-label Yelp review dataset from "Character-level
Convolutional Networks for Text Classification", subsampled test set.', 'https://arxiv.org/abs/1509.01626', 'owner', 1, 0, NULL),
(25, 'yelp-review-dev', 3, 0, NULL, 'standard', 'Three-label Yelp review dataset from
"Character-level Convolutional Networks for Text Classification",
subsampled dev set.', 'https://arxiv.org/abs/1509.01626', 'owner', 1, 0, NULL),
(26, 'sst3-test', 3, 3, NULL, 'scoring', 'Three-label version of the Stanford Sentiment
Treebank, test set.', 'https://nlp.stanford.edu/~socherr/EMNLP2013_RNTN.pdf', 'owner', 1, 0, NULL),
(27, 'sst3-dev', 3, 0, NULL, 'standard', 'Three-label version of the Stanford Sentiment
Treebank, dev set.', 'https://nlp.stanford.edu/~socherr/EMNLP2013_RNTN.pdf', 'owner', 1, 0, NULL),
(28, 'aqa-r1-dev', 2, 1, NULL, 'standard', 'The Adversarial QA dataset from "Beat the AI",
round 1, combined dev set.', 'https://arxiv.org/abs/2002.00293', 'owner', 1, 0, NULL),
(29, 'bio-asq-dev', 2, 0, NULL, 'standard', 'Large-scale biomedical semantic indexing and
question answering challenge, dev set, via the MRQA 2019 shared task.', 'http://bioasq.org/', 'owner', 1, 0, NULL),
(30, 'drop-dev', 2, 0, NULL, 'standard', 'Adversarially-created reading comprehension benchmark
requiring discrete reasoning over paragraphs, dev set, via the MRQA 2019 shared task.
', 'https://arxiv.org/abs/2104.14690', 'owner', 1, 0, NULL),
(31, 'duo-rc-paraphrase-rc-dev', 2, 0, NULL, 'standard', 'Complex language understanding dataset for reading
comprehension using paraphrases, dev set, via the MRQA 2019 shared task.', 'https://arxiv.org/abs/1804.07927', 'owner', 1, 0, NULL),
(32, 'hotpot-qa-dev', 2, 0, NULL, 'standard', 'Multi-hop question answering dataset, dev set,
via the MRQA 2019 shared task.', 'https://arxiv.org/abs/1809.09600', 'owner', 1, 0, NULL),
(33, 'natural-questions-short-dev', 2, 0, NULL, 'standard', 'Natural Questions corpus, a question answering dataset
consisting of real anonymized, aggregated queries issued to the Google search engine,
dev set, via the MRQA 2019 shared task.', 'https://research.google/pubs/pub47761/', 'owner', 1, 0, NULL),
(34, 'news-qa-dev', 2, 0, NULL, 'standard', 'Challenging machine comprehension dataset over
news articles, dev set, via the MRQA 2019 shared task.', 'https://arxiv.org/abs/1611.09830', 'owner', 1, 0, NULL),
(35, 'race-dev', 2, 0, NULL, 'standard', 'Large-scale multiple-choice reading comprehension
dataset based on examinations, dev set, via the MRQA 2019 shared task.', 'https://arxiv.org/abs/1704.04683', 'owner', 1, 0, NULL),
(36, 'relation-extraction-dev', 2, 0, NULL, 'standard', 'A question answering dataset derived from the
WikiReading slot filling task, zero-shot benchmark split, dev set, via the MRQA
2019 shared task.', 'https://arxiv.org/abs/1706.04115', 'owner', 1, 0, NULL),
(37, 'search-qa-dev', 2, 0, NULL, 'standard', 'Question answering dataset augmented with context
from a search engine, dev set, via the MRQA 2019 shared task.', 'https://arxiv.org/abs/1704.05179', 'owner', 1, 0, NULL),
(38, 'squad-dev', 2, 1, NULL, 'scoring', 'The Stanford Question Answering Dataset (SQuAD)
reading comprehension benchmark, dev set.', 'https://arxiv.org/abs/1606.05250', 'owner', 1, 0, NULL),
(39, 'textbook-qa-dev', 2, 0, NULL, 'standard', 'Subset of the textbook question answering dataset for
multimodal machine comprehension, excluding examples with diagrams and yes/no
questions, dev set, via the MRQA 2019 shared task.', 'https://arxiv.org/pdf/1910.09753.pdf', 'owner', 1, 0, NULL),
(40, 'trivia-qa-web-dev', 2, 0, NULL, 'standard', 'Large-scale challenge dataset for reading comprehension
based on trivia, dev set, via the MRQA 2019 shared task.', 'https://arxiv.org/abs/1705.03551', 'owner', 1, 0, NULL),
(41, 'hatecheck', 5, 0, NULL, 'standard', 'Functional Test Suite for Hate Speech Detection
Models', 'https://arxiv.org/abs/2012.15606', 'owner', 1, 0, NULL),
(44, 'ahs-r1-test', 5, 1, NULL, 'scoring', 'The Adversarial Hate Speech dataset from "Learning
from the Worst", round 1, test set.', 'https://arxiv.org/abs/2012.15761', 'owner', 1, 0, NULL),
(45, 'ahs-r2-test', 5, 2, NULL, 'scoring', 'The Adversarial Hate Speech dataset from "Learning
from the Worst", round 2, test set.', 'https://arxiv.org/abs/2012.15761', 'owner', 1, 0, NULL),
(46, 'ahs-r3-test', 5, 3, NULL, 'scoring', 'The Adversarial Hate Speech dataset from "Learning
from the Worst", round 3, test set.', 'https://arxiv.org/abs/2012.15761', 'owner', 1, 0, NULL),
(47, 'ahs-r4-test', 5, 4, NULL, 'scoring', 'The Adversarial Hate Speech dataset from
"Learning from the Worst", round 4, test set.', 'https://arxiv.org/abs/2012.15761', 'owner', 1, 0, NULL),
(48, 'ahs-r1-dev', 5, 1, NULL, 'standard', 'The Adversarial Hate Speech dataset from
"Learning from the Worst", round 1, dev set.', 'https://arxiv.org/abs/2012.15761', 'owner', 1, 0, NULL),
(49, 'ahs-r2-dev', 5, 2, NULL, 'standard', 'The Adversarial Hate Speech dataset from
"Learning from the Worst", round 2, dev set.', 'https://arxiv.org/abs/2012.15761', 'owner', 1, 0, NULL),
(50, 'ahs-r3-dev', 5, 3, NULL, 'standard', 'The Adversarial Hate Speech dataset from
"Learning from the Worst", round 3, dev set.', 'https://arxiv.org/abs/2012.15761', 'owner', 1, 0, NULL),
(51, 'ahs-r4-dev', 5, 4, NULL, 'standard', 'The Adversarial Hate Speech dataset from
"Learning from the Worst", round 4, dev set.', 'https://arxiv.org/abs/2012.15761', 'owner', 1, 0, NULL),
(53, 'flores101-full-devtest', 18, 1, NULL, 'standard', 'FLoRes is a benchmark dataset for machine
        translation between English and low-resource languages.', 'https://ai.facebook.com/research/publications/the-flores-101-evaluation-benchmark-for-low-resource-and-multilingual-machine-translation', 'owner', 1, 0, NULL),
(54, 'flores101-full-test', 18, 1, NULL, 'scoring', 'FLoRes is a benchmark dataset for machine
        translation between English and low-resource languages.', 'https://ai.facebook.com/research/publications/the-flores-101-evaluation-benchmark-for-low-resource-and-multilingual-machine-translation', 'owner', 1, 0, NULL),
(55, 'flores101-small1-dev', 16, 1, NULL, 'standard', 'FLoRes is a benchmark dataset for machine
        translation between English and low-resource languages.', 'https://ai.facebook.com/research/publications/the-flores-101-evaluation-benchmark-for-low-resource-and-multilingual-machine-translation', 'owner', 1, 0, NULL),
(56, 'flores101-small1-devtest', 16, 1, NULL, 'standard', 'FLoRes is a benchmark dataset for machine
        translation between English and low-resource languages.', 'https://ai.facebook.com/research/publications/the-flores-101-evaluation-benchmark-for-low-resource-and-multilingual-machine-translation', 'owner', 1, 0, NULL),
(57, 'flores101-small1-test', 16, 1, NULL, 'scoring', 'FLoRes is a benchmark dataset for machine
        translation between English and low-resource languages.', 'https://ai.facebook.com/research/publications/the-flores-101-evaluation-benchmark-for-low-resource-and-multilingual-machine-translation', 'owner', 1, 0, NULL),
(58, 'flores101-small2-dev', 17, 1, NULL, 'standard', 'FLoRes is a benchmark dataset for machine
        translation between English and low-resource languages.', 'https://ai.facebook.com/research/publications/the-flores-101-evaluation-benchmark-for-low-resource-and-multilingual-machine-translation', 'owner', 1, 0, NULL),
(59, 'flores101-small2-devtest', 17, 1, NULL, 'standard', 'FLoRes is a benchmark dataset for machine
        translation between English and low-resource languages.', 'https://ai.facebook.com/research/publications/the-flores-101-evaluation-benchmark-for-low-resource-and-multilingual-machine-translation', 'owner', 1, 0, NULL),
(60, 'flores101-small2-test', 17, 1, NULL, 'scoring', NULL, NULL, 'owner', 1, 0, NULL),
(61, 'ahs-r5-test', 5, 5, NULL, 'scoring', NULL, NULL, 'owner', 1, 0, NULL),
(62, 'ahs-r6-test', 5, 6, NULL, 'scoring', NULL, NULL, 'owner', 1, 0, NULL),
(63, 'ahs-r7-test', 5, 7, NULL, 'scoring', NULL, NULL, 'owner', 1, 0, NULL),
(64, 'ahs-r5-dev', 5, 5, NULL, 'standard', NULL, NULL, 'owner', 1, 0, NULL),
(65, 'ahs-r6-dev', 5, 6, NULL, 'standard', NULL, NULL, 'owner', 1, 0, NULL),
(66, 'ahs-r7-dev', 5, 7, NULL, 'standard', NULL, NULL, 'owner', 1, 0, NULL),
(67, 'hatemoji-check', 5, 0, NULL, 'standard', NULL, NULL, 'owner', 1, 0, NULL),
(69, 'avqa-dev', 12, 0, NULL, 'standard', 'Adversarial VQA is a VQA benchmark that was collected with humans and models in-the-loop for evaluating the robustness of state-of-the-art VQA systems. This dataset was collected over three rounds outside of Dynabench.', 'https://arxiv.org/abs/2106.00245', 'owner', 1, 0, NULL),
(70, 'avqa-test', 12, 0, NULL, 'scoring', 'Adversarial VQA is a VQA benchmark that was collected with humans and models in-the-loop for evaluating the robustness of state-of-the-art VQA systems. This dataset was collected over three rounds outside of Dynabench.', 'https://arxiv.org/abs/2106.00245', 'owner', 1, 0, NULL),
(71, 'advqa-test', 12, 1, NULL, 'scoring', 'Adversarial VQA is a VQA benchmark that was collected with humans and models in-the-loop for evaluating the robustness of state-of-the-art VQA systems. This dataset was collected over one round on Dynabench.', 'https://arxiv.org/abs/2106.02280', 'owner', 1, 0, NULL),
(72, 'advqa-dev', 12, 1, NULL, 'standard', 'Adversarial VQA is a VQA benchmark that was collected with humans and models in-the-loop for evaluating the robustness of state-of-the-art VQA systems. This dataset was collected over one round on Dynabench.', 'https://arxiv.org/abs/2106.02280', 'owner', 1, 0, NULL),
(84, 'quizbowl-dev-full-question', 25, 0, NULL, 'scoring', NULL, NULL, 'owner', 1, 0, NULL),
(237, 'anli-r3-test-fairscore', 1, 0, NULL, 'hidden', NULL, NULL, 'owner', 1, 0, NULL),
(238, 'fairscore-anli-test-r3', 1, 4, NULL, 'hidden', 'fairscore perturbed test set', NULL, 'owner', 1, 0, NULL),
(239, '03-11-fairscore-anli-r3-test', 1, 4, NULL, 'hidden', NULL, NULL, 'owner', 1, 0, NULL),
(240, 'anli-r3-dev', 1, 3, NULL, 'standard', 'The Adversarial Natural Language Inference (ANLI)
dataset, round 3, dev set.', NULL, 'owner', 1, 0, NULL),
(241, 'anli-r1-test', 1, 2, NULL, 'hidden', 'The Adversarial Natural Language Inference (ANLI)
dataset, round 1, test set.', NULL, 'owner', 1, 0, NULL),
(242, 'superglue-winogender', 1, 3, NULL, 'standard', NULL, NULL, 'owner', 1, 0, NULL),
(243, 'fairscore-anli-test-r3-gender', 1, 4, NULL, 'hidden', NULL, NULL, 'owner', 1, 0, NULL),
(244, 'fairscore-anli-test-r3-race', 1, 4, NULL, 'hidden', NULL, NULL, 'owner', 1, 0, NULL),
(245, 'fairscore-anli-test-r3-age', 1, 4, NULL, 'hidden', NULL, NULL, 'owner', 1, 0, NULL),
(249, '01g317-flipped', 38, 1, NULL, 'scoring', NULL, NULL, 'owner', 1, 0, NULL),
(250, '04hgtk-flipped', 38, 1, NULL, 'scoring', NULL, NULL, 'owner', 1, 0, NULL),
(251, '04rky-flipped', 38, 1, NULL, 'scoring', NULL, NULL, 'owner', 1, 0, NULL),
(252, '09j2d-flipped', 38, 1, NULL, 'scoring', NULL, NULL, 'owner', 1, 0, NULL),
(253, '01g317', 38, 1, NULL, 'scoring', NULL, NULL, 'owner', 1, 0, NULL),
(254, '04hgtk', 38, 1, NULL, 'scoring', NULL, NULL, 'owner', 1, 0, NULL),
(255, '04rky', 38, 1, NULL, 'scoring', NULL, NULL, 'owner', 1, 0, NULL),
(256, '09j2d', 38, 1, NULL, 'scoring', NULL, NULL, 'owner', 1, 0, NULL),
(257, 'test-cupcake', 27, 0, NULL, 'scoring', NULL, NULL, 'owner', 1, 0, NULL),
(258, 'test-hawk', 27, 0, NULL, 'scoring', NULL, NULL, 'owner', 1, 0, NULL),
(259, 'test-sushi', 27, 0, NULL, 'scoring', NULL, NULL, 'owner', 1, 0, NULL),
(263, 'Dataset-CS', 39, 1, NULL, 'scoring', NULL, NULL, 'owner', 1, 0, NULL),
(264, 'market_0', 41, 1, NULL, 'scoring', NULL, NULL, 'owner', 1, 0, NULL),
(265, 'market_1', 41, 1, NULL, 'scoring', NULL, NULL, 'owner', 1, 0, NULL),
(266, 'market_2', 41, 1, NULL, 'scoring', NULL, NULL, 'owner', 1, 0, NULL),
(267, 'market_3', 41, 1, NULL, 'scoring', NULL, NULL, 'owner', 1, 0, NULL),
(268, 'market_4', 41, 1, NULL, 'scoring', NULL, NULL, 'owner', 1, 0, NULL),
(269, 'english_25', 40, 1, NULL, 'scoring', NULL, NULL, 'owner', 1, 0, NULL),
(270, 'indonesian_25', 40, 1, NULL, 'scoring', NULL, NULL, 'owner', 1, 0, NULL),
(271, 'portuguese_25', 40, 1, NULL, 'scoring', NULL, NULL, 'owner', 1, 0, NULL),
(272, 'english_60', 40, 1, NULL, 'scoring', NULL, NULL, 'owner', 1, 0, NULL),
(273, 'portuguese_60', 40, 1, NULL, 'scoring', NULL, NULL, 'owner', 1, 0, NULL),
(274, 'indonesian_60', 40, 1, NULL, 'scoring', NULL, NULL, 'owner', 1, 0, NULL),
(282, 'gpt_dataset-rqa-7398', 46, 1, NULL, 'scoring', NULL, NULL, 'owner', 1, 0, NULL),
(284, 'main_test_detox-hs_de-9032', 47, 1, NULL, 'scoring', NULL, NULL, 'owner', 0, 0, NULL),
(287, 'glue-strict-baby_strict-9832', 49, 1, NULL, 'scoring', NULL, NULL, 'owner', NULL, 1, 0.3),
(288, 'blimp-strict-baby_strict-3098', 49, 1, NULL, 'scoring', NULL, NULL, 'owner', NULL, 1, 0.353),
(289, 'glue-strict_small-baby_strict_small-8779', 50, 1, NULL, 'scoring', NULL, NULL, 'owner', NULL, 1, 0.3),
(290, 'blimp-strict-small-baby_strict_small-4756', 50, 1, NULL, 'scoring', NULL, NULL, 'owner', NULL, 1, 0.353),
(291, 'glue-loose-baby_loose-4843', 51, 1, NULL, 'scoring', NULL, NULL, 'owner', NULL, 1, 0.3),
(292, 'blimp-loose-baby_loose-188', 51, 1, NULL, 'scoring', NULL, NULL, 'owner', NULL, 1, 0.353),
(293, 'supplement-baby_strict-8991', 49, 1, NULL, 'scoring', NULL, NULL, 'owner', NULL, 1, 0.147),
(294, 'supplement-baby_strict_small-493', 50, 1, NULL, 'scoring', NULL, NULL, 'owner', NULL, 1, 0.147),
(295, 'supplement-baby_loose-8731', 51, 1, NULL, 'scoring', NULL, NULL, 'owner', NULL, 1, 0.147),
(296, 'msgs-baby_strict-1639', 49, 1, NULL, 'hidden', NULL, NULL, 'owner', NULL, 1, NULL),
(297, 'msgs-baby_strict_small-2842', 50, 1, NULL, 'hidden', NULL, NULL, 'owner', NULL, 1, NULL),
(298, 'msgs-baby_loose-898', 51, 1, NULL, 'hidden', NULL, NULL, 'owner', NULL, 1, NULL),
(299, 'msgs_training-baby_strict-3611', 49, 1, NULL, 'hidden', NULL, NULL, NULL, NULL, 1, NULL),
(300, 'msgs_test-baby_strict-872', 49, 1, NULL, 'scoring', NULL, NULL, NULL, NULL, 1, 0.2),
(301, 'msgs_control-baby_strict-7650', 49, 1, NULL, 'hidden', NULL, NULL, NULL, NULL, 1, NULL),
(302, 'msgs_training-baby_strict_small-46', 50, 1, NULL, 'hidden', NULL, NULL, NULL, NULL, 1, NULL),
(303, 'msgs_test-baby_strict_small-5339', 50, 1, NULL, 'scoring', NULL, NULL, NULL, NULL, 1, 0.2),
(304, 'msgs_control-baby_strict_small-6033', 50, 1, NULL, 'hidden', NULL, NULL, NULL, NULL, 1, NULL),
(305, 'msgs_training-baby_loose-4291', 51, 1, NULL, 'hidden', NULL, NULL, NULL, NULL, 1, NULL),
(306, 'msgs_test-baby_loose-7691', 51, 1, NULL, 'scoring', NULL, NULL, NULL, NULL, 1, 0.2),
(307, 'msgs_control-baby_loose-5851', 51, 1, NULL, 'hidden', NULL, NULL, NULL, NULL, 1, NULL),
(308, 'testset_round2-hs_de-800', 47, 2, NULL, 'scoring', NULL, NULL, NULL, NULL, NULL, NULL),
(309, 'round_3-hs_de-971', 47, 3, NULL, 'scoring', NULL, NULL, NULL, NULL, NULL, NULL),
(310, 'Benthic', 53, 0, NULL, 'scoring', '', NULL, NULL, NULL, NULL, NULL),
(311, 'MiceBone', 53, 0, NULL, 'scoring', NULL, NULL, NULL, NULL, NULL, NULL),
(312, 'QualityMRI', 53, 0, NULL, 'scoring', NULL, NULL, NULL, NULL, NULL, NULL),
(313, 'Treeversity#6', 53, 0, NULL, 'scoring', NULL, NULL, NULL, NULL, NULL, NULL),
(314, 'eng-spa', 54, 1, NULL, 'scoring', NULL, NULL, 'owner', 1, 0, NULL),
(315, 'eng-ita', 54, 1, NULL, 'scoring', NULL, NULL, 'owner', 1, 0, NULL),
(316, 'China', 55, 1, NULL, 'scoring', NULL, NULL, NULL, NULL, NULL, NULL),
(317, 'Togo', 55, 1, NULL, 'scoring', NULL, NULL, NULL, NULL, NULL, NULL),
(318, 'Tigray2020', 55, 1, NULL, 'scoring', NULL, NULL, NULL, NULL, NULL, NULL),
(319, 'Tigray2021', 55, 1, NULL, 'scoring', NULL, NULL, NULL, NULL, NULL, NULL),
(320, 'Senegal', 55, 1, NULL, 'scoring', NULL, NULL, NULL, NULL, NULL, NULL),
(348, 'eng-cat_Latn', 54, 1, NULL, 'scoring', NULL, NULL, NULL, NULL, NULL, NULL),
(349, 'eng-bul_Cyrl', 54, 1, NULL, 'scoring', NULL, NULL, NULL, NULL, NULL, NULL),
(350, 'eng-dan_Latn', 54, 1, NULL, 'scoring', NULL, NULL, NULL, NULL, NULL, NULL),
(351, 'eng-deu_Latn', 54, 1, NULL, 'scoring', NULL, NULL, NULL, NULL, NULL, NULL),
(352, 'eng-spa_Latn', 54, 1, NULL, 'scoring', NULL, NULL, NULL, NULL, NULL, NULL),
(353, 'eng-slv_Latn', 54, 1, NULL, 'scoring', NULL, NULL, NULL, NULL, NULL, NULL),
(354, 'eng-slk_Latn', 54, 1, NULL, 'scoring', NULL, NULL, NULL, NULL, NULL, NULL),
(355, 'eng-swe_Latn', 54, 1, NULL, 'scoring', NULL, NULL, NULL, NULL, NULL, NULL),
(356, 'eng-urd_Arab', 54, 1, NULL, 'scoring', NULL, NULL, NULL, NULL, NULL, NULL),
(357, 'eng-tam_Taml', 54, 1, NULL, 'scoring', NULL, NULL, NULL, NULL, NULL, NULL),
(358, 'eng-ron_Latn', 54, 1, NULL, 'scoring', NULL, NULL, NULL, NULL, NULL, NULL),
(359, 'eng-mar_Deva', 54, 1, NULL, 'scoring', NULL, NULL, NULL, NULL, NULL, NULL),
(360, 'eng-eng_Latn', 54, 1, NULL, 'scoring', NULL, NULL, NULL, NULL, NULL, NULL),
(361, 'eng-arb_Arab', 54, 1, NULL, 'scoring', NULL, NULL, NULL, NULL, NULL, NULL),
(362, 'eng-tha_Thai', 54, 1, NULL, 'scoring', NULL, NULL, NULL, NULL, NULL, NULL),
(363, 'eng-ell_Grek', 54, 1, NULL, 'scoring', NULL, NULL, NULL, NULL, NULL, NULL),
(364, 'eng-ces_Latn', 54, 1, NULL, 'scoring', NULL, NULL, NULL, NULL, NULL, NULL),
(365, 'eng-bel_Cyrl', 54, 1, NULL, 'scoring', NULL, NULL, NULL, NULL, NULL, NULL),
(366, 'eng-lit_Latn', 54, 1, NULL, 'scoring', NULL, NULL, NULL, NULL, NULL, NULL),
(367, 'eng-nld_Latn', 54, 1, NULL, 'scoring', NULL, NULL, NULL, NULL, NULL, NULL),
(368, 'eng-lvs_Latn', 54, 1, NULL, 'scoring', NULL, NULL, NULL, NULL, NULL, NULL),
(369, 'eng-rus_Cyrl', 54, 1, NULL, 'scoring', NULL, NULL, NULL, NULL, NULL, NULL),
(370, 'eng-por_Latn', 54, 1, NULL, 'scoring', NULL, NULL, NULL, NULL, NULL, NULL),
(371, 'eng-ita_Latn', 54, 1, NULL, 'scoring', NULL, NULL, NULL, NULL, NULL, NULL),
(372, 'eng-fra_Latn', 54, 1, NULL, 'scoring', NULL, NULL, NULL, NULL, NULL, NULL),
(373, 'eng-ukr_Cyrl', 54, 1, NULL, 'scoring', NULL, NULL, NULL, NULL, NULL, NULL),
(374, 'bel_Cyrl-eng-masc', 58, 1, NULL, 'scoring', NULL, NULL, NULL, NULL, NULL, NULL),
(375, 'bel_Cyrl-eng-fem', 58, 1, NULL, 'scoring', NULL, NULL, NULL, NULL, NULL, NULL),
(376, 'ell_Grek-eng-masc', 58, 1, NULL, 'scoring', NULL, NULL, NULL, NULL, NULL, NULL),
(377, 'ell_Grek-eng-fem', 58, 1, NULL, 'scoring', NULL, NULL, NULL, NULL, NULL, NULL),
(378, 'spa_Latn-eng-masc', 58, 1, NULL, 'scoring', NULL, NULL, NULL, NULL, NULL, NULL),
(379, 'spa_Latn-eng-fem', 58, 1, NULL, 'scoring', NULL, NULL, NULL, NULL, NULL, NULL),
(380, 'bul_Cyrl-eng-masc', 58, 1, NULL, 'scoring', NULL, NULL, NULL, NULL, NULL, NULL),
(381, 'bul_Cyrl-eng-fem', 58, 1, NULL, 'scoring', NULL, NULL, NULL, NULL, NULL, NULL),
(382, 'lvs_Latn-eng-masc', 58, 1, NULL, 'scoring', NULL, NULL, NULL, NULL, NULL, NULL),
(383, 'lvs_Latn-eng-fem', 58, 1, NULL, 'scoring', NULL, NULL, NULL, NULL, NULL, NULL),
(384, 'ces_Latn-eng-masc', 58, 1, NULL, 'scoring', NULL, NULL, NULL, NULL, NULL, NULL),
(385, 'ces_Latn-eng-fem', 58, 1, NULL, 'scoring', NULL, NULL, NULL, NULL, NULL, NULL),
(386, 'mar_Deva-eng-masc', 58, 1, NULL, 'scoring', NULL, NULL, NULL, NULL, NULL, NULL),
(387, 'mar_Deva-eng-fem', 58, 1, NULL, 'scoring', NULL, NULL, NULL, NULL, NULL, NULL),
(388, 'ukr_Cyrl-eng-masc', 58, 1, NULL, 'scoring', NULL, NULL, NULL, NULL, NULL, NULL),
(389, 'ukr_Cyrl-eng-fem', 58, 1, NULL, 'scoring', NULL, NULL, NULL, NULL, NULL, NULL),
(390, 'slk_Latn-eng-masc', 58, 1, NULL, 'scoring', NULL, NULL, NULL, NULL, NULL, NULL),
(391, 'slk_Latn-eng-fem', 58, 1, NULL, 'scoring', NULL, NULL, NULL, NULL, NULL, NULL),
(392, 'arb_Arab-eng-masc', 58, 1, NULL, 'scoring', NULL, NULL, NULL, NULL, NULL, NULL),
(393, 'arb_Arab-eng-fem', 58, 1, NULL, 'scoring', NULL, NULL, NULL, NULL, NULL, NULL),
(394, 'dan_Latn-eng-masc', 58, 1, NULL, 'scoring', NULL, NULL, NULL, NULL, NULL, NULL),
(395, 'dan_Latn-eng-fem', 58, 1, NULL, 'scoring', NULL, NULL, NULL, NULL, NULL, NULL),
(396, 'urd_Arab-eng-masc', 58, 1, NULL, 'scoring', NULL, NULL, NULL, NULL, NULL, NULL),
(397, 'urd_Arab-eng-fem', 58, 1, NULL, 'scoring', NULL, NULL, NULL, NULL, NULL, NULL),
(398, 'swe_Latn-eng-masc', 58, 1, NULL, 'scoring', NULL, NULL, NULL, NULL, NULL, NULL),
(399, 'swe_Latn-eng-fem', 58, 1, NULL, 'scoring', NULL, NULL, NULL, NULL, NULL, NULL),
(400, 'ita_Latn-eng-masc', 58, 1, NULL, 'scoring', NULL, NULL, NULL, NULL, NULL, NULL),
(401, 'ita_Latn-eng-fem', 58, 1, NULL, 'scoring', NULL, NULL, NULL, NULL, NULL, NULL),
(402, 'eng_Latn-eng-masc', 58, 1, NULL, 'scoring', NULL, NULL, NULL, NULL, NULL, NULL),
(403, 'eng_Latn-eng-fem', 58, 1, NULL, 'scoring', NULL, NULL, NULL, NULL, NULL, NULL),
(404, 'tha_Thai-eng-masc', 58, 1, NULL, 'scoring', NULL, NULL, NULL, NULL, NULL, NULL),
(405, 'tha_Thai-eng-fem', 58, 1, NULL, 'scoring', NULL, NULL, NULL, NULL, NULL, NULL),
(406, 'rus_Cyrl-eng-masc', 58, 1, NULL, 'scoring', NULL, NULL, NULL, NULL, NULL, NULL),
(407, 'rus_Cyrl-eng-fem', 58, 1, NULL, 'scoring', NULL, NULL, NULL, NULL, NULL, NULL),
(408, 'lit_Latn-eng-masc', 58, 1, NULL, 'scoring', NULL, NULL, NULL, NULL, NULL, NULL),
(409, 'lit_Latn-eng-fem', 58, 1, NULL, 'scoring', NULL, NULL, NULL, NULL, NULL, NULL),
(410, 'slv_Latn-eng-masc', 58, 1, NULL, 'scoring', NULL, NULL, NULL, NULL, NULL, NULL),
(411, 'slv_Latn-eng-fem', 58, 1, NULL, 'scoring', NULL, NULL, NULL, NULL, NULL, NULL),
(412, 'ron_Latn-eng-masc', 58, 1, NULL, 'scoring', NULL, NULL, NULL, NULL, NULL, NULL),
(413, 'ron_Latn-eng-fem', 58, 1, NULL, 'scoring', NULL, NULL, NULL, NULL, NULL, NULL),
(414, 'tam_Taml-eng-masc', 58, 1, NULL, 'scoring', NULL, NULL, NULL, NULL, NULL, NULL),
(415, 'tam_Taml-eng-fem', 58, 1, NULL, 'scoring', NULL, NULL, NULL, NULL, NULL, NULL),
(416, 'por_Latn-eng-masc', 58, 1, NULL, 'scoring', NULL, NULL, NULL, NULL, NULL, NULL),
(417, 'por_Latn-eng-fem', 58, 1, NULL, 'scoring', NULL, NULL, NULL, NULL, NULL, NULL),
(418, 'cat_Latn-eng-masc', 58, 1, NULL, 'scoring', NULL, NULL, NULL, NULL, NULL, NULL),
(419, 'cat_Latn-eng-fem', 58, 1, NULL, 'scoring', NULL, NULL, NULL, NULL, NULL, NULL),
(420, 'nld_Latn-eng-masc', 58, 1, NULL, 'scoring', NULL, NULL, NULL, NULL, NULL, NULL),
(421, 'nld_Latn-eng-fem', 58, 1, NULL, 'scoring', NULL, NULL, NULL, NULL, NULL, NULL),
(422, 'deu_Latn-eng-masc', 58, 1, NULL, 'scoring', NULL, NULL, NULL, NULL, NULL, NULL),
(423, 'deu_Latn-eng-fem', 58, 1, NULL, 'scoring', NULL, NULL, NULL, NULL, NULL, NULL),
(424, 'fra_Latn-eng-masc', 58, 1, NULL, 'scoring', NULL, NULL, NULL, NULL, NULL, NULL),
(425, 'fra_Latn-eng-fem', 58, 1, NULL, 'scoring', NULL, NULL, NULL, NULL, NULL, NULL),
(426, 'ml-superb-full-dataset', 63, 1, NULL, 'scoring', NULL, NULL, NULL, NULL, NULL, NULL),
(427, 'wmdqs-hidden-dataset-1', 68, 1, NULL, 'scoring', NULL, NULL, 'owner', 1, 0, NULL),
(428, 'wmdqs-hidden-dataset-2', 68, 1, NULL, 'scoring', NULL, NULL, 'owner', 1, 0, NULL),
(430, 'wmdqs-hidden-dataset-3', 68, 1, NULL, 'scoring', NULL, NULL, 'owner', 1, 0, NULL),
(431, 'wmdqs-hidden-dataset-4', 68, 1, NULL, 'scoring', NULL, NULL, 'owner', 1, 0, NULL),
(435, 'ups', 70, 1, NULL, 'scoring', NULL, NULL, 'owner', 1, 0, NULL)
ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `tid`=VALUES(`tid`), `rid`=VALUES(`rid`), `desc`=VALUES(`desc`), `access_type`=VALUES(`access_type`), `longdesc`=VALUES(`longdesc`), `source_url`=VALUES(`source_url`), `log_access_type`=VALUES(`log_access_type`), `tags`=VALUES(`tags`), `has_downstream`=VALUES(`has_downstream`), `weight`=VALUES(`weight`);

COMMIT;
