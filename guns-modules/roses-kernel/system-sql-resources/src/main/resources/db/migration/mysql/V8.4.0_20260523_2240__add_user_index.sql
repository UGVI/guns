CREATE INDEX `idx_tenant_org_pids`
    ON `sys_hr_organization` (`tenant_id`, `org_pids`(100), `org_id`)
    USING BTREE;

CREATE INDEX `idx_real_name`
    ON `sys_user` (`real_name`)
    USING BTREE;
CREATE INDEX `idx_tenant_del_hidden`
    ON `sys_user` (`tenant_id`, `del_flag`, `hidden_flag`, `user_sort`)
    USING BTREE;

CREATE INDEX `idx_userid_orgid`
    ON `sys_user_org` (`user_id`, `org_id`)
    USING BTREE;
CREATE INDEX `idx_orgid_userid`
    ON `sys_user_org` (`org_id`, `user_id`)
    USING BTREE;