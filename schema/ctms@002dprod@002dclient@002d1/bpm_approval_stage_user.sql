CREATE TABLE `bpm_approval_stage_user` (
                                           `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
                                           `status` varchar(255) NOT NULL,
                                           `type` varchar(255) DEFAULT NULL,
                                           `approval_stage_id` int(11) NOT NULL,
                                           `user_id` int(11) NOT NULL,
                                           `assign_by` int(11) DEFAULT NULL,
                                           `comment` text DEFAULT NULL,
                                           `processed_date` datetime DEFAULT NULL,
                                           `processed_by` int(11) DEFAULT NULL,
                                           `delegate_user_group_id` int(11) DEFAULT NULL,
                                           `delegate_user_id` int(11) DEFAULT NULL,
                                           `sla_hours` int(11) DEFAULT NULL,
                                           `auto_sla_status` varchar(255) DEFAULT NULL,
                                           `created_at` timestamp NULL DEFAULT NULL,
                                           `updated_at` timestamp NULL DEFAULT NULL,
                                           `raw_data` longtext DEFAULT NULL,
                                           PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=992 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci