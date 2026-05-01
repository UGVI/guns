ALTER TABLE `ent_tenant`
MODIFY COLUMN `active_date` datetime NULL DEFAULT NULL COMMENT '租户生效时间' AFTER `active_flag`;

ALTER TABLE `ent_tenant`
ADD COLUMN `data_mode` tinyint NULL COMMENT '数据隔离方式：1-租户id隔离，2-数据库分离' AFTER `password_salt`;

ALTER TABLE `ent_tenant`
MODIFY COLUMN `status_flag` tinyint NOT NULL DEFAULT 1 COMMENT '租户状态：1-启用，2-禁用，3-准备删除' AFTER `safe_phone`;

ALTER TABLE `ent_tenant`
ADD COLUMN `scheduled_deletion_time` datetime NULL COMMENT '计划删除时间，到了这个时间，租户数据会被清空' AFTER `data_mode`;

CREATE TABLE `ent_tenant_init_log` (
  `id` bigint NOT NULL COMMENT '主键id',
  `tenant_id` bigint NOT NULL COMMENT '租户id',
  `tenant_init_status` tinyint DEFAULT NULL COMMENT '租户初始化状态：1-进行中，2-完成，3-异常',
  `begin_time` datetime DEFAULT NULL COMMENT '初始化的开始时间',
  `ent_time` datetime DEFAULT NULL COMMENT '初始化的结束时间',
  `error_log` longtext COLLATE utf8mb4_general_ci COMMENT '初始化过程中的异常日志',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `create_user` bigint DEFAULT NULL COMMENT '创建人',
  `update_time` datetime DEFAULT NULL COMMENT '修改时间',
  `update_user` bigint DEFAULT NULL COMMENT '修改人',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='租户初始化日志';

INSERT INTO `sys_timers` (`timer_id`, `timer_name`, `action_class`, `cron`, `params`, `job_status`, `remark`, `del_flag`, `create_time`, `create_user`, `update_time`, `update_user`) VALUES (1919327784905936897, '检测租户清理数据', 'cn.stylefeng.roses.ent.saas.modular.manager.timer.CleanDeletedTenantInfo', '0 0 23 * * ?', NULL, 1, '每天检测一次，需要清理的租户数据', 'N', '2025-05-05 17:46:18', 1339550467939639299, '2025-05-05 17:46:58', 1339550467939639299);

UPDATE `ent_tenant` SET `data_mode` = 1 WHERE `tenant_id` = 1;

INSERT INTO `ent_tenant_package_auth` (`package_auth_id`, `package_id`, `limit_type`, `business_id`, `create_time`, `create_user`, `update_time`, `update_user`) VALUES (1920502164537135105, 1749698214931165185, 1, 1747806631403159554, '2025-05-08 23:32:52', 1339550467939639299, NULL, NULL);
INSERT INTO `ent_tenant_package_auth` (`package_auth_id`, `package_id`, `limit_type`, `business_id`, `create_time`, `create_user`, `update_time`, `update_user`) VALUES (1920502215749586945, 1749698214931165185, 1, 1671407967690420226, '2025-05-08 23:33:04', 1339550467939639299, NULL, NULL);
INSERT INTO `ent_tenant_package_auth` (`package_auth_id`, `package_id`, `limit_type`, `business_id`, `create_time`, `create_user`, `update_time`, `update_user`) VALUES (1920502215749586946, 1749698214931165185, 2, 1677228381343678466, '2025-05-08 23:33:04', 1339550467939639299, NULL, NULL);
INSERT INTO `ent_tenant_package_auth` (`package_auth_id`, `package_id`, `limit_type`, `business_id`, `create_time`, `create_user`, `update_time`, `update_user`) VALUES (1920502215749586947, 1749698214931165185, 2, 1677228480924844033, '2025-05-08 23:33:04', 1339550467939639299, NULL, NULL);
INSERT INTO `ent_tenant_package_auth` (`package_auth_id`, `package_id`, `limit_type`, `business_id`, `create_time`, `create_user`, `update_time`, `update_user`) VALUES (1920502215749586948, 1749698214931165185, 2, 1677228556107743233, '2025-05-08 23:33:04', 1339550467939639299, NULL, NULL);
INSERT INTO `ent_tenant_package_auth` (`package_auth_id`, `package_id`, `limit_type`, `business_id`, `create_time`, `create_user`, `update_time`, `update_user`) VALUES (1920502395118997506, 1749698214931165185, 1, 1671408081100206081, '2025-05-08 23:33:47', 1339550467939639299, NULL, NULL);
INSERT INTO `ent_tenant_package_auth` (`package_auth_id`, `package_id`, `limit_type`, `business_id`, `create_time`, `create_user`, `update_time`, `update_user`) VALUES (1920502395118997507, 1749698214931165185, 2, 1677229379281846273, '2025-05-08 23:33:47', 1339550467939639299, NULL, NULL);
INSERT INTO `ent_tenant_package_auth` (`package_auth_id`, `package_id`, `limit_type`, `business_id`, `create_time`, `create_user`, `update_time`, `update_user`) VALUES (1920502395118997508, 1749698214931165185, 2, 1680610475986931714, '2025-05-08 23:33:47', 1339550467939639299, NULL, NULL);
INSERT INTO `ent_tenant_package_auth` (`package_auth_id`, `package_id`, `limit_type`, `business_id`, `create_time`, `create_user`, `update_time`, `update_user`) VALUES (1920502593392136193, 1749698214931165185, 1, 1746839841395138562, '2025-05-08 23:34:34', 1339550467939639299, NULL, NULL);
INSERT INTO `ent_tenant_package_auth` (`package_auth_id`, `package_id`, `limit_type`, `business_id`, `create_time`, `create_user`, `update_time`, `update_user`) VALUES (1920502608588099586, 1749698214931165185, 1, 1673526656565014530, '2025-05-08 23:34:38', 1339550467939639299, NULL, NULL);
INSERT INTO `ent_tenant_package_auth` (`package_auth_id`, `package_id`, `limit_type`, `business_id`, `create_time`, `create_user`, `update_time`, `update_user`) VALUES (1920502608588099587, 1749698214931165185, 2, 1766027897772232705, '2025-05-08 23:34:38', 1339550467939639299, NULL, NULL);
INSERT INTO `ent_tenant_package_auth` (`package_auth_id`, `package_id`, `limit_type`, `business_id`, `create_time`, `create_user`, `update_time`, `update_user`) VALUES (1920502608588099588, 1749698214931165185, 2, 1766027932140359682, '2025-05-08 23:34:38', 1339550467939639299, NULL, NULL);
INSERT INTO `ent_tenant_package_auth` (`package_auth_id`, `package_id`, `limit_type`, `business_id`, `create_time`, `create_user`, `update_time`, `update_user`) VALUES (1920502608588099589, 1749698214931165185, 2, 1766027969373196290, '2025-05-08 23:34:38', 1339550467939639299, NULL, NULL);

ALTER TABLE `ent_tenant_link`
MODIFY COLUMN `trial_flag` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '是否为试用：Y-试用，N-非试用' AFTER `service_end_time`;

ALTER TABLE `ent_tenant`
ADD COLUMN `permanent_flag` char(1) NULL COMMENT '是否为永久期限：Y-永久，N-非永久' AFTER `expire_date`;

INSERT INTO `sys_menu` (`menu_id`, `menu_parent_id`, `menu_pids`, `menu_name`, `menu_code`, `app_id`, `menu_sort`, `status_flag`, `remark`, `menu_type`, `antdv_router`, `antdv_component`, `antdv_icon`, `antdv_link_url`, `antdv_active_url`, `antdv_visible`, `app_design_business_id`, `app_design_view_id`, `expand_field`, `version_flag`, `del_flag`, `create_time`, `create_user`, `update_time`, `update_user`) VALUES (1921867394849841153, 1701802336574521345, '[-1],[1701802336574521345],', '租户详情', 'zuhuxiangqing', 1701801589128577026, 1000.00, 1, NULL, 10, '/tenant/manage/edit', '/tenant/manage/edit', 'icon-renwu', NULL, '/tenant/manage', 'N', NULL, NULL, NULL, 0, 'N', '2025-05-12 17:57:48', 1339550467939639299, NULL, NULL);
