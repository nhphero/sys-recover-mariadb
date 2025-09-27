CREATE TABLE `bpm_approval_comment` (
                                        `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
                                        `user_id` bigint(20) unsigned NOT NULL,
                                        `object_id` bigint(20) unsigned NOT NULL,
                                        `contract_id` varchar(255) DEFAULT NULL,
                                        `parent_id` bigint(20) unsigned DEFAULT NULL,
                                        `content` text NOT NULL,
                                        `created_at` timestamp NULL DEFAULT NULL,
                                        `updated_at` timestamp NULL DEFAULT NULL,
                                        PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci