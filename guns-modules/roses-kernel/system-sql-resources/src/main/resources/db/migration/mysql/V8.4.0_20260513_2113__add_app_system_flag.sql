ALTER TABLE `sys_app`
ADD COLUMN `system_flag` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT 'Y' COMMENT '是否是系统应用：Y-是，N-否' AFTER `remark`;