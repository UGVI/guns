ALTER TABLE `sys_menu`
ADD COLUMN `low_code_render_type` int NULL COMMENT '低代码渲染类型' AFTER `app_design_view_id`,
ADD COLUMN `low_code_biz_id` bigint NULL COMMENT '低代码具体业务id' AFTER `low_code_render_type`;