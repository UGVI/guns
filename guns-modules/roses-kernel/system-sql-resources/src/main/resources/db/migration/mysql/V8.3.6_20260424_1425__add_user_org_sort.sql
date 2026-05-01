ALTER TABLE `sys_user_org`
ADD COLUMN `fld_sort` decimal(10, 2) NULL COMMENT '用户在这个机构的排序' AFTER `status_flag`;