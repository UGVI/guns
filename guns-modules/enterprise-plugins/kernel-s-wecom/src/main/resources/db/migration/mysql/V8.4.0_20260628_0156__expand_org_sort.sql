ALTER TABLE `sys_hr_organization`
MODIFY COLUMN `org_sort` decimal(30, 2) NOT NULL COMMENT '排序' AFTER `org_code`;