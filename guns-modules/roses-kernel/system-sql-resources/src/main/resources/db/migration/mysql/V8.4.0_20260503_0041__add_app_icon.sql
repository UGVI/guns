ALTER TABLE `sys_app`
MODIFY COLUMN `app_icon` bigint NULL DEFAULT NULL COMMENT '旧应用图标，存fileId，上传的图片，这个字段准备删掉' AFTER `app_code`,
ADD COLUMN `icon_type` tinyint NULL DEFAULT NULL COMMENT '图标类型：1-文件id，2-选择emoji，3-选择iconify' AFTER `app_icon`,
ADD COLUMN `icon_file_id` bigint NULL DEFAULT NULL COMMENT '项目图标，通过文件上传' AFTER `icon_type`,
ADD COLUMN `icon_code` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '项目图标的编码' AFTER `icon_file_id`,
ADD COLUMN `icon_background` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '项目图标的背景色' AFTER `icon_code`;