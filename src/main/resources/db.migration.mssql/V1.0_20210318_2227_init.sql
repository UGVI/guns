/*
 Navicat Premium Data Transfer

 Source Server         : mssql_local
 Source Server Type    : SQL Server
 Source Server Version : 10501600
 Source Host           : localhost:1433
 Source Catalog        : guns
 Source Schema         : dbo

 Target Server Type    : SQL Server
 Target Server Version : 10501600
 File Encoding         : 65001

 Date: 24/04/2021 15:35:20
*/


-- ----------------------------
-- Table structure for flyway_schema_history
-- ----------------------------
IF EXISTS (SELECT * FROM sys.all_objects WHERE object_id = OBJECT_ID(N'[dbo].[flyway_schema_history]') AND type IN ('U'))
	DROP TABLE [dbo].[flyway_schema_history]
GO

CREATE TABLE [dbo].[flyway_schema_history] (
  [installed_rank] int  NOT NULL,
  [version] nvarchar(50) COLLATE Chinese_PRC_CI_AS  NULL,
  [description] nvarchar(200) COLLATE Chinese_PRC_CI_AS  NOT NULL,
  [type] nvarchar(20) COLLATE Chinese_PRC_CI_AS  NOT NULL,
  [script] nvarchar(1000) COLLATE Chinese_PRC_CI_AS  NOT NULL,
  [checksum] int  NULL,
  [installed_by] nvarchar(100) COLLATE Chinese_PRC_CI_AS  NOT NULL,
  [installed_on] datetime2(7)  NOT NULL,
  [execution_time] int  NOT NULL,
  [success] tinyint  NOT NULL
)
GO

ALTER TABLE [dbo].[flyway_schema_history] SET (LOCK_ESCALATION = TABLE)
GO


-- ----------------------------
-- Records of flyway_schema_history
-- ----------------------------
INSERT INTO [dbo].[flyway_schema_history]  VALUES (N'1', N'1.0.20210214.1017', N'init', N'SQL', N'V1.0_20210214_1017__init.sql', N'1002617339', N'root', N'2021-04-22 15:45:31.0000000', N'3179', N'1')
GO

INSERT INTO [dbo].[flyway_schema_history]  VALUES (N'2', N'1.0.20210222.2148', N'update role menu', N'SQL', N'V1.0_20210222_2148__update_role_menu.sql', N'-1918309027', N'root', N'2021-04-22 15:45:32.0000000', N'1215', N'1')
GO

INSERT INTO [dbo].[flyway_schema_history]  VALUES (N'3', N'1.0.20210227.2219', N'add dict', N'SQL', N'V1.0_20210227_2219__add_dict.sql', N'-456161786', N'root', N'2021-04-22 15:45:32.0000000', N'18', N'1')
GO

INSERT INTO [dbo].[flyway_schema_history]  VALUES (N'4', N'1.0.20210303.2229', N'add email config', N'SQL', N'V1.0_20210303_2229__add_email_config.sql', N'195535377', N'root', N'2021-04-22 15:45:33.0000000', N'23', N'1')
GO

INSERT INTO [dbo].[flyway_schema_history]  VALUES (N'5', N'1.0.20210304.2231', N'update xss config', N'SQL', N'V1.0_20210304_2231__update_xss_config.sql', N'-2111835642', N'root', N'2021-04-22 15:45:33.0000000', N'6', N'1')
GO

INSERT INTO [dbo].[flyway_schema_history]  VALUES (N'6', N'1.0.20210315.1635', N'alter sys config', N'SQL', N'V1.0_20210315_1635__alter_sys_config.sql', N'-1168111302', N'root', N'2021-04-22 15:45:33.0000000', N'75', N'1')
GO

INSERT INTO [dbo].[flyway_schema_history]  VALUES (N'7', N'1.0.20210323.2216', N'alter sys menu', N'SQL', N'V1.0_20210323_2216__alter_sys_menu.sql', N'1511325168', N'root', N'2021-04-22 15:45:33.0000000', N'94', N'1')
GO

INSERT INTO [dbo].[flyway_schema_history]  VALUES (N'8', N'1.0.20210323.2237', N'del menu record', N'SQL', N'V1.0_20210323_2237__del_menu_record.sql', N'-308210003', N'root', N'2021-04-22 15:45:33.0000000', N'15', N'1')
GO

INSERT INTO [dbo].[flyway_schema_history]  VALUES (N'9', N'1.0.20210325.1120', N'update menu record', N'SQL', N'V1.0_20210325_1120__update_menu_record.sql', N'-786761708', N'root', N'2021-04-22 15:45:33.0000000', N'73', N'1')
GO

INSERT INTO [dbo].[flyway_schema_history]  VALUES (N'10', N'1.0.20210325.2126', N'alter user org', N'SQL', N'V1.0_20210325_2126__alter_user_org.sql', N'-1907780153', N'root', N'2021-04-22 15:45:33.0000000', N'80', N'1')
GO

INSERT INTO [dbo].[flyway_schema_history]  VALUES (N'11', N'1.0.20210401.1842', N'update menus router', N'SQL', N'V1.0_20210401_1842__update_menus_router.sql', N'-176556074', N'root', N'2021-04-22 15:45:33.0000000', N'237', N'1')
GO

INSERT INTO [dbo].[flyway_schema_history]  VALUES (N'12', N'1.0.20210406.1730', N'add menu', N'SQL', N'V1.0_20210406_1730__add_menu.sql', N'-1568855255', N'root', N'2021-04-22 15:45:33.0000000', N'6', N'1')
GO

INSERT INTO [dbo].[flyway_schema_history]  VALUES (N'13', N'1.0.20210407.1411', N'alter user', N'SQL', N'V1.0_20210407_1411__alter_user.sql', N'-469021636', N'root', N'2021-04-22 15:45:33.0000000', N'88', N'1')
GO

INSERT INTO [dbo].[flyway_schema_history]  VALUES (N'14', N'1.0.20210408.1402', N'drop position index', N'SQL', N'V1.0_20210408_1402__drop_position_index.sql', N'1736159574', N'root', N'2021-04-22 15:45:34.0000000', N'39', N'1')
GO

INSERT INTO [dbo].[flyway_schema_history]  VALUES (N'15', N'1.0.20210409.2112', N'alter sys timers', N'SQL', N'V1.0_20210409_2112__alter_sys_timers.sql', N'1169743773', N'root', N'2021-04-22 15:45:34.0000000', N'84', N'1')
GO


-- ----------------------------
-- Table structure for hr_organization
-- ----------------------------
IF EXISTS (SELECT * FROM sys.all_objects WHERE object_id = OBJECT_ID(N'[dbo].[hr_organization]') AND type IN ('U'))
	DROP TABLE [dbo].[hr_organization]
GO

CREATE TABLE [dbo].[hr_organization] (
  [org_id] bigint  NOT NULL,
  [org_parent_id] bigint  NOT NULL,
  [org_pids] nvarchar(500) COLLATE Chinese_PRC_CI_AS  NOT NULL,
  [org_name] nvarchar(100) COLLATE Chinese_PRC_CI_AS  NOT NULL,
  [org_code] nvarchar(50) COLLATE Chinese_PRC_CI_AS  NOT NULL,
  [org_sort] decimal(10,2)  NOT NULL,
  [status_flag] tinyint  NOT NULL,
  [org_remark] nvarchar(255) COLLATE Chinese_PRC_CI_AS  NULL,
  [del_flag] nchar(1) COLLATE Chinese_PRC_CI_AS  NOT NULL,
  [create_time] datetime2(7)  NULL,
  [create_user] bigint  NULL,
  [update_time] datetime2(7)  NULL,
  [update_user] bigint  NULL
)
GO

ALTER TABLE [dbo].[hr_organization] SET (LOCK_ESCALATION = TABLE)
GO

EXEC sp_addextendedproperty
'MS_Description', N'主键',
'SCHEMA', N'dbo',
'TABLE', N'hr_organization',
'COLUMN', N'org_id'
GO

EXEC sp_addextendedproperty
'MS_Description', N'父id，一级节点父id是0',
'SCHEMA', N'dbo',
'TABLE', N'hr_organization',
'COLUMN', N'org_parent_id'
GO

EXEC sp_addextendedproperty
'MS_Description', N'父ids',
'SCHEMA', N'dbo',
'TABLE', N'hr_organization',
'COLUMN', N'org_pids'
GO

EXEC sp_addextendedproperty
'MS_Description', N'组织名称',
'SCHEMA', N'dbo',
'TABLE', N'hr_organization',
'COLUMN', N'org_name'
GO

EXEC sp_addextendedproperty
'MS_Description', N'组织编码',
'SCHEMA', N'dbo',
'TABLE', N'hr_organization',
'COLUMN', N'org_code'
GO

EXEC sp_addextendedproperty
'MS_Description', N'排序',
'SCHEMA', N'dbo',
'TABLE', N'hr_organization',
'COLUMN', N'org_sort'
GO

EXEC sp_addextendedproperty
'MS_Description', N'状态：1-启用，2-禁用',
'SCHEMA', N'dbo',
'TABLE', N'hr_organization',
'COLUMN', N'status_flag'
GO

EXEC sp_addextendedproperty
'MS_Description', N'描述',
'SCHEMA', N'dbo',
'TABLE', N'hr_organization',
'COLUMN', N'org_remark'
GO

EXEC sp_addextendedproperty
'MS_Description', N'删除标记：Y-已删除，N-未删除',
'SCHEMA', N'dbo',
'TABLE', N'hr_organization',
'COLUMN', N'del_flag'
GO

EXEC sp_addextendedproperty
'MS_Description', N'创建时间',
'SCHEMA', N'dbo',
'TABLE', N'hr_organization',
'COLUMN', N'create_time'
GO

EXEC sp_addextendedproperty
'MS_Description', N'创建人',
'SCHEMA', N'dbo',
'TABLE', N'hr_organization',
'COLUMN', N'create_user'
GO

EXEC sp_addextendedproperty
'MS_Description', N'更新时间',
'SCHEMA', N'dbo',
'TABLE', N'hr_organization',
'COLUMN', N'update_time'
GO

EXEC sp_addextendedproperty
'MS_Description', N'更新人',
'SCHEMA', N'dbo',
'TABLE', N'hr_organization',
'COLUMN', N'update_user'
GO

EXEC sp_addextendedproperty
'MS_Description', N'组织机构信息',
'SCHEMA', N'dbo',
'TABLE', N'hr_organization'
GO


-- ----------------------------
-- Records of hr_organization
-- ----------------------------
INSERT INTO [dbo].[hr_organization]  VALUES (N'1339554696976781407', N'-1', N'[-1],', N'Guns总公司', N'guns_level_one', N'1.00', N'1', NULL, N'N', NULL, NULL, NULL, NULL)
GO

INSERT INTO [dbo].[hr_organization]  VALUES (N'1339554696976781408', N'1339554696976781407', N'[-1],[1339554696976781407],', N'北京分公司', N'guns_beijing', N'2.00', N'1', NULL, N'N', NULL, NULL, NULL, NULL)
GO

INSERT INTO [dbo].[hr_organization]  VALUES (N'1339554696976781409', N'1339554696976781408', N'[-1],[1339554696976781407],[1339554696976781408],', N'北京东直门分公司', N'guns_beijing_dongzhimen', N'3.00', N'1', NULL, N'N', NULL, NULL, NULL, NULL)
GO


-- ----------------------------
-- Table structure for hr_position
-- ----------------------------
IF EXISTS (SELECT * FROM sys.all_objects WHERE object_id = OBJECT_ID(N'[dbo].[hr_position]') AND type IN ('U'))
	DROP TABLE [dbo].[hr_position]
GO

CREATE TABLE [dbo].[hr_position] (
  [position_id] bigint  NOT NULL,
  [position_name] nvarchar(100) COLLATE Chinese_PRC_CI_AS  NOT NULL,
  [position_code] nvarchar(100) COLLATE Chinese_PRC_CI_AS  NOT NULL,
  [position_sort] decimal(10,2)  NOT NULL,
  [status_flag] tinyint  NOT NULL,
  [position_remark] nvarchar(255) COLLATE Chinese_PRC_CI_AS  NULL,
  [del_flag] nchar(1) COLLATE Chinese_PRC_CI_AS  NOT NULL,
  [create_time] datetime2(7)  NULL,
  [create_user] bigint  NULL,
  [update_time] datetime2(7)  NULL,
  [update_user] bigint  NULL
)
GO

ALTER TABLE [dbo].[hr_position] SET (LOCK_ESCALATION = TABLE)
GO

EXEC sp_addextendedproperty
'MS_Description', N'主键',
'SCHEMA', N'dbo',
'TABLE', N'hr_position',
'COLUMN', N'position_id'
GO

EXEC sp_addextendedproperty
'MS_Description', N'职位名称',
'SCHEMA', N'dbo',
'TABLE', N'hr_position',
'COLUMN', N'position_name'
GO

EXEC sp_addextendedproperty
'MS_Description', N'职位编码',
'SCHEMA', N'dbo',
'TABLE', N'hr_position',
'COLUMN', N'position_code'
GO

EXEC sp_addextendedproperty
'MS_Description', N'排序',
'SCHEMA', N'dbo',
'TABLE', N'hr_position',
'COLUMN', N'position_sort'
GO

EXEC sp_addextendedproperty
'MS_Description', N'状态：1-启用，2-禁用',
'SCHEMA', N'dbo',
'TABLE', N'hr_position',
'COLUMN', N'status_flag'
GO

EXEC sp_addextendedproperty
'MS_Description', N'备注',
'SCHEMA', N'dbo',
'TABLE', N'hr_position',
'COLUMN', N'position_remark'
GO

EXEC sp_addextendedproperty
'MS_Description', N'删除标记：Y-已删除，N-未删除',
'SCHEMA', N'dbo',
'TABLE', N'hr_position',
'COLUMN', N'del_flag'
GO

EXEC sp_addextendedproperty
'MS_Description', N'创建时间',
'SCHEMA', N'dbo',
'TABLE', N'hr_position',
'COLUMN', N'create_time'
GO

EXEC sp_addextendedproperty
'MS_Description', N'创建人',
'SCHEMA', N'dbo',
'TABLE', N'hr_position',
'COLUMN', N'create_user'
GO

EXEC sp_addextendedproperty
'MS_Description', N'更新时间',
'SCHEMA', N'dbo',
'TABLE', N'hr_position',
'COLUMN', N'update_time'
GO

EXEC sp_addextendedproperty
'MS_Description', N'更新人',
'SCHEMA', N'dbo',
'TABLE', N'hr_position',
'COLUMN', N'update_user'
GO

EXEC sp_addextendedproperty
'MS_Description', N'职位信息',
'SCHEMA', N'dbo',
'TABLE', N'hr_position'
GO


-- ----------------------------
-- Records of hr_position
-- ----------------------------
INSERT INTO [dbo].[hr_position]  VALUES (N'1339554696976781332', N'总监', N'zg', N'1.00', N'1', N'', N'N', N'2020-12-16 13:35:58.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[hr_position]  VALUES (N'1339554696976781333', N'总经理', N'zjl', N'2.00', N'1', N'', N'N', N'2020-12-17 19:21:47.0000000', N'-1', N'2020-12-17 20:45:43.0000000', N'-1')
GO

INSERT INTO [dbo].[hr_position]  VALUES (N'1339554696976781334', N'董事长', N'dsz', N'3.00', N'1', N'', N'N', N'2020-12-17 20:02:16.0000000', N'-1', NULL, NULL)
GO


-- ----------------------------
-- Table structure for sys_app
-- ----------------------------
IF EXISTS (SELECT * FROM sys.all_objects WHERE object_id = OBJECT_ID(N'[dbo].[sys_app]') AND type IN ('U'))
	DROP TABLE [dbo].[sys_app]
GO

CREATE TABLE [dbo].[sys_app] (
  [app_id] bigint  NOT NULL,
  [app_name] nvarchar(100) COLLATE Chinese_PRC_CI_AS  NOT NULL,
  [app_code] nvarchar(100) COLLATE Chinese_PRC_CI_AS  NOT NULL,
  [active_flag] nchar(1) COLLATE Chinese_PRC_CI_AS  NOT NULL,
  [status_flag] tinyint  NOT NULL,
  [del_flag] nchar(1) COLLATE Chinese_PRC_CI_AS  NOT NULL,
  [create_time] datetime2(7)  NULL,
  [create_user] bigint  NULL,
  [update_time] datetime2(7)  NULL,
  [update_user] bigint  NULL
)
GO

ALTER TABLE [dbo].[sys_app] SET (LOCK_ESCALATION = TABLE)
GO

EXEC sp_addextendedproperty
'MS_Description', N'主键id',
'SCHEMA', N'dbo',
'TABLE', N'sys_app',
'COLUMN', N'app_id'
GO

EXEC sp_addextendedproperty
'MS_Description', N'应用名称',
'SCHEMA', N'dbo',
'TABLE', N'sys_app',
'COLUMN', N'app_name'
GO

EXEC sp_addextendedproperty
'MS_Description', N'编码',
'SCHEMA', N'dbo',
'TABLE', N'sys_app',
'COLUMN', N'app_code'
GO

EXEC sp_addextendedproperty
'MS_Description', N'是否默认激活：Y-是，N-否，激活的应用下的菜单会在首页默认展开',
'SCHEMA', N'dbo',
'TABLE', N'sys_app',
'COLUMN', N'active_flag'
GO

EXEC sp_addextendedproperty
'MS_Description', N'状态：1-启用，2-禁用',
'SCHEMA', N'dbo',
'TABLE', N'sys_app',
'COLUMN', N'status_flag'
GO

EXEC sp_addextendedproperty
'MS_Description', N'是否删除：Y-已删除，N-未删除',
'SCHEMA', N'dbo',
'TABLE', N'sys_app',
'COLUMN', N'del_flag'
GO

EXEC sp_addextendedproperty
'MS_Description', N'创建时间',
'SCHEMA', N'dbo',
'TABLE', N'sys_app',
'COLUMN', N'create_time'
GO

EXEC sp_addextendedproperty
'MS_Description', N'创建人',
'SCHEMA', N'dbo',
'TABLE', N'sys_app',
'COLUMN', N'create_user'
GO

EXEC sp_addextendedproperty
'MS_Description', N'修改时间',
'SCHEMA', N'dbo',
'TABLE', N'sys_app',
'COLUMN', N'update_time'
GO

EXEC sp_addextendedproperty
'MS_Description', N'修改人',
'SCHEMA', N'dbo',
'TABLE', N'sys_app',
'COLUMN', N'update_user'
GO

EXEC sp_addextendedproperty
'MS_Description', N'系统应用',
'SCHEMA', N'dbo',
'TABLE', N'sys_app'
GO


-- ----------------------------
-- Records of sys_app
-- ----------------------------
INSERT INTO [dbo].[sys_app]  VALUES (N'1265476890672672821', N'系统应用', N'system', N'Y', N'1', N'N', N'2020-03-25 19:07:00.0000000', N'1265476890672672808', N'2021-01-08 20:51:51.0000000', N'1339550467939639299')
GO

INSERT INTO [dbo].[sys_app]  VALUES (N'1265476890672672823', N'业务应用', N'business', N'N', N'1', N'N', N'2020-03-26 08:40:33.0000000', N'1265476890672672808', N'2021-01-08 20:49:58.0000000', N'1339550467939639299')
GO


-- ----------------------------
-- Table structure for sys_config
-- ----------------------------
IF EXISTS (SELECT * FROM sys.all_objects WHERE object_id = OBJECT_ID(N'[dbo].[sys_config]') AND type IN ('U'))
	DROP TABLE [dbo].[sys_config]
GO

CREATE TABLE [dbo].[sys_config] (
  [config_id] bigint  NOT NULL,
  [config_name] nvarchar(255) COLLATE Chinese_PRC_CI_AS  NOT NULL,
  [config_code] nvarchar(100) COLLATE Chinese_PRC_CI_AS  NULL,
  [config_value] nvarchar(max) COLLATE Chinese_PRC_CI_AS  NOT NULL,
  [sys_flag] nchar(1) COLLATE Chinese_PRC_CI_AS  NULL,
  [remark] nvarchar(255) COLLATE Chinese_PRC_CI_AS  NULL,
  [status_flag] tinyint  NULL,
  [group_code] nvarchar(255) COLLATE Chinese_PRC_CI_AS  NULL,
  [del_flag] nchar(1) COLLATE Chinese_PRC_CI_AS  NOT NULL,
  [create_time] datetime2(7)  NULL,
  [create_user] bigint  NULL,
  [update_time] datetime2(7)  NULL,
  [update_user] bigint  NULL
)
GO

ALTER TABLE [dbo].[sys_config] SET (LOCK_ESCALATION = TABLE)
GO

EXEC sp_addextendedproperty
'MS_Description', N'主键',
'SCHEMA', N'dbo',
'TABLE', N'sys_config',
'COLUMN', N'config_id'
GO

EXEC sp_addextendedproperty
'MS_Description', N'名称',
'SCHEMA', N'dbo',
'TABLE', N'sys_config',
'COLUMN', N'config_name'
GO

EXEC sp_addextendedproperty
'MS_Description', N'属性值',
'SCHEMA', N'dbo',
'TABLE', N'sys_config',
'COLUMN', N'config_value'
GO

EXEC sp_addextendedproperty
'MS_Description', N'是否是系统参数：Y-是，N-否',
'SCHEMA', N'dbo',
'TABLE', N'sys_config',
'COLUMN', N'sys_flag'
GO

EXEC sp_addextendedproperty
'MS_Description', N'备注',
'SCHEMA', N'dbo',
'TABLE', N'sys_config',
'COLUMN', N'remark'
GO

EXEC sp_addextendedproperty
'MS_Description', N'状态：1-正常，2-停用',
'SCHEMA', N'dbo',
'TABLE', N'sys_config',
'COLUMN', N'status_flag'
GO

EXEC sp_addextendedproperty
'MS_Description', N'常量所属分类的编码，来自于“常量的分类”字典',
'SCHEMA', N'dbo',
'TABLE', N'sys_config',
'COLUMN', N'group_code'
GO

EXEC sp_addextendedproperty
'MS_Description', N'是否删除：Y-被删除，N-未删除',
'SCHEMA', N'dbo',
'TABLE', N'sys_config',
'COLUMN', N'del_flag'
GO

EXEC sp_addextendedproperty
'MS_Description', N'创建时间',
'SCHEMA', N'dbo',
'TABLE', N'sys_config',
'COLUMN', N'create_time'
GO

EXEC sp_addextendedproperty
'MS_Description', N'创建人',
'SCHEMA', N'dbo',
'TABLE', N'sys_config',
'COLUMN', N'create_user'
GO

EXEC sp_addextendedproperty
'MS_Description', N'修改时间',
'SCHEMA', N'dbo',
'TABLE', N'sys_config',
'COLUMN', N'update_time'
GO

EXEC sp_addextendedproperty
'MS_Description', N'修改人',
'SCHEMA', N'dbo',
'TABLE', N'sys_config',
'COLUMN', N'update_user'
GO

EXEC sp_addextendedproperty
'MS_Description', N'参数配置',
'SCHEMA', N'dbo',
'TABLE', N'sys_config'
GO


-- ----------------------------
-- Records of sys_config
-- ----------------------------
INSERT INTO [dbo].[sys_config]  VALUES (N'2', N'JWT安全码', N'SYS_JWT_SECRET', N'1928374650abcdef', N'Y', NULL, N'1', N'sys_config', N'N', NULL, NULL, NULL, NULL)
GO

INSERT INTO [dbo].[sys_config]  VALUES (N'3', N'JWT过期时间', N'SYS_JWT_TIMEOUT_SECONDS', N'259200', N'Y', NULL, N'1', N'sys_config', N'N', NULL, NULL, NULL, NULL)
GO

INSERT INTO [dbo].[sys_config]  VALUES (N'4', N'Linux本地文件保存路径', N'SYS_LOCAL_FILE_SAVE_PATH_LINUX', N'/data/home/rays/dev/tmp', N'Y', NULL, N'1', N'sys_config', N'N', NULL, NULL, NULL, NULL)
GO

INSERT INTO [dbo].[sys_config]  VALUES (N'5', N'Windows本地文件保存路径', N'SYS_LOCAL_FILE_SAVE_PATH_WINDOWS', N'd:/tmp/file', N'Y', NULL, N'1', N'sys_config', N'N', NULL, NULL, NULL, NULL)
GO

INSERT INTO [dbo].[sys_config]  VALUES (N'6', N'不需要过滤的url', N'SYS_NONE_SECURITY_URLS', N'/assets/**,/login,/swagger-ui.html,/favicon.ico,/swagger-ui/**,', N'Y', NULL, N'1', N'sys_config', N'N', NULL, NULL, NULL, NULL)
GO

INSERT INTO [dbo].[sys_config]  VALUES (N'7', N'附件上传方式', N'ATTACHMENT_UPLOAD_METHOD', N'tencent_cloud_file_config', N'Y', N'', N'1', N'file_config', N'N', NULL, NULL, N'2020-12-09 16:03:01.0000000', N'2020')
GO

INSERT INTO [dbo].[sys_config]  VALUES (N'8', N'session过期时间', N'SYS_SESSION_EXPIRED_SECONDS', N'3600', N'Y', NULL, N'1', N'auth_config', N'N', NULL, NULL, NULL, NULL)
GO

INSERT INTO [dbo].[sys_config]  VALUES (N'9', N'账号单端登录限制', N'SYS_SINGLE_ACCOUNT_LOGIN_FLAG', N'false', N'Y', NULL, N'1', N'auth_config', N'N', NULL, NULL, NULL, NULL)
GO

INSERT INTO [dbo].[sys_config]  VALUES (N'10', N'携带token的header头的名称', N'SYS_AUTH_HEADER_NAME', N'Authorization', N'Y', NULL, N'1', N'auth_config', N'N', NULL, NULL, NULL, NULL)
GO

INSERT INTO [dbo].[sys_config]  VALUES (N'11', N'携带token的param传参的名称', N'SYS_AUTH_PARAM_NAME', N'token', N'Y', NULL, N'1', N'auth_config', N'N', NULL, NULL, NULL, NULL)
GO

INSERT INTO [dbo].[sys_config]  VALUES (N'12', N'系统默认密码', N'SYS_DEFAULT_PASSWORD', N'123456', N'Y', NULL, N'1', N'auth_config', N'N', NULL, NULL, NULL, NULL)
GO

INSERT INTO [dbo].[sys_config]  VALUES (N'14', N'会话保存在cookie中时，cooke的name', N'SYS_SESSION_COOKIE_NAME', N'Authorization', N'Y', NULL, N'1', N'auth_config', N'N', NULL, NULL, NULL, NULL)
GO

INSERT INTO [dbo].[sys_config]  VALUES (N'15', N'beetl自动检查资源', N'RESOURCE_AUTO_CHECK', N'true', N'Y', NULL, N'1', N'sys_config', N'N', NULL, NULL, NULL, NULL)
GO

INSERT INTO [dbo].[sys_config]  VALUES (N'21', N'系统发布版本', N'SYS_RELEASE_VERSION', N'20210101', N'Y', NULL, N'1', N'sys_config', N'N', NULL, NULL, NULL, NULL)
GO

INSERT INTO [dbo].[sys_config]  VALUES (N'22', N'多租户开关', N'SYS_TENANT_OPEN', N'false', N'Y', NULL, N'1', N'sys_config', N'N', NULL, NULL, NULL, NULL)
GO

INSERT INTO [dbo].[sys_config]  VALUES (N'23', N'验证码开关', N'SYS_CAPTCHA_OPEN', N'false', N'Y', NULL, N'1', N'sys_config', N'N', NULL, NULL, NULL, NULL)
GO

INSERT INTO [dbo].[sys_config]  VALUES (N'24', N'系统名称', N'SYS_SYSTEM_NAME', N'Guns快速开发平台', N'Y', NULL, N'1', N'sys_config', N'N', NULL, NULL, NULL, NULL)
GO

INSERT INTO [dbo].[sys_config]  VALUES (N'25', N'Beetl默认边界符开始', N'DELIMITER_STATEMENT_START', N'@', N'Y', NULL, N'1', N'sys_config', N'N', NULL, NULL, NULL, NULL)
GO

INSERT INTO [dbo].[sys_config]  VALUES (N'26', N'Beetl边界符的结束', N'DELIMITER_STATEMENT_END', N'null', N'Y', NULL, N'1', N'sys_config', N'N', NULL, NULL, NULL, NULL)
GO

INSERT INTO [dbo].[sys_config]  VALUES (N'27', N'自定义标签文件Root目录', N'RESOURCE_TAG_ROOT', N'common/tags', N'Y', NULL, N'1', N'sys_config', N'N', NULL, NULL, NULL, NULL)
GO

INSERT INTO [dbo].[sys_config]  VALUES (N'28', N'自定义标签文件后缀', N'RESOURCE_TAG_SUFFIX', N'tag', N'Y', NULL, N'1', N'sys_config', N'N', NULL, NULL, NULL, NULL)
GO

INSERT INTO [dbo].[sys_config]  VALUES (N'29', N'获取文件生成auth url的失效时间', N'SYS_DEFAULT_FILE_TIMEOUT_SECONDS', N'3600', N'Y', NULL, N'1', N'sys_config', N'N', NULL, NULL, NULL, NULL)
GO

INSERT INTO [dbo].[sys_config]  VALUES (N'30', N'服务默认部署的环境地址', N'SYS_SERVER_DEPLOY_HOST', N'http://localhost:8080', N'Y', NULL, N'1', N'sys_config', N'N', NULL, NULL, NULL, NULL)
GO

INSERT INTO [dbo].[sys_config]  VALUES (N'31', N'系统默认头像Base64', N'SYS_DEFAULT_AVATAR_BASE64', N'iVBORw0KGgoAAAANSUhEUgAAAIAAAACACAYAAADDPmHLAAAIBUlEQVR4Xu2dW2wUVRjH/7Ntt3dqse2WS0VNtwaM8aEFVEqEhAQflAehErxAvAZJ0Ghotw8++sC2jRpMhBg1AU2IVNAIGogkYChRgT4YRANTEFIlu9tCLbRdej1mtm4t3bZnZrtnZg7nmxdoOvNd/v/ffnN2OrujgTalFdCU7p6aBwGgOAQEAAGguAKKt08TgABQXAHF26cJQAAoroDi7dMEIAAUV0Dx9mkCEACKK6B4+zQBCADFFVC8fZoABIDiCijePk0AAkBxBRRvnyYAAaC4Aoq3TxOAAFBcAcXbpwlAACiugOLt0wQgAMwrECj1N4JhGzQ0BUN6rfkjaU/RCgR8/q0Adlj1xvQEqCvxP61p2B9vhDGsbYjoB0Q3RvH5CtSX+DczDTuT8cY0AAGf/xiAFePKOR4M6yv55dEeohWYiTcEgGh3bIhvFwCnACwe60djrcFQW5UN/VEKjgKB0vIzYFplMt6YmgD1peU1jGn7EupgqA1G9CZyyDkFAiV+Y1HemKw3XADqSspf0DRtz5QtjmjLgx0XWpyTQN3MgeKKanjYiZl4wwUgUOo/AYbqwtJBrNzQhSVPduPsj3k4+FExbnSmQwM7uT3cVq2uDc51Xu8rb2HQls0qGsJTWzrw0OM9lr3hA+DzRwAUV66+gZq68Fi3u9+Ziz9+yjV+7gyG9WLnZFA3c8Dn7wBQtPDRXmx692pS3pgBgBmRV228hlWbro8l+aqxBGcOF4z+zEaWqWuDg51rnpNG9qonurGu1nidjm5Hd8/G0T13x/4fDOvTepw0AM0NJWg98h8ADmpAqYHK1d2oqSMAlGXBcQBqSmkSOEFfc6g7ltZxADbMLUBZltcJDZTN2X5rAHuvEgAEgBsmwEtvdeE+/6CyZjjR+J96Bj57v9Adp4DX3vsL9z8cdUIHZXNe+jUbH7893x0A0ASwn0NXTQBaBNoPAC0C7dfcVRkJAFfZYX8xBID9mrsqIwHgKjvsL4YAsF9zV2UkAFxlh/3FEAD2a+6qjASAq+ywvxhpAUgr60P+m7/DUzBgXjXjniQN6P+5GL2f+hOOy6yOIHfjRUCL3bxkabt1eB769i9IOMZbdQ25z16Clm/xbxzDGvpPF01a5/gkOeuuwFvZiZ5PKjB0Md9SzcbO0gKQ8UA38reds9ywccDA2UL07FiYcGzui23IfOz/O2KsBJ8qpveRDuS9rFsJNbbvVDHHBzM0MLSIHixD9Nsyy3mkBcDoNK2sF56cIdNN56y/HDsm+v18RL++J+G47DXtyH6qHcPtuej78l5TcXkxtcxhpM2JwvjX7MaLSQCYVXLCfrxXSxyAwfMFuNn0oKksvJimgliskwBIRlUgdsqYblwSAA7fFCr6r4EEQOIrR+o1gNVBQAAQAHQKmMAATYBxgtAaQLI1gHdxJ9igB4immTobZK+/jHQTbwNT+S7AkzeE9EX/gA2krk56FwAg57lLyFoRMmX8xJ0Gz92Fmx8smvI6QCoByHv1ArxLOlNaJwEAID6uLSurAdFDZYh+k3jVTMQpwLgKaFwNtLwNa4h+Nz92hW+6jbew5eWVdg2QjFk8MZKJyTMgmZi8OmkCjJsAVsY1T9hkzCIARlVNycfDrVwISsYsAuAOug5AAIyayZtAPOhpDSD4OoAIUGkNQGuAMQZoAlj40y1vHCbzauUZkExMXp00AeITYE07WG86htpj3zJmeus/XoqBM6NffjR+i5vF+szHNK4sajlDGGgtQs+uioSYea/o8C7tgJWYRpCRzkwM/lY4aZ0EgLH4qT2HjIrRb7awuk11+9RMYg5eKMDNxsSbSGYS08xtXrwJxNNG2kWg0VjelvOxa+wjkSxen7f9fuj8LBjXDybbjJgY9GA4bC5m2rw+II2h/4c5k8bMWnUVGQu7wYY8GP47x3SdI13eWF9T1RkPZFxm1rzD6G/xmY49fkepAUiqYzroNgUIAMWBIAAIAPqWMJUZoAmgsvsyfzJIcd9S1j5NgJRJKWcgAkBO31JWtasAeH5pOhbM9qSsOQrEV+DK9RF88cvo5ysd/7Jo+qZQvmGp3sNV3xRKAKTaXn48VwFApwC+Yanew1WnACv3BKZaCFXjuWoRSADYj6GrAKBHxtgPgJHRNY+McaZ9yhpXwPG3gWSFswo4AgA9ONJZ02PZbXpwJD061gVeT1ZCYIrH+jY3+NB6ZJZxSEcwrJdMVz7/o2H08GiX2g9M9mDvU4cKcGxvIbpCGcYH/1qCIX35jACgx8e71n/wvGGMbWyItH0+IwCMg+tLy2sY0/YlBGKoDUb0JvdKdOdXNpU3msae2R5qa+YpwD0FxAMEfP5TABaPBdRYazDUVsVLQL8Xr0CCN8DpYFhfYiazFQCOAVgxLujxYFhfaSYJ7SNWgYDPn7Q3BIBYb2yJbgsA9SX+zUzDznhHGsPr2yP6Lls6pCTTKjDRG8awtiGiHzAjm+kJYAQL+PxbAewA8EYwrH9oJgHtY48CY95oaAqG9FqzWS0BYDYo7SePAgSAPF4JqZQAECKrPEEJAHm8ElIpASBEVnmCEgDyeCWkUgJAiKzyBCUA5PFKSKUEgBBZ5QlKAMjjlZBKCQAhssoTlACQxyshlRIAQmSVJygBII9XQiolAITIKk9QAkAer4RUSgAIkVWeoASAPF4JqZQAECKrPEEJAHm8ElIpASBEVnmCEgDyeCWkUgJAiKzyBCUA5PFKSKUEgBBZ5QlKAMjjlZBK/wWoX5T5KOBLqgAAAABJRU5ErkJggg==', N'Y', NULL, N'1', N'sys_config', N'N', NULL, NULL, NULL, NULL)
GO

INSERT INTO [dbo].[sys_config]  VALUES (N'32', N'用于auth模块权限校验的jwt失效时间', N'SYS_AUTH_JWT_TIMEOUT_SECONDS', N'604800', N'Y', NULL, N'1', N'auth_config', N'N', NULL, NULL, NULL, NULL)
GO

INSERT INTO [dbo].[sys_config]  VALUES (N'33', N'Druid监控界面的url映射', N'SYS_DRUID_URL_MAPPINGS', N'/druid/*', N'Y', NULL, N'1', N'sys_config', N'N', NULL, NULL, NULL, NULL)
GO

INSERT INTO [dbo].[sys_config]  VALUES (N'34', N'Druid控制台账号', N'SYS_DRUID_ACCOUNT', N'admin', N'Y', NULL, N'1', N'sys_config', N'N', NULL, NULL, NULL, NULL)
GO

INSERT INTO [dbo].[sys_config]  VALUES (N'35', N'Druid控制台账号密码', N'SYS_DRUID_PASSWORD', N'', N'Y', N'默认是空串，为空会让程序自动创建一个随机密码', N'1', N'sys_config', N'N', NULL, NULL, NULL, NULL)
GO

INSERT INTO [dbo].[sys_config]  VALUES (N'36', N'Druid控制台的监控数据是否可以重置清零', N'SYS_DRUID_RESET_ENABLE', N'false', N'Y', NULL, N'1', N'sys_config', N'N', NULL, NULL, NULL, NULL)
GO

INSERT INTO [dbo].[sys_config]  VALUES (N'37', N'druid web url统计的拦截范围', N'SYS_DRUID_WEB_STAT_FILTER_URL_PATTERN', N'/*', N'Y', NULL, N'1', N'sys_config', N'N', NULL, NULL, NULL, NULL)
GO

INSERT INTO [dbo].[sys_config]  VALUES (N'38', N'druid web url统计的排除拦截表达式', N'SYS_DRUID_WEB_STAT_FILTER_EXCLUSIONS', N'*.js,*.gif,*.jpg,*.png,*.css,*.ico,/druid/*', N'Y', NULL, N'1', N'sys_config', N'N', NULL, NULL, NULL, NULL)
GO

INSERT INTO [dbo].[sys_config]  VALUES (N'39', N'druid web url统计的session统计开关', N'SYS_DRUID_WEB_STAT_FILTER_SESSION_STAT_ENABLE', N'false', N'Y', NULL, N'1', N'sys_config', N'N', NULL, NULL, NULL, NULL)
GO

INSERT INTO [dbo].[sys_config]  VALUES (N'40', N'druid web url统计的session名称', N'SYS_DRUID_WEB_STAT_FILTER_PRINCIPAL_SESSION_NAME', N'Authorization', N'Y', NULL, N'1', N'sys_config', N'N', NULL, NULL, NULL, NULL)
GO

INSERT INTO [dbo].[sys_config]  VALUES (N'41', N'druid web url统计的session最大监控数', N'SYS_DRUID_WEB_STAT_FILTER_SESSION_STAT_MAX_COUNT', N'1000', N'Y', NULL, N'1', N'sys_config', N'N', NULL, NULL, NULL, NULL)
GO

INSERT INTO [dbo].[sys_config]  VALUES (N'42', N'druid web url统计的cookie名称', N'SYS_DRUID_WEB_STAT_FILTER_PRINCIPAL_COOKIE_NAME', N'Authorization', N'Y', NULL, N'1', N'sys_config', N'N', NULL, NULL, NULL, NULL)
GO

INSERT INTO [dbo].[sys_config]  VALUES (N'43', N'druid web url统计的是否开启监控单个url调用的sql列表', N'SYS_DRUID_WEB_STAT_FILTER_PROFILE_ENABLE', N'true', N'Y', NULL, N'1', N'sys_config', N'N', NULL, NULL, NULL, NULL)
GO

INSERT INTO [dbo].[sys_config]  VALUES (N'44', N'阿里云短信的accessKeyId', N'SYS_ALIYUN_SMS_ACCESS_KEY_ID', N'你的accessKeyId', N'Y', NULL, N'1', N'sms_config', N'N', NULL, NULL, NULL, NULL)
GO

INSERT INTO [dbo].[sys_config]  VALUES (N'45', N'阿里云短信的accessKeySecret', N'SYS_ALIYUN_SMS_ACCESS_KEY_SECRET', N'你的secret', N'Y', NULL, N'1', N'sms_config', N'N', NULL, NULL, NULL, NULL)
GO

INSERT INTO [dbo].[sys_config]  VALUES (N'46', N'阿里云短信的签名', N'SYS_ALIYUN_SMS_SIGN_NAME', N'签名名称', N'Y', NULL, N'1', N'sms_config', N'N', NULL, NULL, NULL, NULL)
GO

INSERT INTO [dbo].[sys_config]  VALUES (N'1350666094452482049', N'获取XSS排除过滤的url范围', N'SYS_XSS_URL_EXCLUSIONS', N'/sysNotice/add,/sysNotice/edit,/databaseInfo/add', N'Y', N'', N'1', N'sys_config', N'N', N'2021-01-17 12:47:46.0000000', N'1339550467939639299', N'2021-03-04 22:14:14.0000000', N'1339550467939639299')
GO

INSERT INTO [dbo].[sys_config]  VALUES (N'1350666483050553346', N'beetl自定义支持HTML标签', N'HTML_TAG_FLAG', N'tag:', N'Y', N'', N'1', N'sys_config', N'N', N'2021-01-17 12:49:18.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_config]  VALUES (N'1356246056131649538', N'websocket的ws-url', N'WEB_SOCKET_WS_URL', N'ws://localhost:8080/message/websocket/{userId}', N'Y', N'', N'1', N'sys_config', N'N', N'2021-02-01 22:20:32.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_config]  VALUES (N'1367118984192843778', N'邮件是否启用账号密码验证', N'SYS_EMAIL_ENABLE_AUTH', N'true', N'N', N'', N'1', N'java_mail_config', N'N', N'2021-03-03 22:25:40.0000000', N'1339550467939639299', N'2021-03-03 22:25:43.0000000', N'1339550467939639299')
GO

INSERT INTO [dbo].[sys_config]  VALUES (N'1367119064924807169', N'邮箱的账号', N'SYS_EMAIL_ACCOUNT', N'xxx@126.com', N'N', N'', N'1', N'java_mail_config', N'N', N'2021-03-03 22:26:00.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_config]  VALUES (N'1367119226749444098', N'邮箱的密码或者授权码', N'SYS_EMAIL_PASSWORD', N'xxx', N'N', N'', N'1', N'java_mail_config', N'N', N'2021-03-03 22:26:38.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_config]  VALUES (N'1367119286195314689', N'邮箱的发送方邮箱', N'SYS_EMAIL_SEND_FROM', N'xxx@126.com', N'Y', N'', N'1', N'java_mail_config', N'N', N'2021-03-03 22:26:52.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_config]  VALUES (N'1367119399810621441', N'是否开启tls', N'SYS_EMAIL_START_TLS_ENABLE', N'true', N'N', N'使用 STARTTLS安全连接，STARTTLS是对纯文本通信协议的扩展。它将纯文本连接升级为加密连接（TLS或SSL）， 而不是使用一个单独的加密通信端口。', N'1', N'java_mail_config', N'N', N'2021-03-03 22:27:19.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_config]  VALUES (N'1367119457260003329', N'SSL安全连接', N'SYS_EMAIL_TLS_ENABLE', N'true', N'N', N'', N'1', N'java_mail_config', N'N', N'2021-03-03 22:27:33.0000000', N'1339550467939639299', N'2021-03-03 22:28:33.0000000', N'1339550467939639299')
GO

INSERT INTO [dbo].[sys_config]  VALUES (N'1367119505888763905', N'指定的端口连接到在使用指定的套接字工厂', N'SYS_EMAIL_SOCKET_FACTORY_PORT', N'465', N'Y', N'', N'1', N'java_mail_config', N'N', N'2021-03-03 22:27:45.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_config]  VALUES (N'1367119568455196674', N'SMTP超时时长，单位毫秒', N'SYS_EMAIL_SMTP_TIMEOUT', N'10000', N'N', N'', N'1', N'java_mail_config', N'N', N'2021-03-03 22:28:00.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_config]  VALUES (N'1367119662306942977', N'Socket连接超时值，单位毫秒，缺省值不超时', N'SYS_EMAIL_CONNECTION_TIMEOUT', N'10000', N'N', N'Socket连接超时值，单位毫秒，缺省值不超时', N'1', N'java_mail_config', N'N', N'2021-03-03 22:28:22.0000000', N'1339550467939639299', NULL, NULL)
GO


-- ----------------------------
-- Table structure for sys_database_info
-- ----------------------------
IF EXISTS (SELECT * FROM sys.all_objects WHERE object_id = OBJECT_ID(N'[dbo].[sys_database_info]') AND type IN ('U'))
	DROP TABLE [dbo].[sys_database_info]
GO

CREATE TABLE [dbo].[sys_database_info] (
  [db_id] bigint  NOT NULL,
  [db_name] nvarchar(255) COLLATE Chinese_PRC_CI_AS  NOT NULL,
  [jdbc_driver] nvarchar(255) COLLATE Chinese_PRC_CI_AS  NOT NULL,
  [jdbc_url] nvarchar(255) COLLATE Chinese_PRC_CI_AS  NOT NULL,
  [username] nvarchar(255) COLLATE Chinese_PRC_CI_AS  NOT NULL,
  [password] nvarchar(255) COLLATE Chinese_PRC_CI_AS  NOT NULL,
  [remarks] nvarchar(255) COLLATE Chinese_PRC_CI_AS  NULL,
  [del_flag] nchar(1) COLLATE Chinese_PRC_CI_AS  NOT NULL,
  [create_time] datetime2(7)  NULL,
  [create_user] bigint  NULL,
  [update_time] datetime2(7)  NULL,
  [update_user] bigint  NULL
)
GO

ALTER TABLE [dbo].[sys_database_info] SET (LOCK_ESCALATION = TABLE)
GO

EXEC sp_addextendedproperty
'MS_Description', N'主键',
'SCHEMA', N'dbo',
'TABLE', N'sys_database_info',
'COLUMN', N'db_id'
GO

EXEC sp_addextendedproperty
'MS_Description', N'数据库名称（英文名称）',
'SCHEMA', N'dbo',
'TABLE', N'sys_database_info',
'COLUMN', N'db_name'
GO

EXEC sp_addextendedproperty
'MS_Description', N'jdbc的驱动类型',
'SCHEMA', N'dbo',
'TABLE', N'sys_database_info',
'COLUMN', N'jdbc_driver'
GO

EXEC sp_addextendedproperty
'MS_Description', N'jdbc的url',
'SCHEMA', N'dbo',
'TABLE', N'sys_database_info',
'COLUMN', N'jdbc_url'
GO

EXEC sp_addextendedproperty
'MS_Description', N'数据库连接的账号',
'SCHEMA', N'dbo',
'TABLE', N'sys_database_info',
'COLUMN', N'username'
GO

EXEC sp_addextendedproperty
'MS_Description', N'数据库连接密码',
'SCHEMA', N'dbo',
'TABLE', N'sys_database_info',
'COLUMN', N'password'
GO

EXEC sp_addextendedproperty
'MS_Description', N'备注，摘要',
'SCHEMA', N'dbo',
'TABLE', N'sys_database_info',
'COLUMN', N'remarks'
GO

EXEC sp_addextendedproperty
'MS_Description', N'是否删除，Y-被删除，N-未删除',
'SCHEMA', N'dbo',
'TABLE', N'sys_database_info',
'COLUMN', N'del_flag'
GO

EXEC sp_addextendedproperty
'MS_Description', N'创建时间',
'SCHEMA', N'dbo',
'TABLE', N'sys_database_info',
'COLUMN', N'create_time'
GO

EXEC sp_addextendedproperty
'MS_Description', N'创建人',
'SCHEMA', N'dbo',
'TABLE', N'sys_database_info',
'COLUMN', N'create_user'
GO

EXEC sp_addextendedproperty
'MS_Description', N'修改时间',
'SCHEMA', N'dbo',
'TABLE', N'sys_database_info',
'COLUMN', N'update_time'
GO

EXEC sp_addextendedproperty
'MS_Description', N'修改人',
'SCHEMA', N'dbo',
'TABLE', N'sys_database_info',
'COLUMN', N'update_user'
GO

EXEC sp_addextendedproperty
'MS_Description', N'多数据源信息',
'SCHEMA', N'dbo',
'TABLE', N'sys_database_info'
GO


-- ----------------------------
-- Records of sys_database_info
-- ----------------------------
INSERT INTO [dbo].[sys_database_info]  VALUES (N'1385258569163452418', N'guns', N'net.sourceforge.jtds.jdbc.Driver', N'jdbc:jtds:sqlserver://127.0.0.1:3433;DatabaseName=guns', N'sa', N'123456', N'主数据源，项目启动数据源！', N'N', N'2021-04-22 23:45:54.0000000', NULL, NULL, NULL)
GO


-- ----------------------------
-- Table structure for sys_dict
-- ----------------------------
IF EXISTS (SELECT * FROM sys.all_objects WHERE object_id = OBJECT_ID(N'[dbo].[sys_dict]') AND type IN ('U'))
	DROP TABLE [dbo].[sys_dict]
GO

CREATE TABLE [dbo].[sys_dict] (
  [dict_id] bigint  NOT NULL,
  [dict_code] nvarchar(255) COLLATE Chinese_PRC_CI_AS  NOT NULL,
  [dict_name] nvarchar(255) COLLATE Chinese_PRC_CI_AS  NOT NULL,
  [dict_name_pinyin] nvarchar(255) COLLATE Chinese_PRC_CI_AS  NULL,
  [dict_encode] nvarchar(255) COLLATE Chinese_PRC_CI_AS  NULL,
  [dict_type_code] nvarchar(255) COLLATE Chinese_PRC_CI_AS  NOT NULL,
  [dict_short_name] nvarchar(255) COLLATE Chinese_PRC_CI_AS  NULL,
  [dict_short_code] nvarchar(255) COLLATE Chinese_PRC_CI_AS  NULL,
  [dict_parent_id] bigint  NOT NULL,
  [status_flag] tinyint  NOT NULL,
  [dict_sort] decimal(10,2)  NULL,
  [dict_pids] nvarchar(1000) COLLATE Chinese_PRC_CI_AS  NOT NULL,
  [del_flag] nchar(1) COLLATE Chinese_PRC_CI_AS  NOT NULL,
  [create_time] datetime2(7)  NULL,
  [create_user] bigint  NULL,
  [update_time] datetime2(7)  NULL,
  [update_user] bigint  NULL
)
GO

ALTER TABLE [dbo].[sys_dict] SET (LOCK_ESCALATION = TABLE)
GO

EXEC sp_addextendedproperty
'MS_Description', N'字典id',
'SCHEMA', N'dbo',
'TABLE', N'sys_dict',
'COLUMN', N'dict_id'
GO

EXEC sp_addextendedproperty
'MS_Description', N'字典编码',
'SCHEMA', N'dbo',
'TABLE', N'sys_dict',
'COLUMN', N'dict_code'
GO

EXEC sp_addextendedproperty
'MS_Description', N'字典名称',
'SCHEMA', N'dbo',
'TABLE', N'sys_dict',
'COLUMN', N'dict_name'
GO

EXEC sp_addextendedproperty
'MS_Description', N'字典名称首字母',
'SCHEMA', N'dbo',
'TABLE', N'sys_dict',
'COLUMN', N'dict_name_pinyin'
GO

EXEC sp_addextendedproperty
'MS_Description', N'字典编码',
'SCHEMA', N'dbo',
'TABLE', N'sys_dict',
'COLUMN', N'dict_encode'
GO

EXEC sp_addextendedproperty
'MS_Description', N'字典类型的编码',
'SCHEMA', N'dbo',
'TABLE', N'sys_dict',
'COLUMN', N'dict_type_code'
GO

EXEC sp_addextendedproperty
'MS_Description', N'字典简称',
'SCHEMA', N'dbo',
'TABLE', N'sys_dict',
'COLUMN', N'dict_short_name'
GO

EXEC sp_addextendedproperty
'MS_Description', N'字典简称的编码',
'SCHEMA', N'dbo',
'TABLE', N'sys_dict',
'COLUMN', N'dict_short_code'
GO

EXEC sp_addextendedproperty
'MS_Description', N'上级字典的id(如果没有上级字典id，则为-1)',
'SCHEMA', N'dbo',
'TABLE', N'sys_dict',
'COLUMN', N'dict_parent_id'
GO

EXEC sp_addextendedproperty
'MS_Description', N'状态：(1-启用,2-禁用),参考 StatusEnum',
'SCHEMA', N'dbo',
'TABLE', N'sys_dict',
'COLUMN', N'status_flag'
GO

EXEC sp_addextendedproperty
'MS_Description', N'排序，带小数点',
'SCHEMA', N'dbo',
'TABLE', N'sys_dict',
'COLUMN', N'dict_sort'
GO

EXEC sp_addextendedproperty
'MS_Description', N'父id集合',
'SCHEMA', N'dbo',
'TABLE', N'sys_dict',
'COLUMN', N'dict_pids'
GO

EXEC sp_addextendedproperty
'MS_Description', N'是否删除，Y-被删除，N-未删除',
'SCHEMA', N'dbo',
'TABLE', N'sys_dict',
'COLUMN', N'del_flag'
GO

EXEC sp_addextendedproperty
'MS_Description', N'创建时间',
'SCHEMA', N'dbo',
'TABLE', N'sys_dict',
'COLUMN', N'create_time'
GO

EXEC sp_addextendedproperty
'MS_Description', N'创建用户id',
'SCHEMA', N'dbo',
'TABLE', N'sys_dict',
'COLUMN', N'create_user'
GO

EXEC sp_addextendedproperty
'MS_Description', N'修改时间',
'SCHEMA', N'dbo',
'TABLE', N'sys_dict',
'COLUMN', N'update_time'
GO

EXEC sp_addextendedproperty
'MS_Description', N'修改用户id',
'SCHEMA', N'dbo',
'TABLE', N'sys_dict',
'COLUMN', N'update_user'
GO

EXEC sp_addextendedproperty
'MS_Description', N'字典',
'SCHEMA', N'dbo',
'TABLE', N'sys_dict'
GO


-- ----------------------------
-- Records of sys_dict
-- ----------------------------
INSERT INTO [dbo].[sys_dict]  VALUES (N'1348235720908619802', N'M', N'男', N'n', N'male', N'sex', NULL, NULL, N'-1', N'1', N'1.00', N'[-1],', N'N', N'2021-01-14 14:46:13.0000000', NULL, NULL, NULL)
GO

INSERT INTO [dbo].[sys_dict]  VALUES (N'1348235720908619803', N'F', N'女', N'n', N'female', N'sex', NULL, NULL, N'-1', N'1', N'2.00', N'[-1],', N'N', N'2021-01-14 14:46:13.0000000', NULL, NULL, NULL)
GO

INSERT INTO [dbo].[sys_dict]  VALUES (N'1348235720908619804', N'1', N'启用', N'n', N'male', N'user_status', NULL, NULL, N'-1', N'1', N'1.00', N'[-1],', N'N', N'2021-01-14 14:46:13.0000000', NULL, NULL, NULL)
GO

INSERT INTO [dbo].[sys_dict]  VALUES (N'1348235720908619805', N'2', N'禁用', N'n', N'female', N'user_status', NULL, NULL, N'-1', N'1', N'2.00', N'[-1],', N'N', N'2021-01-14 14:46:13.0000000', NULL, NULL, NULL)
GO

INSERT INTO [dbo].[sys_dict]  VALUES (N'1348235720908619806', N'3', N'冻结', N'n', N'female', N'user_status', NULL, NULL, N'-1', N'1', N'2.00', N'[-1],', N'N', N'2021-01-14 14:46:13.0000000', NULL, NULL, NULL)
GO

INSERT INTO [dbo].[sys_dict]  VALUES (N'1350457799368257537', N'low', N'低', N'd', NULL, N'priority_level', N'低', N'', N'-1', N'1', N'1.00', N'-1', N'N', N'2021-01-16 23:00:04.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_dict]  VALUES (N'1350457870780477442', N'middle', N'中', N'z', NULL, N'priority_level', N'中', N'', N'-1', N'1', N'2.00', N'-1', N'N', N'2021-01-16 23:00:21.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_dict]  VALUES (N'1350457950417727489', N'high', N'高', N'g', NULL, N'priority_level', N'高', N'', N'-1', N'1', N'3.00', N'-1', N'N', N'2021-01-16 23:00:40.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_dict]  VALUES (N'1353547360691851266', N'sys_config', N'系统配置', N'xtpz', NULL, N'config_group', N'', N'', N'-1', N'1', N'1.00', N'-1', N'N', N'2021-01-25 11:36:53.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_dict]  VALUES (N'1353547405457657857', N'file_config', N'文件配置', N'wjpz', NULL, N'config_group', N'', N'', N'-1', N'1', N'2.00', N'-1', N'N', N'2021-01-25 11:37:04.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_dict]  VALUES (N'1353547460558229506', N'auth_config', N'鉴权配置', N'jqpz', NULL, N'config_group', N'', N'', N'-1', N'1', N'3.00', N'-1', N'N', N'2021-01-25 11:37:17.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_dict]  VALUES (N'1353547539293704194', N'sms_config', N'短信配置', N'dxpz', NULL, N'config_group', N'', N'', N'-1', N'1', N'4.00', N'-1', N'N', N'2021-01-25 11:37:36.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_dict]  VALUES (N'1353998066804658177', N'chinese', N'中文', N'zw', NULL, N'languages', N'', N'', N'-1', N'1', N'1.00', N'-1', N'N', N'2021-01-26 17:27:50.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_dict]  VALUES (N'1353998106784763906', N'english', N'english', N'yw', NULL, N'languages', N'', N'', N'-1', N'1', N'2.00', N'-1', N'N', N'2021-01-26 17:27:59.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_dict]  VALUES (N'1354040749627662337', N'role_system', N'系统角色', N'xtjs', NULL, N'role_type', N'', N'', N'-1', N'1', N'1.00', N'-1', N'N', N'2021-01-26 20:17:26.0000000', N'1339550467939639299', N'2021-01-26 20:19:56.0000000', N'1339550467939639299')
GO

INSERT INTO [dbo].[sys_dict]  VALUES (N'1354040819219554305', N'role_c', N'C端角色', N'Cdjs', NULL, N'role_type', N'', N'', N'-1', N'1', N'2.00', N'-1', N'N', N'2021-01-26 20:17:43.0000000', N'1339550467939639299', N'2021-01-26 20:19:43.0000000', N'1339550467939639299')
GO

INSERT INTO [dbo].[sys_dict]  VALUES (N'1354041049981771778', N'role_b', N'B端角色', N'Bdjs', NULL, N'role_type', N'', N'', N'-1', N'1', N'3.00', N'-1', N'N', N'2021-01-26 20:18:38.0000000', N'1339550467939639299', N'2021-01-26 20:19:50.0000000', N'1339550467939639299')
GO

INSERT INTO [dbo].[sys_dict]  VALUES (N'1365251792270045186', N'Y', N'是', N's', NULL, N'yn', NULL, NULL, N'-1', N'1', N'1.00', N'[-1],', N'N', N'2021-02-26 18:46:07.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_dict]  VALUES (N'1365251827812577282', N'N', N'否', N'f', NULL, N'yn', NULL, NULL, N'-1', N'1', N'2.00', N'[-1],', N'N', N'2021-02-26 18:46:16.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_dict]  VALUES (N'1365252384094728193', N'com.mysql.cj.jdbc.Driver', N'com.mysql.cj.jdbc.Driver', N'com.mysql.cj.jdbc.Driver', NULL, N'jdbc_type', NULL, NULL, N'-1', N'1', N'1.00', N'[-1],', N'N', N'2021-02-26 18:48:28.0000000', N'1339550467939639299', N'2021-02-26 18:53:48.0000000', N'1339550467939639299')
GO


-- ----------------------------
-- Table structure for sys_dict_type
-- ----------------------------
IF EXISTS (SELECT * FROM sys.all_objects WHERE object_id = OBJECT_ID(N'[dbo].[sys_dict_type]') AND type IN ('U'))
	DROP TABLE [dbo].[sys_dict_type]
GO

CREATE TABLE [dbo].[sys_dict_type] (
  [dict_type_id] bigint  NOT NULL,
  [dict_type_class] int  NULL,
  [dict_type_bus_code] nvarchar(255) COLLATE Chinese_PRC_CI_AS  NULL,
  [dict_type_code] nvarchar(255) COLLATE Chinese_PRC_CI_AS  NULL,
  [dict_type_name] nvarchar(255) COLLATE Chinese_PRC_CI_AS  NULL,
  [dict_type_name_pinyin] nvarchar(255) COLLATE Chinese_PRC_CI_AS  NULL,
  [dict_type_desc] nvarchar(255) COLLATE Chinese_PRC_CI_AS  NULL,
  [status_flag] tinyint  NULL,
  [dict_type_sort] decimal(10,2)  NULL,
  [del_flag] nchar(1) COLLATE Chinese_PRC_CI_AS  NOT NULL,
  [create_time] datetime2(7)  NULL,
  [create_user] bigint  NULL,
  [update_time] datetime2(7)  NULL,
  [update_user] bigint  NULL
)
GO

ALTER TABLE [dbo].[sys_dict_type] SET (LOCK_ESCALATION = TABLE)
GO

EXEC sp_addextendedproperty
'MS_Description', N'字典类型id',
'SCHEMA', N'dbo',
'TABLE', N'sys_dict_type',
'COLUMN', N'dict_type_id'
GO

EXEC sp_addextendedproperty
'MS_Description', N'字典类型： 1-业务类型，2-系统类型，参考 DictTypeClassEnum',
'SCHEMA', N'dbo',
'TABLE', N'sys_dict_type',
'COLUMN', N'dict_type_class'
GO

EXEC sp_addextendedproperty
'MS_Description', N'字典类型业务编码',
'SCHEMA', N'dbo',
'TABLE', N'sys_dict_type',
'COLUMN', N'dict_type_bus_code'
GO

EXEC sp_addextendedproperty
'MS_Description', N'字典类型编码',
'SCHEMA', N'dbo',
'TABLE', N'sys_dict_type',
'COLUMN', N'dict_type_code'
GO

EXEC sp_addextendedproperty
'MS_Description', N'字典类型名称',
'SCHEMA', N'dbo',
'TABLE', N'sys_dict_type',
'COLUMN', N'dict_type_name'
GO

EXEC sp_addextendedproperty
'MS_Description', N'字典类型名称首字母拼音',
'SCHEMA', N'dbo',
'TABLE', N'sys_dict_type',
'COLUMN', N'dict_type_name_pinyin'
GO

EXEC sp_addextendedproperty
'MS_Description', N'字典类型描述',
'SCHEMA', N'dbo',
'TABLE', N'sys_dict_type',
'COLUMN', N'dict_type_desc'
GO

EXEC sp_addextendedproperty
'MS_Description', N'字典类型的状态：1-启用，2-禁用，参考 StatusEnum',
'SCHEMA', N'dbo',
'TABLE', N'sys_dict_type',
'COLUMN', N'status_flag'
GO

EXEC sp_addextendedproperty
'MS_Description', N'排序，带小数点',
'SCHEMA', N'dbo',
'TABLE', N'sys_dict_type',
'COLUMN', N'dict_type_sort'
GO

EXEC sp_addextendedproperty
'MS_Description', N'是否删除：Y-被删除，N-未删除',
'SCHEMA', N'dbo',
'TABLE', N'sys_dict_type',
'COLUMN', N'del_flag'
GO

EXEC sp_addextendedproperty
'MS_Description', N'创建时间',
'SCHEMA', N'dbo',
'TABLE', N'sys_dict_type',
'COLUMN', N'create_time'
GO

EXEC sp_addextendedproperty
'MS_Description', N'创建用户id',
'SCHEMA', N'dbo',
'TABLE', N'sys_dict_type',
'COLUMN', N'create_user'
GO

EXEC sp_addextendedproperty
'MS_Description', N'修改时间',
'SCHEMA', N'dbo',
'TABLE', N'sys_dict_type',
'COLUMN', N'update_time'
GO

EXEC sp_addextendedproperty
'MS_Description', N'修改用户id',
'SCHEMA', N'dbo',
'TABLE', N'sys_dict_type',
'COLUMN', N'update_user'
GO

EXEC sp_addextendedproperty
'MS_Description', N'字典类型',
'SCHEMA', N'dbo',
'TABLE', N'sys_dict_type'
GO


-- ----------------------------
-- Records of sys_dict_type
-- ----------------------------
INSERT INTO [dbo].[sys_dict_type]  VALUES (N'1348235720908619811', N'1', N'base', N'sex', N'性别', N'xb', NULL, N'1', N'1.00', N'N', N'2021-01-14 14:47:32.0000000', NULL, NULL, NULL)
GO

INSERT INTO [dbo].[sys_dict_type]  VALUES (N'1348235720908619812', N'2', N'system', N'user_status', N'用户状态', N'yhzt', NULL, N'1', N'2.00', N'N', N'2021-01-14 14:47:32.0000000', NULL, NULL, NULL)
GO

INSERT INTO [dbo].[sys_dict_type]  VALUES (N'1350457656690618370', N'1', N'notice', N'priority_level', N'优先级', N'yxj', N'', N'1', N'5.00', N'N', N'2021-01-16 22:59:30.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_dict_type]  VALUES (N'1353547215422132226', N'2', N'', N'config_group', N'系统配置分组', N'xtpzfz', N'系统配置分组', N'1', N'6.00', N'N', N'2021-01-25 11:36:19.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_dict_type]  VALUES (N'1353997993299480577', N'2', N'', N'languages', N'语种', N'yz', N'i18n 多语言', N'1', N'7.00', N'N', N'2021-01-26 17:27:32.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_dict_type]  VALUES (N'1354040335406587906', N'2', N'', N'role_type', N'角色类型', N'jslx', N'', N'1', N'8.00', N'N', N'2021-01-26 20:15:47.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_dict_type]  VALUES (N'1365251549365317633', N'1', NULL, N'yn', N'yn', N'yn', NULL, N'1', N'7.00', N'N', N'2021-02-26 18:45:09.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_dict_type]  VALUES (N'1365252142779641858', N'1', NULL, N'jdbc_type', N'jdbc_type', N'jdbc_type', NULL, N'1', N'8.00', N'N', N'2021-02-26 18:47:31.0000000', N'1339550467939639299', NULL, NULL)
GO


-- ----------------------------
-- Table structure for sys_file_info
-- ----------------------------
IF EXISTS (SELECT * FROM sys.all_objects WHERE object_id = OBJECT_ID(N'[dbo].[sys_file_info]') AND type IN ('U'))
	DROP TABLE [dbo].[sys_file_info]
GO

CREATE TABLE [dbo].[sys_file_info] (
  [file_id] bigint  NOT NULL,
  [file_code] bigint  NOT NULL,
  [file_version] int  NOT NULL,
  [file_status] nchar(1) COLLATE Chinese_PRC_CI_AS  NOT NULL,
  [file_location] tinyint  NOT NULL,
  [file_bucket] nvarchar(255) COLLATE Chinese_PRC_CI_AS  NOT NULL,
  [file_origin_name] nvarchar(255) COLLATE Chinese_PRC_CI_AS  NOT NULL,
  [file_suffix] nvarchar(255) COLLATE Chinese_PRC_CI_AS  NULL,
  [file_size_kb] bigint  NULL,
  [file_size_info] nvarchar(255) COLLATE Chinese_PRC_CI_AS  NULL,
  [file_object_name] nvarchar(255) COLLATE Chinese_PRC_CI_AS  NULL,
  [file_path] nvarchar(255) COLLATE Chinese_PRC_CI_AS  NULL,
  [secret_flag] nchar(1) COLLATE Chinese_PRC_CI_AS  NULL,
  [del_flag] nchar(1) COLLATE Chinese_PRC_CI_AS  NOT NULL,
  [create_time] datetime2(7)  NULL,
  [create_user] bigint  NULL,
  [update_time] datetime2(7)  NULL,
  [update_user] bigint  NULL
)
GO

ALTER TABLE [dbo].[sys_file_info] SET (LOCK_ESCALATION = TABLE)
GO

EXEC sp_addextendedproperty
'MS_Description', N'文件主键id',
'SCHEMA', N'dbo',
'TABLE', N'sys_file_info',
'COLUMN', N'file_id'
GO

EXEC sp_addextendedproperty
'MS_Description', N'文件编码，本号升级的依据，解决一个文件多个版本问题，多次上传文件编码不变',
'SCHEMA', N'dbo',
'TABLE', N'sys_file_info',
'COLUMN', N'file_code'
GO

EXEC sp_addextendedproperty
'MS_Description', N'文件版本，从1开始',
'SCHEMA', N'dbo',
'TABLE', N'sys_file_info',
'COLUMN', N'file_version'
GO

EXEC sp_addextendedproperty
'MS_Description', N'当前状态：0-历史版,1-最新版',
'SCHEMA', N'dbo',
'TABLE', N'sys_file_info',
'COLUMN', N'file_status'
GO

EXEC sp_addextendedproperty
'MS_Description', N'文件存储位置：1-阿里云，2-腾讯云，3-minio，4-本地',
'SCHEMA', N'dbo',
'TABLE', N'sys_file_info',
'COLUMN', N'file_location'
GO

EXEC sp_addextendedproperty
'MS_Description', N'文件仓库（文件夹）',
'SCHEMA', N'dbo',
'TABLE', N'sys_file_info',
'COLUMN', N'file_bucket'
GO

EXEC sp_addextendedproperty
'MS_Description', N'文件名称（上传时候的文件全名）',
'SCHEMA', N'dbo',
'TABLE', N'sys_file_info',
'COLUMN', N'file_origin_name'
GO

EXEC sp_addextendedproperty
'MS_Description', N'文件后缀，例如.txt',
'SCHEMA', N'dbo',
'TABLE', N'sys_file_info',
'COLUMN', N'file_suffix'
GO

EXEC sp_addextendedproperty
'MS_Description', N'文件大小kb为单位',
'SCHEMA', N'dbo',
'TABLE', N'sys_file_info',
'COLUMN', N'file_size_kb'
GO

EXEC sp_addextendedproperty
'MS_Description', N'文件大小信息，计算后的',
'SCHEMA', N'dbo',
'TABLE', N'sys_file_info',
'COLUMN', N'file_size_info'
GO

EXEC sp_addextendedproperty
'MS_Description', N'存储到bucket中的名称，主键id+.后缀',
'SCHEMA', N'dbo',
'TABLE', N'sys_file_info',
'COLUMN', N'file_object_name'
GO

EXEC sp_addextendedproperty
'MS_Description', N'存储路径',
'SCHEMA', N'dbo',
'TABLE', N'sys_file_info',
'COLUMN', N'file_path'
GO

EXEC sp_addextendedproperty
'MS_Description', N'是否为机密文件，Y-是机密，N-不是机密',
'SCHEMA', N'dbo',
'TABLE', N'sys_file_info',
'COLUMN', N'secret_flag'
GO

EXEC sp_addextendedproperty
'MS_Description', N'是否删除：Y-被删除，N-未删除',
'SCHEMA', N'dbo',
'TABLE', N'sys_file_info',
'COLUMN', N'del_flag'
GO

EXEC sp_addextendedproperty
'MS_Description', N'创建时间',
'SCHEMA', N'dbo',
'TABLE', N'sys_file_info',
'COLUMN', N'create_time'
GO

EXEC sp_addextendedproperty
'MS_Description', N'创建人',
'SCHEMA', N'dbo',
'TABLE', N'sys_file_info',
'COLUMN', N'create_user'
GO

EXEC sp_addextendedproperty
'MS_Description', N'修改时间',
'SCHEMA', N'dbo',
'TABLE', N'sys_file_info',
'COLUMN', N'update_time'
GO

EXEC sp_addextendedproperty
'MS_Description', N'修改人',
'SCHEMA', N'dbo',
'TABLE', N'sys_file_info',
'COLUMN', N'update_user'
GO

EXEC sp_addextendedproperty
'MS_Description', N'文件信息',
'SCHEMA', N'dbo',
'TABLE', N'sys_file_info'
GO


-- ----------------------------
-- Records of sys_file_info
-- ----------------------------
INSERT INTO [dbo].[sys_file_info]  VALUES (N'10000', N'-1', N'1', N'1', N'4', N'defaultBucket', N'defaultAvatar.png', N'.png', N'12', N'11.56 kB', N'10000.png', NULL, N'Y', N'N', N'2020-12-29 20:07:14.0000000', NULL, NULL, NULL)
GO


-- ----------------------------
-- Table structure for sys_log
-- ----------------------------
IF EXISTS (SELECT * FROM sys.all_objects WHERE object_id = OBJECT_ID(N'[dbo].[sys_log]') AND type IN ('U'))
	DROP TABLE [dbo].[sys_log]
GO

CREATE TABLE [dbo].[sys_log] (
  [log_id] bigint  NOT NULL,
  [log_name] nvarchar(255) COLLATE Chinese_PRC_CI_AS  NULL,
  [log_content] nvarchar(255) COLLATE Chinese_PRC_CI_AS  NULL,
  [app_name] nvarchar(255) COLLATE Chinese_PRC_CI_AS  NULL,
  [request_url] nvarchar(255) COLLATE Chinese_PRC_CI_AS  NULL,
  [request_params] nvarchar(max) COLLATE Chinese_PRC_CI_AS  NULL,
  [request_result] nvarchar(max) COLLATE Chinese_PRC_CI_AS  NULL,
  [server_ip] nvarchar(255) COLLATE Chinese_PRC_CI_AS  NULL,
  [client_ip] nvarchar(255) COLLATE Chinese_PRC_CI_AS  NULL,
  [user_id] bigint  NULL,
  [http_method] nvarchar(255) COLLATE Chinese_PRC_CI_AS  NULL,
  [client_browser] nvarchar(255) COLLATE Chinese_PRC_CI_AS  NULL,
  [client_os] nvarchar(255) COLLATE Chinese_PRC_CI_AS  NULL,
  [create_time] datetime2(7)  NULL,
  [create_user] bigint  NULL,
  [update_time] datetime2(7)  NULL,
  [update_user] bigint  NULL
)
GO

ALTER TABLE [dbo].[sys_log] SET (LOCK_ESCALATION = TABLE)
GO

EXEC sp_addextendedproperty
'MS_Description', N'主键',
'SCHEMA', N'dbo',
'TABLE', N'sys_log',
'COLUMN', N'log_id'
GO

EXEC sp_addextendedproperty
'MS_Description', N'日志的名称，一般为业务名称',
'SCHEMA', N'dbo',
'TABLE', N'sys_log',
'COLUMN', N'log_name'
GO

EXEC sp_addextendedproperty
'MS_Description', N'日志记录的内容',
'SCHEMA', N'dbo',
'TABLE', N'sys_log',
'COLUMN', N'log_content'
GO

EXEC sp_addextendedproperty
'MS_Description', N'服务名称，一般为spring.application.name',
'SCHEMA', N'dbo',
'TABLE', N'sys_log',
'COLUMN', N'app_name'
GO

EXEC sp_addextendedproperty
'MS_Description', N'当前用户请求的url',
'SCHEMA', N'dbo',
'TABLE', N'sys_log',
'COLUMN', N'request_url'
GO

EXEC sp_addextendedproperty
'MS_Description', N'http或方法的请求参数体',
'SCHEMA', N'dbo',
'TABLE', N'sys_log',
'COLUMN', N'request_params'
GO

EXEC sp_addextendedproperty
'MS_Description', N'http或方法的请求结果',
'SCHEMA', N'dbo',
'TABLE', N'sys_log',
'COLUMN', N'request_result'
GO

EXEC sp_addextendedproperty
'MS_Description', N'当前服务器的ip',
'SCHEMA', N'dbo',
'TABLE', N'sys_log',
'COLUMN', N'server_ip'
GO

EXEC sp_addextendedproperty
'MS_Description', N'客户端的ip',
'SCHEMA', N'dbo',
'TABLE', N'sys_log',
'COLUMN', N'client_ip'
GO

EXEC sp_addextendedproperty
'MS_Description', N'用户id',
'SCHEMA', N'dbo',
'TABLE', N'sys_log',
'COLUMN', N'user_id'
GO

EXEC sp_addextendedproperty
'MS_Description', N'请求http方法',
'SCHEMA', N'dbo',
'TABLE', N'sys_log',
'COLUMN', N'http_method'
GO

EXEC sp_addextendedproperty
'MS_Description', N'客户浏览器标识',
'SCHEMA', N'dbo',
'TABLE', N'sys_log',
'COLUMN', N'client_browser'
GO

EXEC sp_addextendedproperty
'MS_Description', N'客户操作系统',
'SCHEMA', N'dbo',
'TABLE', N'sys_log',
'COLUMN', N'client_os'
GO

EXEC sp_addextendedproperty
'MS_Description', N'创建时间',
'SCHEMA', N'dbo',
'TABLE', N'sys_log',
'COLUMN', N'create_time'
GO

EXEC sp_addextendedproperty
'MS_Description', N'创建人',
'SCHEMA', N'dbo',
'TABLE', N'sys_log',
'COLUMN', N'create_user'
GO

EXEC sp_addextendedproperty
'MS_Description', N'修改时间',
'SCHEMA', N'dbo',
'TABLE', N'sys_log',
'COLUMN', N'update_time'
GO

EXEC sp_addextendedproperty
'MS_Description', N'修改人',
'SCHEMA', N'dbo',
'TABLE', N'sys_log',
'COLUMN', N'update_user'
GO

EXEC sp_addextendedproperty
'MS_Description', N'日志记录',
'SCHEMA', N'dbo',
'TABLE', N'sys_log'
GO


-- ----------------------------
-- Table structure for sys_login_log
-- ----------------------------
IF EXISTS (SELECT * FROM sys.all_objects WHERE object_id = OBJECT_ID(N'[dbo].[sys_login_log]') AND type IN ('U'))
	DROP TABLE [dbo].[sys_login_log]
GO

CREATE TABLE [dbo].[sys_login_log] (
  [llg_id] bigint  NOT NULL,
  [llg_name] nvarchar(255) COLLATE Chinese_PRC_CI_AS  NULL,
  [llg_succeed] nvarchar(255) COLLATE Chinese_PRC_CI_AS  NULL,
  [llg_message] nvarchar(max) COLLATE Chinese_PRC_CI_AS  NULL,
  [llg_ip_address] nvarchar(255) COLLATE Chinese_PRC_CI_AS  NULL,
  [user_id] bigint  NULL,
  [create_time] datetime2(7)  NULL
)
GO

ALTER TABLE [dbo].[sys_login_log] SET (LOCK_ESCALATION = TABLE)
GO

EXEC sp_addextendedproperty
'MS_Description', N'主键',
'SCHEMA', N'dbo',
'TABLE', N'sys_login_log',
'COLUMN', N'llg_id'
GO

EXEC sp_addextendedproperty
'MS_Description', N'日志名称',
'SCHEMA', N'dbo',
'TABLE', N'sys_login_log',
'COLUMN', N'llg_name'
GO

EXEC sp_addextendedproperty
'MS_Description', N'是否执行成功',
'SCHEMA', N'dbo',
'TABLE', N'sys_login_log',
'COLUMN', N'llg_succeed'
GO

EXEC sp_addextendedproperty
'MS_Description', N'具体消息',
'SCHEMA', N'dbo',
'TABLE', N'sys_login_log',
'COLUMN', N'llg_message'
GO

EXEC sp_addextendedproperty
'MS_Description', N'登录ip',
'SCHEMA', N'dbo',
'TABLE', N'sys_login_log',
'COLUMN', N'llg_ip_address'
GO

EXEC sp_addextendedproperty
'MS_Description', N'用户id',
'SCHEMA', N'dbo',
'TABLE', N'sys_login_log',
'COLUMN', N'user_id'
GO

EXEC sp_addextendedproperty
'MS_Description', N'创建时间',
'SCHEMA', N'dbo',
'TABLE', N'sys_login_log',
'COLUMN', N'create_time'
GO

EXEC sp_addextendedproperty
'MS_Description', N'登录记录',
'SCHEMA', N'dbo',
'TABLE', N'sys_login_log'
GO


-- ----------------------------
-- Table structure for sys_menu
-- ----------------------------
IF EXISTS (SELECT * FROM sys.all_objects WHERE object_id = OBJECT_ID(N'[dbo].[sys_menu]') AND type IN ('U'))
	DROP TABLE [dbo].[sys_menu]
GO

CREATE TABLE [dbo].[sys_menu] (
  [menu_id] bigint  NOT NULL,
  [menu_parent_id] bigint  NOT NULL,
  [menu_pids] nvarchar(1000) COLLATE Chinese_PRC_CI_AS  NOT NULL,
  [menu_name] nvarchar(100) COLLATE Chinese_PRC_CI_AS  NOT NULL,
  [menu_code] nvarchar(50) COLLATE Chinese_PRC_CI_AS  NOT NULL,
  [app_code] nvarchar(50) COLLATE Chinese_PRC_CI_AS  NOT NULL,
  [visible] nchar(1) COLLATE Chinese_PRC_CI_AS  NOT NULL,
  [menu_sort] decimal(10,2)  NOT NULL,
  [status_flag] tinyint  NOT NULL,
  [remark] nvarchar(255) COLLATE Chinese_PRC_CI_AS  NULL,
  [layui_path] nvarchar(255) COLLATE Chinese_PRC_CI_AS  NULL,
  [layui_icon] nvarchar(255) COLLATE Chinese_PRC_CI_AS  NULL,
  [antdv_router] nvarchar(255) COLLATE Chinese_PRC_CI_AS  NULL,
  [antdv_icon] nvarchar(255) COLLATE Chinese_PRC_CI_AS  NULL,
  [antdv_component] nvarchar(255) COLLATE Chinese_PRC_CI_AS  NULL,
  [antdv_link_open_type] tinyint  NULL,
  [antdv_link_url] nvarchar(255) COLLATE Chinese_PRC_CI_AS  NULL,
  [antdv_uid_url] nvarchar(255) COLLATE Chinese_PRC_CI_AS  NULL,
  [del_flag] nchar(1) COLLATE Chinese_PRC_CI_AS  NOT NULL,
  [create_time] datetime2(7)  NULL,
  [create_user] bigint  NULL,
  [update_time] datetime2(7)  NULL,
  [update_user] bigint  NULL
)
GO

ALTER TABLE [dbo].[sys_menu] SET (LOCK_ESCALATION = TABLE)
GO

EXEC sp_addextendedproperty
'MS_Description', N'主键',
'SCHEMA', N'dbo',
'TABLE', N'sys_menu',
'COLUMN', N'menu_id'
GO

EXEC sp_addextendedproperty
'MS_Description', N'父id，顶级节点的父id是-1',
'SCHEMA', N'dbo',
'TABLE', N'sys_menu',
'COLUMN', N'menu_parent_id'
GO

EXEC sp_addextendedproperty
'MS_Description', N'父id集合，中括号包住，逗号分隔',
'SCHEMA', N'dbo',
'TABLE', N'sys_menu',
'COLUMN', N'menu_pids'
GO

EXEC sp_addextendedproperty
'MS_Description', N'菜单的名称',
'SCHEMA', N'dbo',
'TABLE', N'sys_menu',
'COLUMN', N'menu_name'
GO

EXEC sp_addextendedproperty
'MS_Description', N'菜单的编码',
'SCHEMA', N'dbo',
'TABLE', N'sys_menu',
'COLUMN', N'menu_code'
GO

EXEC sp_addextendedproperty
'MS_Description', N'应用编码',
'SCHEMA', N'dbo',
'TABLE', N'sys_menu',
'COLUMN', N'app_code'
GO

EXEC sp_addextendedproperty
'MS_Description', N'是否可见：Y-是，N-否',
'SCHEMA', N'dbo',
'TABLE', N'sys_menu',
'COLUMN', N'visible'
GO

EXEC sp_addextendedproperty
'MS_Description', N'排序',
'SCHEMA', N'dbo',
'TABLE', N'sys_menu',
'COLUMN', N'menu_sort'
GO

EXEC sp_addextendedproperty
'MS_Description', N'状态：1-启用，2-禁用',
'SCHEMA', N'dbo',
'TABLE', N'sys_menu',
'COLUMN', N'status_flag'
GO

EXEC sp_addextendedproperty
'MS_Description', N'备注',
'SCHEMA', N'dbo',
'TABLE', N'sys_menu',
'COLUMN', N'remark'
GO

EXEC sp_addextendedproperty
'MS_Description', N'菜单的路径，适用于layui-beetl版本',
'SCHEMA', N'dbo',
'TABLE', N'sys_menu',
'COLUMN', N'layui_path'
GO

EXEC sp_addextendedproperty
'MS_Description', N'菜单的图标，适用于layui-beetl版本',
'SCHEMA', N'dbo',
'TABLE', N'sys_menu',
'COLUMN', N'layui_icon'
GO

EXEC sp_addextendedproperty
'MS_Description', N'路由地址，浏览器显示的URL，例如/menu，适用于antdvue版本',
'SCHEMA', N'dbo',
'TABLE', N'sys_menu',
'COLUMN', N'antdv_router'
GO

EXEC sp_addextendedproperty
'MS_Description', N'图标，适用于antdvue版本',
'SCHEMA', N'dbo',
'TABLE', N'sys_menu',
'COLUMN', N'antdv_icon'
GO

EXEC sp_addextendedproperty
'MS_Description', N'前端组件名，适用于antdvue版本',
'SCHEMA', N'dbo',
'TABLE', N'sys_menu',
'COLUMN', N'antdv_component'
GO

EXEC sp_addextendedproperty
'MS_Description', N'外部链接打开方式：1-内置打开外链，2-新页面外链，适用于antdvue版本',
'SCHEMA', N'dbo',
'TABLE', N'sys_menu',
'COLUMN', N'antdv_link_open_type'
GO

EXEC sp_addextendedproperty
'MS_Description', N'外部链接地址，适用于antdvue版本',
'SCHEMA', N'dbo',
'TABLE', N'sys_menu',
'COLUMN', N'antdv_link_url'
GO

EXEC sp_addextendedproperty
'MS_Description', N'用于非菜单显示页面的重定向url设置',
'SCHEMA', N'dbo',
'TABLE', N'sys_menu',
'COLUMN', N'antdv_uid_url'
GO

EXEC sp_addextendedproperty
'MS_Description', N'是否删除：Y-被删除，N-未删除',
'SCHEMA', N'dbo',
'TABLE', N'sys_menu',
'COLUMN', N'del_flag'
GO

EXEC sp_addextendedproperty
'MS_Description', N'创建时间',
'SCHEMA', N'dbo',
'TABLE', N'sys_menu',
'COLUMN', N'create_time'
GO

EXEC sp_addextendedproperty
'MS_Description', N'创建人',
'SCHEMA', N'dbo',
'TABLE', N'sys_menu',
'COLUMN', N'create_user'
GO

EXEC sp_addextendedproperty
'MS_Description', N'修改时间',
'SCHEMA', N'dbo',
'TABLE', N'sys_menu',
'COLUMN', N'update_time'
GO

EXEC sp_addextendedproperty
'MS_Description', N'修改人',
'SCHEMA', N'dbo',
'TABLE', N'sys_menu',
'COLUMN', N'update_user'
GO

EXEC sp_addextendedproperty
'MS_Description', N'系统菜单',
'SCHEMA', N'dbo',
'TABLE', N'sys_menu'
GO


-- ----------------------------
-- Records of sys_menu
-- ----------------------------
INSERT INTO [dbo].[sys_menu]  VALUES (N'1339550467939639301', N'-1', N'[-1],', N'主控面板', N'blackboard', N'system', N'Y', N'10.00', N'1', NULL, N'', N'layui-icon-theme', N'/dashboard', N'home-outlined', NULL, NULL, NULL, NULL, N'N', N'2020-12-29 19:51:14.0000000', NULL, N'2021-01-08 20:52:34.0000000', N'1339550467939639299')
GO

INSERT INTO [dbo].[sys_menu]  VALUES (N'1339550467939639302', N'1339550467939639301', N'[-1],[1339550467939639301],', N'工作台', N'board_platform', N'system', N'Y', N'10.10', N'1', NULL, N'/view/dashboard/workplace', N'layui-icon-rate-solid', N'/dashboard/workplace', N'desktop-outlined', N'/dashboard/workplace', NULL, NULL, NULL, N'N', N'2020-12-29 19:51:14.0000000', N'1339550467939639299', N'2021-01-08 20:52:34.0000000', N'1339550467939639299')
GO

INSERT INTO [dbo].[sys_menu]  VALUES (N'1339550467939639303', N'1339550467939639301', N'[-1],[1339550467939639301],', N'分析页', N'board_analyse', N'system', N'Y', N'10.20', N'1', NULL, N'/view/dashboard/analysis', NULL, N'/dashboard/analysis', N'bar-chart-outlined', N'/dashboard/analysis', NULL, NULL, NULL, N'N', N'2020-12-29 19:51:14.0000000', NULL, N'2021-01-08 20:52:34.0000000', N'1339550467939639299')
GO

INSERT INTO [dbo].[sys_menu]  VALUES (N'1339550467939639304', N'-1', N'[-1],', N'用户权限', N'user_role', N'system', N'Y', N'20.00', N'1', NULL, N'#', N'layui-icon-template-1', N'/orginfo', N'setting-outlined', NULL, NULL, NULL, NULL, N'N', N'2020-12-29 19:51:14.0000000', NULL, N'2021-02-19 22:17:55.0000000', N'1339550467939639299')
GO

INSERT INTO [dbo].[sys_menu]  VALUES (N'1339550467939639305', N'1339550467939639304', N'[-1],[1339550467939639304],', N'用户管理', N'org_user', N'system', N'Y', N'20.10', N'1', NULL, N'/view/user', NULL, N'/orginfo/user', N'team-outlined', N'/orginfo/user/user', NULL, NULL, NULL, N'N', N'2020-12-29 19:51:14.0000000', NULL, NULL, NULL)
GO

INSERT INTO [dbo].[sys_menu]  VALUES (N'1339550467939639307', N'1339550467939639304', N'[-1],[1339550467939639304],', N'职位管理', N'org_position', N'system', N'Y', N'20.20', N'1', NULL, N'/view/position', N'', N'/orginfo/position', N'SolutionOutlined', N'/orginfo/position/position', NULL, NULL, NULL, N'N', N'2020-12-29 19:51:14.0000000', NULL, N'2021-02-19 22:27:51.0000000', N'1339550467939639299')
GO

INSERT INTO [dbo].[sys_menu]  VALUES (N'1339550467939639309', N'1339550467939639304', N'[-1],[1339550467939639304],', N'应用管理', N'auth_app', N'system', N'Y', N'20.30', N'1', NULL, N'/view/app', N'', N'/orginfo/app', N'AppstoreOutlined', N'/orginfo/app/app', NULL, NULL, NULL, N'N', N'2020-12-29 19:51:14.0000000', NULL, N'2021-02-19 22:28:13.0000000', N'1339550467939639299')
GO

INSERT INTO [dbo].[sys_menu]  VALUES (N'1339550467939639310', N'1339550467939639304', N'[-1],[1339550467939639304],', N'菜单管理', N'auth_menu', N'system', N'Y', N'20.50', N'1', NULL, N'/view/menu', N'', N'/orginfo/menu', N'bars-outlined', N'/orginfo/menu/menu', NULL, NULL, NULL, N'N', N'2020-12-29 19:51:14.0000000', NULL, N'2021-02-19 22:29:05.0000000', N'1339550467939639299')
GO

INSERT INTO [dbo].[sys_menu]  VALUES (N'1339550467939639311', N'1339550467939639304', N'[-1],[1339550467939639304],', N'角色管理', N'auth_role', N'system', N'Y', N'20.40', N'1', NULL, N'/view/role', N'', N'/orginfo/role', N'idcard-outlined', N'/orginfo/role/role', NULL, NULL, NULL, N'N', N'2020-12-29 19:51:14.0000000', NULL, N'2021-02-19 22:28:36.0000000', N'1339550467939639299')
GO

INSERT INTO [dbo].[sys_menu]  VALUES (N'1339550467939639312', N'1339550467939639304', N'[-1],[1339550467939639304],', N'资源管理', N'auth_resource', N'system', N'Y', N'20.60', N'1', NULL, N'/view/resource', N'', N'/orginfo/resource', N'CompressOutlined', N'/orginfo/resource/resource', NULL, NULL, NULL, N'N', N'2020-12-29 19:51:14.0000000', NULL, N'2021-02-19 22:29:13.0000000', N'1339550467939639299')
GO

INSERT INTO [dbo].[sys_menu]  VALUES (N'1339550467939639313', N'-1', N'[-1],', N'基础数据', N'base', N'system', N'Y', N'40.00', N'1', NULL, N'', N'layui-icon-component', N'/basedata', N'DatabaseOutlined', NULL, NULL, NULL, NULL, N'N', N'2020-12-29 19:51:14.0000000', NULL, N'2021-01-08 16:47:41.0000000', N'1339550467939639299')
GO

INSERT INTO [dbo].[sys_menu]  VALUES (N'1339550467939639314', N'1339550467939639313', N'[-1],[1339550467939639313],', N'系统配置', N'base_sysconfig', N'system', N'Y', N'40.10', N'1', NULL, N'/view/config', NULL, N'/basedata/sysconfig', N'RadarChartOutlined', N'/basedata/sysconfig/sysconfig', NULL, NULL, NULL, N'N', N'2020-12-29 19:51:14.0000000', NULL, NULL, NULL)
GO

INSERT INTO [dbo].[sys_menu]  VALUES (N'1339550467939639315', N'1339550467939639313', N'[-1],[1339550467939639313],', N'字典管理', N'base_dict', N'system', N'Y', N'40.20', N'1', NULL, N'/view/dictType', NULL, N'/basedata/dict', N'ContainerOutlined', N'/basedata/dict/dict', NULL, NULL, NULL, N'N', N'2020-12-29 19:51:14.0000000', NULL, NULL, NULL)
GO

INSERT INTO [dbo].[sys_menu]  VALUES (N'1339550467939639316', N'1339550467939639313', N'[-1],[1339550467939639313],', N'接口文档', N'base_apis', N'system', N'Y', N'40.30', N'1', NULL, N'/view/api', NULL, N'/basedata/api', N'ApiOutlined', N'/basedata/api/api', NULL, NULL, NULL, N'N', N'2020-12-29 19:51:14.0000000', NULL, NULL, NULL)
GO

INSERT INTO [dbo].[sys_menu]  VALUES (N'1339550467939639317', N'-1', N'[-1],', N'系统功能', N'sys', N'system', N'Y', N'50.00', N'1', NULL, N'', N'layui-icon-set', N'/operation', N'ApartmentOutlined', NULL, NULL, NULL, NULL, N'N', N'2020-12-29 19:51:14.0000000', NULL, N'2021-01-08 16:47:49.0000000', N'1339550467939639299')
GO

INSERT INTO [dbo].[sys_menu]  VALUES (N'1339550467939639318', N'1339550467939639317', N'[-1],[1339550467939639317],', N'文件管理', N'sys_file', N'system', N'Y', N'50.10', N'1', NULL, N'/view/file', NULL, N'/operation/file', N'FileOutlined', N'/operation/file/file', NULL, NULL, NULL, N'N', N'2020-12-29 19:51:14.0000000', NULL, NULL, NULL)
GO

INSERT INTO [dbo].[sys_menu]  VALUES (N'1339550467939639319', N'1339550467939639317', N'[-1],[1339550467939639317],', N'操作日志', N'operate_log', N'system', N'Y', N'50.20', N'1', NULL, N'/view/log', NULL, N'/operation/operatelog', N'HistoryOutlined', N'/operation/operatelog/operatelog', NULL, NULL, NULL, N'N', N'2020-12-29 19:51:14.0000000', NULL, NULL, NULL)
GO

INSERT INTO [dbo].[sys_menu]  VALUES (N'1339550467939639320', N'1339550467939639317', N'[-1],[1339550467939639317],', N'在线用户', N'sys_online', N'system', N'Y', N'50.30', N'1', NULL, N'/view/onlineUser', NULL, N'/operation/online', N'SolutionOutlined', N'/operation/online/online', NULL, NULL, NULL, N'N', N'2020-12-29 19:51:14.0000000', NULL, NULL, NULL)
GO

INSERT INTO [dbo].[sys_menu]  VALUES (N'1339550467939639321', N'1339550467939639317', N'[-1],[1339550467939639317],', N'定时任务', N'sys_timer', N'system', N'Y', N'50.40', N'1', NULL, N'/view/sysTimers', NULL, N'/operation/timer', N'CalculatorOutlined', N'/operation/timer/timer', NULL, NULL, NULL, N'N', N'2020-12-29 19:51:14.0000000', NULL, NULL, NULL)
GO

INSERT INTO [dbo].[sys_menu]  VALUES (N'1339550467939639334', N'1339550467939639317', N'[-1],[1339550467939639317],', N'登录日志', N'login_log', N'system', N'Y', N'50.50', N'1', NULL, N'/view/loginLog', NULL, N'/system/loginlog', N'UserSwitchOutlined', N'/operation/loginlog/loginlog', NULL, NULL, NULL, N'N', N'2020-12-29 19:51:14.0000000', NULL, NULL, NULL)
GO

INSERT INTO [dbo].[sys_menu]  VALUES (N'1339550467939639335', N'1339550467939639317', N'[-1],[1339550467939639317],', N'多数据源', N'datasources', N'system', N'Y', N'50.60', N'1', NULL, N'/view/datasource', N'layui-icon-star-fill', N'/operation/datasource', N'ContainerOutlined', N'/operation/datasource/datasource', N'0', NULL, NULL, N'N', N'2021-01-23 21:08:22.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_menu]  VALUES (N'1339550467939639336', N'1339550467939639317', N'[-1],[1339550467939639317],', N'多语言配置', N'languages', N'system', N'Y', N'50.70', N'1', NULL, N'/view/i18n', N'layui-icon-star-fill', N'/operation/language', N'FileWordOutlined', N'/operation/language/language', N'0', NULL, NULL, N'N', N'2021-01-23 21:17:23.0000000', N'1339550467939639299', N'2021-01-25 21:59:08.0000000', N'1339550467939639299')
GO

INSERT INTO [dbo].[sys_menu]  VALUES (N'1339550467939639350', N'-1', N'[-1],', N'通知管理', N'notice', N'system', N'Y', N'60.00', N'1', NULL, N'', N'layui-icon-tips', N'/notice', N'BellOutlined', NULL, NULL, NULL, NULL, N'N', N'2020-12-29 19:51:14.0000000', NULL, N'2021-01-08 16:47:56.0000000', N'1339550467939639299')
GO

INSERT INTO [dbo].[sys_menu]  VALUES (N'1339550467939639351', N'1339550467939639350', N'[-1],[1339550467939639350],', N'通知发布', N'notice_update', N'system', N'Y', N'60.10', N'1', NULL, N'/view/notice', NULL, N'/notice/publish', N'NotificationOutlined', N'/notice/publish/publish', NULL, NULL, NULL, N'N', N'2020-12-29 19:51:14.0000000', NULL, NULL, NULL)
GO

INSERT INTO [dbo].[sys_menu]  VALUES (N'1339550467939639352', N'1339550467939639350', N'[-1],[1339550467939639350],', N'我的消息', N'notice_find', N'system', N'Y', N'60.20', N'1', NULL, N'/view/message_list', NULL, N'/notice/mynotice', N'MessageOutlined', N'/notice/mynotice/mynotice', NULL, NULL, NULL, N'N', N'2020-12-29 19:51:14.0000000', NULL, NULL, NULL)
GO

INSERT INTO [dbo].[sys_menu]  VALUES (N'1339550467939639360', N'-1', N'[-1],', N'监控管理', N'monitor', N'system', N'Y', N'70.00', N'1', NULL, N'', N'layui-icon-console', N'/monitor', N'DashboardOutlined', NULL, NULL, NULL, NULL, N'N', N'2020-12-29 19:51:14.0000000', NULL, N'2021-01-08 16:48:52.0000000', N'1339550467939639299')
GO

INSERT INTO [dbo].[sys_menu]  VALUES (N'1339550467939639361', N'1339550467939639360', N'[-1],[1339550467939639360],', N'SQL监控', N'monitor_druid', N'system', N'Y', N'70.10', N'1', NULL, N'/view/monitor/druid', NULL, N'/monitor/druid', N'DesktopOutlined', N'/monitor/druid', NULL, NULL, NULL, N'N', N'2020-12-29 19:51:14.0000000', NULL, NULL, NULL)
GO

INSERT INTO [dbo].[sys_menu]  VALUES (N'1339550467939639362', N'1339550467939639360', N'[-1],[1339550467939639360],', N'服务器信息', N'monitor_server', N'system', N'Y', N'70.50', N'1', NULL, N'/view/monitor/systemInfo', NULL, N'/monitor/server', N'DesktopOutlined', N'/monitor/server', NULL, NULL, NULL, N'N', N'2020-12-29 19:51:14.0000000', NULL, NULL, NULL)
GO

INSERT INTO [dbo].[sys_menu]  VALUES (N'1339550467939639390', N'-1', N'[-1],', N'个人信息', N'personal_info', N'system', N'N', N'80.00', N'1', NULL, N'', NULL, N'/personal/info', N'', N'/personal/info', NULL, NULL, NULL, N'N', N'2020-12-29 19:51:14.0000000', NULL, NULL, NULL)
GO


-- ----------------------------
-- Table structure for sys_menu_button
-- ----------------------------
IF EXISTS (SELECT * FROM sys.all_objects WHERE object_id = OBJECT_ID(N'[dbo].[sys_menu_button]') AND type IN ('U'))
	DROP TABLE [dbo].[sys_menu_button]
GO

CREATE TABLE [dbo].[sys_menu_button] (
  [button_id] bigint  NOT NULL,
  [menu_id] bigint  NOT NULL,
  [button_name] nvarchar(100) COLLATE Chinese_PRC_CI_AS  NOT NULL,
  [button_code] nvarchar(100) COLLATE Chinese_PRC_CI_AS  NOT NULL,
  [del_flag] nchar(1) COLLATE Chinese_PRC_CI_AS  NOT NULL,
  [create_time] datetime2(7)  NULL,
  [create_user] bigint  NULL,
  [update_time] datetime2(7)  NULL,
  [update_user] bigint  NULL
)
GO

ALTER TABLE [dbo].[sys_menu_button] SET (LOCK_ESCALATION = TABLE)
GO

EXEC sp_addextendedproperty
'MS_Description', N'主键',
'SCHEMA', N'dbo',
'TABLE', N'sys_menu_button',
'COLUMN', N'button_id'
GO

EXEC sp_addextendedproperty
'MS_Description', N'菜单id，按钮需要挂在菜单下',
'SCHEMA', N'dbo',
'TABLE', N'sys_menu_button',
'COLUMN', N'menu_id'
GO

EXEC sp_addextendedproperty
'MS_Description', N'按钮的名称',
'SCHEMA', N'dbo',
'TABLE', N'sys_menu_button',
'COLUMN', N'button_name'
GO

EXEC sp_addextendedproperty
'MS_Description', N'按钮的编码',
'SCHEMA', N'dbo',
'TABLE', N'sys_menu_button',
'COLUMN', N'button_code'
GO

EXEC sp_addextendedproperty
'MS_Description', N'是否删除：Y-被删除，N-未删除',
'SCHEMA', N'dbo',
'TABLE', N'sys_menu_button',
'COLUMN', N'del_flag'
GO

EXEC sp_addextendedproperty
'MS_Description', N'创建时间',
'SCHEMA', N'dbo',
'TABLE', N'sys_menu_button',
'COLUMN', N'create_time'
GO

EXEC sp_addextendedproperty
'MS_Description', N'创建人',
'SCHEMA', N'dbo',
'TABLE', N'sys_menu_button',
'COLUMN', N'create_user'
GO

EXEC sp_addextendedproperty
'MS_Description', N'修改时间',
'SCHEMA', N'dbo',
'TABLE', N'sys_menu_button',
'COLUMN', N'update_time'
GO

EXEC sp_addextendedproperty
'MS_Description', N'修改人',
'SCHEMA', N'dbo',
'TABLE', N'sys_menu_button',
'COLUMN', N'update_user'
GO

EXEC sp_addextendedproperty
'MS_Description', N'菜单下的按钮',
'SCHEMA', N'dbo',
'TABLE', N'sys_menu_button'
GO


-- ----------------------------
-- Records of sys_menu_button
-- ----------------------------
INSERT INTO [dbo].[sys_menu_button]  VALUES (N'1347753823522807838', N'1339550467939639311', N'角色管理_新增角色', N'BUTTON_ROLE_ADD', N'N', NULL, NULL, NULL, NULL)
GO

INSERT INTO [dbo].[sys_menu_button]  VALUES (N'1347753823522807839', N'1339550467939639311', N'角色管理_修改角色', N'BUTTON_ROLE_EDIT', N'N', NULL, NULL, NULL, NULL)
GO

INSERT INTO [dbo].[sys_menu_button]  VALUES (N'1347753823522807840', N'1339550467939639311', N'角色管理_删除角色', N'BUTTON_ROLE_DELETE', N'N', NULL, NULL, NULL, NULL)
GO

INSERT INTO [dbo].[sys_menu_button]  VALUES (N'1347753823522807841', N'1339550467939639311', N'角色管理_分配菜单和按钮', N'BUTTON_ROLE_ASSIGN_MENU_BUTTON', N'N', NULL, NULL, NULL, NULL)
GO

INSERT INTO [dbo].[sys_menu_button]  VALUES (N'1347753823522807842', N'1339550467939639311', N'角色管理_分配资源', N'BUTTON_ROLE_ASSIGN_RESOURCE', N'N', NULL, NULL, NULL, NULL)
GO


-- ----------------------------
-- Table structure for sys_message
-- ----------------------------
IF EXISTS (SELECT * FROM sys.all_objects WHERE object_id = OBJECT_ID(N'[dbo].[sys_message]') AND type IN ('U'))
	DROP TABLE [dbo].[sys_message]
GO

CREATE TABLE [dbo].[sys_message] (
  [message_id] bigint  NOT NULL,
  [receive_user_id] bigint  NULL,
  [send_user_id] bigint  NULL,
  [message_title] nvarchar(255) COLLATE Chinese_PRC_CI_AS  NULL,
  [message_content] nvarchar(512) COLLATE Chinese_PRC_CI_AS  NULL,
  [message_type] nvarchar(255) COLLATE Chinese_PRC_CI_AS  NULL,
  [priority_level] nvarchar(50) COLLATE Chinese_PRC_CI_AS  NULL,
  [message_send_time] datetime2(7)  NULL,
  [business_id] bigint  NULL,
  [business_type] nvarchar(255) COLLATE Chinese_PRC_CI_AS  NULL,
  [read_flag] tinyint  NULL,
  [del_flag] nchar(1) COLLATE Chinese_PRC_CI_AS  NOT NULL,
  [create_user] bigint  NULL,
  [create_time] datetime2(7)  NULL,
  [update_user] bigint  NULL,
  [update_time] datetime2(7)  NULL
)
GO

ALTER TABLE [dbo].[sys_message] SET (LOCK_ESCALATION = TABLE)
GO

EXEC sp_addextendedproperty
'MS_Description', N'主键',
'SCHEMA', N'dbo',
'TABLE', N'sys_message',
'COLUMN', N'message_id'
GO

EXEC sp_addextendedproperty
'MS_Description', N'接收用户id',
'SCHEMA', N'dbo',
'TABLE', N'sys_message',
'COLUMN', N'receive_user_id'
GO

EXEC sp_addextendedproperty
'MS_Description', N'发送用户id',
'SCHEMA', N'dbo',
'TABLE', N'sys_message',
'COLUMN', N'send_user_id'
GO

EXEC sp_addextendedproperty
'MS_Description', N'消息标题',
'SCHEMA', N'dbo',
'TABLE', N'sys_message',
'COLUMN', N'message_title'
GO

EXEC sp_addextendedproperty
'MS_Description', N'消息内容',
'SCHEMA', N'dbo',
'TABLE', N'sys_message',
'COLUMN', N'message_content'
GO

EXEC sp_addextendedproperty
'MS_Description', N'消息类型',
'SCHEMA', N'dbo',
'TABLE', N'sys_message',
'COLUMN', N'message_type'
GO

EXEC sp_addextendedproperty
'MS_Description', N'优先级',
'SCHEMA', N'dbo',
'TABLE', N'sys_message',
'COLUMN', N'priority_level'
GO

EXEC sp_addextendedproperty
'MS_Description', N'消息发送时间',
'SCHEMA', N'dbo',
'TABLE', N'sys_message',
'COLUMN', N'message_send_time'
GO

EXEC sp_addextendedproperty
'MS_Description', N'业务id',
'SCHEMA', N'dbo',
'TABLE', N'sys_message',
'COLUMN', N'business_id'
GO

EXEC sp_addextendedproperty
'MS_Description', N'业务类型(根据业务id和业务类型可以确定业务数据)',
'SCHEMA', N'dbo',
'TABLE', N'sys_message',
'COLUMN', N'business_type'
GO

EXEC sp_addextendedproperty
'MS_Description', N'阅读状态：0-未读，1-已读',
'SCHEMA', N'dbo',
'TABLE', N'sys_message',
'COLUMN', N'read_flag'
GO

EXEC sp_addextendedproperty
'MS_Description', N'是否删除：Y-被删除，N-未删除',
'SCHEMA', N'dbo',
'TABLE', N'sys_message',
'COLUMN', N'del_flag'
GO

EXEC sp_addextendedproperty
'MS_Description', N'创建人',
'SCHEMA', N'dbo',
'TABLE', N'sys_message',
'COLUMN', N'create_user'
GO

EXEC sp_addextendedproperty
'MS_Description', N'创建时间',
'SCHEMA', N'dbo',
'TABLE', N'sys_message',
'COLUMN', N'create_time'
GO

EXEC sp_addextendedproperty
'MS_Description', N'修改人',
'SCHEMA', N'dbo',
'TABLE', N'sys_message',
'COLUMN', N'update_user'
GO

EXEC sp_addextendedproperty
'MS_Description', N'修改时间',
'SCHEMA', N'dbo',
'TABLE', N'sys_message',
'COLUMN', N'update_time'
GO

EXEC sp_addextendedproperty
'MS_Description', N'系统消息',
'SCHEMA', N'dbo',
'TABLE', N'sys_message'
GO


-- ----------------------------
-- Table structure for sys_notice
-- ----------------------------
IF EXISTS (SELECT * FROM sys.all_objects WHERE object_id = OBJECT_ID(N'[dbo].[sys_notice]') AND type IN ('U'))
	DROP TABLE [dbo].[sys_notice]
GO

CREATE TABLE [dbo].[sys_notice] (
  [notice_id] bigint  NOT NULL,
  [notice_title] nvarchar(255) COLLATE Chinese_PRC_CI_AS  NULL,
  [notice_summary] nvarchar(255) COLLATE Chinese_PRC_CI_AS  NULL,
  [notice_content] nvarchar(512) COLLATE Chinese_PRC_CI_AS  NULL,
  [priority_level] nvarchar(255) COLLATE Chinese_PRC_CI_AS  NULL,
  [notice_begin_time] datetime2(7)  NULL,
  [notice_end_time] datetime2(7)  NULL,
  [notice_scope] nvarchar(max) COLLATE Chinese_PRC_CI_AS  NULL,
  [del_flag] nchar(1) COLLATE Chinese_PRC_CI_AS  NOT NULL,
  [create_user] bigint  NULL,
  [create_time] datetime2(7)  NULL,
  [update_user] bigint  NULL,
  [update_time] datetime2(7)  NULL
)
GO

ALTER TABLE [dbo].[sys_notice] SET (LOCK_ESCALATION = TABLE)
GO

EXEC sp_addextendedproperty
'MS_Description', N'主键',
'SCHEMA', N'dbo',
'TABLE', N'sys_notice',
'COLUMN', N'notice_id'
GO

EXEC sp_addextendedproperty
'MS_Description', N'通知标题',
'SCHEMA', N'dbo',
'TABLE', N'sys_notice',
'COLUMN', N'notice_title'
GO

EXEC sp_addextendedproperty
'MS_Description', N'通知摘要',
'SCHEMA', N'dbo',
'TABLE', N'sys_notice',
'COLUMN', N'notice_summary'
GO

EXEC sp_addextendedproperty
'MS_Description', N'通知内容',
'SCHEMA', N'dbo',
'TABLE', N'sys_notice',
'COLUMN', N'notice_content'
GO

EXEC sp_addextendedproperty
'MS_Description', N'优先级',
'SCHEMA', N'dbo',
'TABLE', N'sys_notice',
'COLUMN', N'priority_level'
GO

EXEC sp_addextendedproperty
'MS_Description', N'开始时间',
'SCHEMA', N'dbo',
'TABLE', N'sys_notice',
'COLUMN', N'notice_begin_time'
GO

EXEC sp_addextendedproperty
'MS_Description', N'结束时间',
'SCHEMA', N'dbo',
'TABLE', N'sys_notice',
'COLUMN', N'notice_end_time'
GO

EXEC sp_addextendedproperty
'MS_Description', N'通知范围（用户id字符串）',
'SCHEMA', N'dbo',
'TABLE', N'sys_notice',
'COLUMN', N'notice_scope'
GO

EXEC sp_addextendedproperty
'MS_Description', N'是否删除：Y-被删除，N-未删除',
'SCHEMA', N'dbo',
'TABLE', N'sys_notice',
'COLUMN', N'del_flag'
GO

EXEC sp_addextendedproperty
'MS_Description', N'创建人',
'SCHEMA', N'dbo',
'TABLE', N'sys_notice',
'COLUMN', N'create_user'
GO

EXEC sp_addextendedproperty
'MS_Description', N'创建时间',
'SCHEMA', N'dbo',
'TABLE', N'sys_notice',
'COLUMN', N'create_time'
GO

EXEC sp_addextendedproperty
'MS_Description', N'修改人',
'SCHEMA', N'dbo',
'TABLE', N'sys_notice',
'COLUMN', N'update_user'
GO

EXEC sp_addextendedproperty
'MS_Description', N'修改时间',
'SCHEMA', N'dbo',
'TABLE', N'sys_notice',
'COLUMN', N'update_time'
GO

EXEC sp_addextendedproperty
'MS_Description', N'通知管理',
'SCHEMA', N'dbo',
'TABLE', N'sys_notice'
GO


-- ----------------------------
-- Table structure for sys_resource
-- ----------------------------
IF EXISTS (SELECT * FROM sys.all_objects WHERE object_id = OBJECT_ID(N'[dbo].[sys_resource]') AND type IN ('U'))
	DROP TABLE [dbo].[sys_resource]
GO

CREATE TABLE [dbo].[sys_resource] (
  [resource_id] bigint  NOT NULL,
  [app_code] nvarchar(100) COLLATE Chinese_PRC_CI_AS  NULL,
  [resource_code] nvarchar(200) COLLATE Chinese_PRC_CI_AS  NOT NULL,
  [resource_name] nvarchar(100) COLLATE Chinese_PRC_CI_AS  NOT NULL,
  [project_code] nvarchar(64) COLLATE Chinese_PRC_CI_AS  NULL,
  [class_name] nvarchar(100) COLLATE Chinese_PRC_CI_AS  NULL,
  [method_name] nvarchar(100) COLLATE Chinese_PRC_CI_AS  NULL,
  [modular_code] nvarchar(100) COLLATE Chinese_PRC_CI_AS  NULL,
  [modular_name] nvarchar(100) COLLATE Chinese_PRC_CI_AS  NULL,
  [ip_address] nvarchar(255) COLLATE Chinese_PRC_CI_AS  NULL,
  [view_flag] nchar(1) COLLATE Chinese_PRC_CI_AS  NULL,
  [url] nvarchar(100) COLLATE Chinese_PRC_CI_AS  NULL,
  [http_method] nvarchar(10) COLLATE Chinese_PRC_CI_AS  NULL,
  [required_login_flag] nchar(1) COLLATE Chinese_PRC_CI_AS  NULL,
  [required_permission_flag] nchar(1) COLLATE Chinese_PRC_CI_AS  NULL,
  [validate_groups] nvarchar(max) COLLATE Chinese_PRC_CI_AS  NULL,
  [param_field_descriptions] nvarchar(max) COLLATE Chinese_PRC_CI_AS  NULL,
  [response_field_descriptions] nvarchar(max) COLLATE Chinese_PRC_CI_AS  NULL,
  [create_user] bigint  NULL,
  [create_time] datetime2(7)  NULL,
  [update_user] bigint  NULL,
  [update_time] datetime2(7)  NULL
)
GO

ALTER TABLE [dbo].[sys_resource] SET (LOCK_ESCALATION = TABLE)
GO

EXEC sp_addextendedproperty
'MS_Description', N'资源id',
'SCHEMA', N'dbo',
'TABLE', N'sys_resource',
'COLUMN', N'resource_id'
GO

EXEC sp_addextendedproperty
'MS_Description', N'应用编码',
'SCHEMA', N'dbo',
'TABLE', N'sys_resource',
'COLUMN', N'app_code'
GO

EXEC sp_addextendedproperty
'MS_Description', N'资源编码',
'SCHEMA', N'dbo',
'TABLE', N'sys_resource',
'COLUMN', N'resource_code'
GO

EXEC sp_addextendedproperty
'MS_Description', N'资源名称',
'SCHEMA', N'dbo',
'TABLE', N'sys_resource',
'COLUMN', N'resource_name'
GO

EXEC sp_addextendedproperty
'MS_Description', N'项目编码，一般为spring.application.name',
'SCHEMA', N'dbo',
'TABLE', N'sys_resource',
'COLUMN', N'project_code'
GO

EXEC sp_addextendedproperty
'MS_Description', N'类名称',
'SCHEMA', N'dbo',
'TABLE', N'sys_resource',
'COLUMN', N'class_name'
GO

EXEC sp_addextendedproperty
'MS_Description', N'方法名称',
'SCHEMA', N'dbo',
'TABLE', N'sys_resource',
'COLUMN', N'method_name'
GO

EXEC sp_addextendedproperty
'MS_Description', N'资源模块编码，一般为控制器类名排除Controller',
'SCHEMA', N'dbo',
'TABLE', N'sys_resource',
'COLUMN', N'modular_code'
GO

EXEC sp_addextendedproperty
'MS_Description', N'资源模块名称，一般为控制器名称',
'SCHEMA', N'dbo',
'TABLE', N'sys_resource',
'COLUMN', N'modular_name'
GO

EXEC sp_addextendedproperty
'MS_Description', N'资源初始化的服务器ip地址',
'SCHEMA', N'dbo',
'TABLE', N'sys_resource',
'COLUMN', N'ip_address'
GO

EXEC sp_addextendedproperty
'MS_Description', N'是否是视图类型：Y-是，N-否
如果是视图类型，url需要以 ''/view'' 开头，
视图类型的接口会渲染出html界面，而不是json数据，
视图层一般会在前后端不分离项目出现',
'SCHEMA', N'dbo',
'TABLE', N'sys_resource',
'COLUMN', N'view_flag'
GO

EXEC sp_addextendedproperty
'MS_Description', N'资源url',
'SCHEMA', N'dbo',
'TABLE', N'sys_resource',
'COLUMN', N'url'
GO

EXEC sp_addextendedproperty
'MS_Description', N'http请求方法',
'SCHEMA', N'dbo',
'TABLE', N'sys_resource',
'COLUMN', N'http_method'
GO

EXEC sp_addextendedproperty
'MS_Description', N'是否需要登录：Y-是，N-否',
'SCHEMA', N'dbo',
'TABLE', N'sys_resource',
'COLUMN', N'required_login_flag'
GO

EXEC sp_addextendedproperty
'MS_Description', N'是否需要鉴权：Y-是，N-否',
'SCHEMA', N'dbo',
'TABLE', N'sys_resource',
'COLUMN', N'required_permission_flag'
GO

EXEC sp_addextendedproperty
'MS_Description', N'需要进行参数校验的分组',
'SCHEMA', N'dbo',
'TABLE', N'sys_resource',
'COLUMN', N'validate_groups'
GO

EXEC sp_addextendedproperty
'MS_Description', N'接口参数的字段描述',
'SCHEMA', N'dbo',
'TABLE', N'sys_resource',
'COLUMN', N'param_field_descriptions'
GO

EXEC sp_addextendedproperty
'MS_Description', N'接口返回结果的字段描述',
'SCHEMA', N'dbo',
'TABLE', N'sys_resource',
'COLUMN', N'response_field_descriptions'
GO

EXEC sp_addextendedproperty
'MS_Description', N'创建人',
'SCHEMA', N'dbo',
'TABLE', N'sys_resource',
'COLUMN', N'create_user'
GO

EXEC sp_addextendedproperty
'MS_Description', N'创建时间',
'SCHEMA', N'dbo',
'TABLE', N'sys_resource',
'COLUMN', N'create_time'
GO

EXEC sp_addextendedproperty
'MS_Description', N'更新人',
'SCHEMA', N'dbo',
'TABLE', N'sys_resource',
'COLUMN', N'update_user'
GO

EXEC sp_addextendedproperty
'MS_Description', N'更新时间',
'SCHEMA', N'dbo',
'TABLE', N'sys_resource',
'COLUMN', N'update_time'
GO

EXEC sp_addextendedproperty
'MS_Description', N'资源',
'SCHEMA', N'dbo',
'TABLE', N'sys_resource'
GO


-- ----------------------------
-- Records of sys_resource
-- ----------------------------
INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600264216577', N'guns', N'guns$api_view$api_index', N'API文档界面', N'guns', N'ApiViewController', N'apiIndex', N'ApiView', N'API文档管理', N'172.27.128.1', N'Y', N'/view/api', N'GET', N'Y', N'Y', NULL, N'[]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"int","fieldName":"hash","metadataId":"a5d75c9f575e4a77aee0bfac1a8925c3"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Comparator","fieldName":"CASE_INSENSITIVE_ORDER","metadataId":"cd4be0aa30284bc98a0df33d0416ba87"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"long","fieldName":"serialVersionUID","metadataId":"6f04b41c64cf40338312617badf9a744"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"char[]","fieldName":"value","metadataId":"353079e0d33e4c14833f4bab5d3716a7"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"ObjectStreamField[]","fieldName":"serialPersistentFields","metadataId":"440fe82d21874c97921a0be472b4afdd"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600327131137', N'guns', N'guns$hr_organization$organization_tree', N'获取全部系统组织机构树', N'guns', N'HrOrganizationController', N'organizationTree', N'HrOrganization', N'系统组织机构管理', N'172.27.128.1', N'N', N'/hrOrganization/tree', N'GET', N'Y', N'Y', NULL, N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["TableUniqueValue","NotBlank"],"fieldClassType":"String","fieldName":"orgCode","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["组织编码不能为空","组织编码存在重复"],"edit":Set["组织编码不能为空","组织编码存在重复"]},"metadataId":"9b4760ddf630448ba955e817e2ba7ab6"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"BigDecimal","fieldName":"orgSort","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["排序不能为空"],"edit":Set["排序不能为空"]},"metadataId":"50ee772e35414ce9bf65e3df11e2ac4e"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"orgPids","metadataId":"74ef19b4830d4261bf6db01071f709c2"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"orgName","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["组织名称不能为空"],"edit":Set["组织名称不能为空"]},"metadataId":"c277323a3aa249c0953f00b68af2e4ae"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"orgParentId","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["父id不能为空"],"edit":Set["父id不能为空"]},"metadataId":"1e3fa8e6919c4f569d578239c85fd07a"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"roleId","groupValidationMessage":{"@type":"java.util.HashMap","roleBindOrgScope":Set["角色id不能为空"]},"metadataId":"12c78acd6765411aa8553ab93f028e44"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"orgId","groupValidationMessage":{"@type":"java.util.HashMap","edit":Set["主键不能为空"],"updateStatus":Set["主键不能为空"],"detail":Set["主键不能为空"],"delete":Set["主键不能为空"]},"metadataId":"576b2a5f0cda426887cd4a84b67565b2"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"orgRemark","metadataId":"3c2c506ed74f4556b07af8c6a80e4935"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["StatusValue","NotNull"],"fieldClassType":"Integer","fieldName":"statusFlag","groupValidationMessage":{"@type":"java.util.HashMap","updateStatus":Set["不正确的状态标识","状态不能为空"]},"metadataId":"01928fef7d7d4a53bef44d0ed35332ea"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"userId","groupValidationMessage":{"@type":"java.util.HashMap","userBindOrgScope":Set["用户id不能为空"]},"metadataId":"fb321d6d1169416995a0cef856598a46"}]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"code","metadataId":"b357805c9807476eb6d73a5bcbb7f137"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"message","metadataId":"6d99bab0fa4d4281b5d33289ee72c1d9"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"success","metadataId":"a2023dae8581476fab4a075a3eed83f7"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Object","fieldName":"data","metadataId":"5143171604944bef97bb264d4a936531"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600331325441', N'guns', N'guns$hr_organization$user_bind_org_scope', N'获取组织机构树(用于用户绑定数据范围)', N'guns', N'HrOrganizationController', N'userBindOrgScope', N'HrOrganization', N'系统组织机构管理', N'172.27.128.1', N'N', N'/hrOrganization/userBindOrgScope', N'GET', N'Y', N'Y', N'Set["userBindOrgScope"]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"BigDecimal","fieldName":"orgSort","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["排序不能为空"],"edit":Set["排序不能为空"]},"metadataId":"0122b24dc76640a3b562205ea9c204c5"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"roleId","groupValidationMessage":{"@type":"java.util.HashMap","roleBindOrgScope":Set["角色id不能为空"]},"metadataId":"e560377b083144efa25df562d9fcb8e9"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"orgId","groupValidationMessage":{"@type":"java.util.HashMap","edit":Set["主键不能为空"],"updateStatus":Set["主键不能为空"],"detail":Set["主键不能为空"],"delete":Set["主键不能为空"]},"metadataId":"740f89a04797430b923cf62636d93579"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"orgRemark","metadataId":"21a3fe1478b440adbf261e8e54bc08cd"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"orgParentId","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["父id不能为空"],"edit":Set["父id不能为空"]},"metadataId":"4556d52ae671461c9477f5d3ea1738a4"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["StatusValue","NotNull"],"fieldClassType":"Integer","fieldName":"statusFlag","groupValidationMessage":{"@type":"java.util.HashMap","updateStatus":Set["不正确的状态标识","状态不能为空"]},"metadataId":"eae1e2cd43d247edb73e348cc033c38f"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"userId","groupValidationMessage":{"@type":"java.util.HashMap","userBindOrgScope":Set["用户id不能为空"]},"metadataId":"ba02d1be342841949c8e5a50d35363ac"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"orgPids","metadataId":"36681edd828c49d092659f5bad307e98"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["TableUniqueValue","NotBlank"],"fieldClassType":"String","fieldName":"orgCode","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["组织编码不能为空","组织编码存在重复"],"edit":Set["组织编码不能为空","组织编码存在重复"]},"metadataId":"10a33f60968748939197d1830d2f0351"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"orgName","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["组织名称不能为空"],"edit":Set["组织名称不能为空"]},"metadataId":"2ffd79cff4a541cba44ae0f6b0e7a0f6"}]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Object","fieldName":"data","metadataId":"a96cc57208ac4084b78245381e16144a"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"message","metadataId":"5936c9e4f24c415abf76121fafec1e1b"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"success","metadataId":"08ca38b5755e42e983852f08c0dd9e43"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"code","metadataId":"e2428ebab2ea4e6a8aa1cf888ba8d4a6"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600343908354', N'guns', N'guns$hr_organization$update_status', N'修改组织机构状态', N'guns', N'HrOrganizationController', N'updateStatus', N'HrOrganization', N'系统组织机构管理', N'172.27.128.1', N'N', N'/hrOrganization/updateStatus', N'POST', N'Y', N'Y', N'Set["updateStatus"]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"orgPids","metadataId":"53e9a77367574143838b54bab7751f28"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"userId","groupValidationMessage":{"@type":"java.util.HashMap","userBindOrgScope":Set["用户id不能为空"]},"metadataId":"86aca2ecef984e2c98cc6b7bcf5bf86c"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"orgParentId","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["父id不能为空"],"edit":Set["父id不能为空"]},"metadataId":"2b9378f35b944aba81564431bcfb9892"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"orgName","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["组织名称不能为空"],"edit":Set["组织名称不能为空"]},"metadataId":"4d454df51950483688696c6214bfe804"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"roleId","groupValidationMessage":{"@type":"java.util.HashMap","roleBindOrgScope":Set["角色id不能为空"]},"metadataId":"6b72da4661ed4bffa928c7036f5ab50b"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["StatusValue","NotNull"],"fieldClassType":"Integer","fieldName":"statusFlag","groupValidationMessage":{"@type":"java.util.HashMap","updateStatus":Set["不正确的状态标识","状态不能为空"]},"metadataId":"0c3935ca015e4c259a30b8c23eb81d1d"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"orgRemark","metadataId":"8fc8772394d342b7974f717ddf17a94d"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["TableUniqueValue","NotBlank"],"fieldClassType":"String","fieldName":"orgCode","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["组织编码不能为空","组织编码存在重复"],"edit":Set["组织编码不能为空","组织编码存在重复"]},"metadataId":"e416e9a178424f02bcf02d058173f266"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"BigDecimal","fieldName":"orgSort","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["排序不能为空"],"edit":Set["排序不能为空"]},"metadataId":"0cf0e6455ad04fbf883640e5e4936bdf"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"orgId","groupValidationMessage":{"@type":"java.util.HashMap","edit":Set["主键不能为空"],"updateStatus":Set["主键不能为空"],"detail":Set["主键不能为空"],"delete":Set["主键不能为空"]},"metadataId":"02ef5d0f00ec4b9b92b3346f9455f954"}]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"success","metadataId":"d53f32b589ef49439d572696c34370a3"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"code","metadataId":"4299d00778154036a8179ad6f08842ca"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Object","fieldName":"data","metadataId":"35fdfe3f5e42483fa17754884d7240c2"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"message","metadataId":"f249a6c112cf407dbc25821febc4fc80"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600343908355', N'guns', N'guns$hr_organization$edit', N'编辑系统组织机构', N'guns', N'HrOrganizationController', N'edit', N'HrOrganization', N'系统组织机构管理', N'172.27.128.1', N'N', N'/hrOrganization/edit', N'POST', N'Y', N'Y', N'Set["edit"]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"orgId","groupValidationMessage":{"@type":"java.util.HashMap","edit":Set["主键不能为空"],"updateStatus":Set["主键不能为空"],"detail":Set["主键不能为空"],"delete":Set["主键不能为空"]},"metadataId":"3b93fca9d14b4668bf91006355f335cb"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"orgParentId","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["父id不能为空"],"edit":Set["父id不能为空"]},"metadataId":"03d98aaa146b48b3b4ec53a2edc6fb34"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"BigDecimal","fieldName":"orgSort","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["排序不能为空"],"edit":Set["排序不能为空"]},"metadataId":"e19a17069e09433ab5041356866797fd"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"orgRemark","metadataId":"77c40266d1e24cd799b43660e2da54ca"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["TableUniqueValue","NotBlank"],"fieldClassType":"String","fieldName":"orgCode","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["组织编码不能为空","组织编码存在重复"],"edit":Set["组织编码不能为空","组织编码存在重复"]},"metadataId":"7da23466b9c7444784c9528696e32b76"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"orgPids","metadataId":"f51e6c7969ee4a64844d9ae7fd21eef6"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"userId","groupValidationMessage":{"@type":"java.util.HashMap","userBindOrgScope":Set["用户id不能为空"]},"metadataId":"7a6e2416f5e64911823fb7f8884ce0c3"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"orgName","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["组织名称不能为空"],"edit":Set["组织名称不能为空"]},"metadataId":"3630d459ba7f465d8eb901a76387d8de"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["StatusValue","NotNull"],"fieldClassType":"Integer","fieldName":"statusFlag","groupValidationMessage":{"@type":"java.util.HashMap","updateStatus":Set["不正确的状态标识","状态不能为空"]},"metadataId":"69bef2539e8c480dab89cd5c230f5442"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"roleId","groupValidationMessage":{"@type":"java.util.HashMap","roleBindOrgScope":Set["角色id不能为空"]},"metadataId":"b6b4384ee05a4a9c9df58d74e4c9b93e"}]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Object","fieldName":"data","metadataId":"30595e3abacc4de484657c677c1b916b"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"success","metadataId":"5d2ba0a51d1d4896aa107904e2da3bf6"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"code","metadataId":"807ce7b577874cc8bebb4e7e61e79042"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"message","metadataId":"476736a0fdcb45969eae8a497d28475e"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600364879873', N'guns', N'guns$hr_organization$list', N'获取全部系统组织机构', N'guns', N'HrOrganizationController', N'list', N'HrOrganization', N'系统组织机构管理', N'172.27.128.1', N'N', N'/hrOrganization/list', N'GET', N'Y', N'Y', NULL, N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"roleId","groupValidationMessage":{"@type":"java.util.HashMap","roleBindOrgScope":Set["角色id不能为空"]},"metadataId":"c0eb8a6bb8044b5b960e96f6232bb4e0"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"orgName","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["组织名称不能为空"],"edit":Set["组织名称不能为空"]},"metadataId":"fb1dc1ea2025492e8dbf840c5e819f45"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"orgRemark","metadataId":"0330922c1c3240089bc0a83e39fe7c5c"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["StatusValue","NotNull"],"fieldClassType":"Integer","fieldName":"statusFlag","groupValidationMessage":{"@type":"java.util.HashMap","updateStatus":Set["不正确的状态标识","状态不能为空"]},"metadataId":"505c578fdc95450c9fec93d4ce91cff9"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"orgPids","metadataId":"79dc05b7566f4d92ad787d67b067e5c1"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"orgId","groupValidationMessage":{"@type":"java.util.HashMap","edit":Set["主键不能为空"],"updateStatus":Set["主键不能为空"],"detail":Set["主键不能为空"],"delete":Set["主键不能为空"]},"metadataId":"622284a2b9694985ba290ed8c12737cd"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"orgParentId","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["父id不能为空"],"edit":Set["父id不能为空"]},"metadataId":"6306df50d9b949b8bfa3fe3d61c010ea"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"userId","groupValidationMessage":{"@type":"java.util.HashMap","userBindOrgScope":Set["用户id不能为空"]},"metadataId":"4a021b258c414d6393743854b6a91837"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"BigDecimal","fieldName":"orgSort","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["排序不能为空"],"edit":Set["排序不能为空"]},"metadataId":"d05b0f69bf4248239311b71d45297c61"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["TableUniqueValue","NotBlank"],"fieldClassType":"String","fieldName":"orgCode","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["组织编码不能为空","组织编码存在重复"],"edit":Set["组织编码不能为空","组织编码存在重复"]},"metadataId":"ae5460871846496ebd2f780a58eba5a4"}]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Object","fieldName":"data","metadataId":"67dfb4116acd4ab0b0d022a1f2afdc3d"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"code","metadataId":"b8f31398b7f2434097d714ca90b8d774"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"success","metadataId":"f8442b0fa16d4fc99e15a02eb3352a49"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"message","metadataId":"995b178a0da34f9995c462c39bada862"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600369074177', N'guns', N'guns$hr_organization$detail', N'查看详情系统组织机构', N'guns', N'HrOrganizationController', N'detail', N'HrOrganization', N'系统组织机构管理', N'172.27.128.1', N'N', N'/hrOrganization/detail', N'GET', N'Y', N'Y', N'Set["detail"]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"orgParentId","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["父id不能为空"],"edit":Set["父id不能为空"]},"metadataId":"a5994ff3f3114da89eb4b1dfb545b64a"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["TableUniqueValue","NotBlank"],"fieldClassType":"String","fieldName":"orgCode","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["组织编码不能为空","组织编码存在重复"],"edit":Set["组织编码不能为空","组织编码存在重复"]},"metadataId":"a6ff154bad69449d97bfa7a475619515"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"orgPids","metadataId":"bd3231fad7384c289a859ade4dc66383"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["StatusValue","NotNull"],"fieldClassType":"Integer","fieldName":"statusFlag","groupValidationMessage":{"@type":"java.util.HashMap","updateStatus":Set["不正确的状态标识","状态不能为空"]},"metadataId":"3c7096dcf4524898bb9a3b57ac89c283"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"orgId","groupValidationMessage":{"@type":"java.util.HashMap","edit":Set["主键不能为空"],"updateStatus":Set["主键不能为空"],"detail":Set["主键不能为空"],"delete":Set["主键不能为空"]},"metadataId":"7a7063f9d228403698033adb97474ee0"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"BigDecimal","fieldName":"orgSort","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["排序不能为空"],"edit":Set["排序不能为空"]},"metadataId":"678a72fe84db4088965117b0c102c4df"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"orgName","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["组织名称不能为空"],"edit":Set["组织名称不能为空"]},"metadataId":"8e349a1d203c47ceb84224f1ee374cbc"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"orgRemark","metadataId":"304c20441b1d4f63be1b26a6d6428adc"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"roleId","groupValidationMessage":{"@type":"java.util.HashMap","roleBindOrgScope":Set["角色id不能为空"]},"metadataId":"e5071f58d29b4358a275d524160a4596"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"userId","groupValidationMessage":{"@type":"java.util.HashMap","userBindOrgScope":Set["用户id不能为空"]},"metadataId":"7a16dd86e91242ff8ff7dc8da9c28f13"}]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"success","metadataId":"54d45eba0bb84a59ad9f615e40db045a"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"code","metadataId":"843b5d68fd544b3588fb5773106d6a27"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Object","fieldName":"data","metadataId":"68d9b7bd3937410ba0ca447d87aae811"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"message","metadataId":"6af2c8036ddb4c558242b8a5534d2f0f"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600381657089', N'guns', N'guns$hr_organization$page', N'分页查询系统组织机构', N'guns', N'HrOrganizationController', N'page', N'HrOrganization', N'系统组织机构管理', N'172.27.128.1', N'N', N'/hrOrganization/page', N'GET', N'Y', N'Y', NULL, N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"orgId","groupValidationMessage":{"@type":"java.util.HashMap","edit":Set["主键不能为空"],"updateStatus":Set["主键不能为空"],"detail":Set["主键不能为空"],"delete":Set["主键不能为空"]},"metadataId":"229b067550c84ca6a79b2527adcbd2ad"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"orgName","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["组织名称不能为空"],"edit":Set["组织名称不能为空"]},"metadataId":"7d1258fcc6ac44ce8d8a6dd2e5dcf6c9"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"BigDecimal","fieldName":"orgSort","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["排序不能为空"],"edit":Set["排序不能为空"]},"metadataId":"4789e889fea4401381fd159449443643"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"userId","groupValidationMessage":{"@type":"java.util.HashMap","userBindOrgScope":Set["用户id不能为空"]},"metadataId":"20682bcfd76a4aadb80c0e8ba557036b"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"orgParentId","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["父id不能为空"],"edit":Set["父id不能为空"]},"metadataId":"21db81283fbb461b8d7f82e04464a9d9"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"orgPids","metadataId":"d9111cf15cf342a6aa3bf7cad2cc041a"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["StatusValue","NotNull"],"fieldClassType":"Integer","fieldName":"statusFlag","groupValidationMessage":{"@type":"java.util.HashMap","updateStatus":Set["不正确的状态标识","状态不能为空"]},"metadataId":"903c2ad248ad4a96a0fc25507d8fb6d2"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"orgRemark","metadataId":"f370c72bc4f440c39cdd0cee9d853201"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"roleId","groupValidationMessage":{"@type":"java.util.HashMap","roleBindOrgScope":Set["角色id不能为空"]},"metadataId":"8df42ae1ab9843b3a32c0710a283d374"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["TableUniqueValue","NotBlank"],"fieldClassType":"String","fieldName":"orgCode","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["组织编码不能为空","组织编码存在重复"],"edit":Set["组织编码不能为空","组织编码存在重复"]},"metadataId":"b5308b84db6940429a35260aac3709f3"}]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Object","fieldName":"data","metadataId":"4ca7520e24f847a1bd9a42cbf52787c7"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"success","metadataId":"fca1c32c33bc43ff9ddda859a1867ace"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"code","metadataId":"d70515b006904959b6cf8d022021d250"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"message","metadataId":"3bfc70d90e6b40bab32d3e35385c436d"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600381657090', N'guns', N'guns$hr_organization$role_bind_org_scope', N'Layui版本--获取组织机构树（用于角色配置数据范围类型，并且数据范围类型是指定组织机构时）', N'guns', N'HrOrganizationController', N'roleBindOrgScope', N'HrOrganization', N'系统组织机构管理', N'172.27.128.1', N'N', N'/hrOrganization/roleBindOrgScope', N'GET', N'Y', N'Y', N'Set["roleBindOrgScope"]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"userId","groupValidationMessage":{"@type":"java.util.HashMap","userBindOrgScope":Set["用户id不能为空"]},"metadataId":"68d9d6ae42cf46c6be43da3a434605c7"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["TableUniqueValue","NotBlank"],"fieldClassType":"String","fieldName":"orgCode","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["组织编码不能为空","组织编码存在重复"],"edit":Set["组织编码不能为空","组织编码存在重复"]},"metadataId":"ce655f5f300448fdb52efe1a89b20221"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"orgParentId","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["父id不能为空"],"edit":Set["父id不能为空"]},"metadataId":"7c75650e0ea34fffae34c9f89a69f360"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"orgId","groupValidationMessage":{"@type":"java.util.HashMap","edit":Set["主键不能为空"],"updateStatus":Set["主键不能为空"],"detail":Set["主键不能为空"],"delete":Set["主键不能为空"]},"metadataId":"ec261c8076f5477a91e4d68fb84137f4"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"orgName","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["组织名称不能为空"],"edit":Set["组织名称不能为空"]},"metadataId":"7f8059bd1106457eb148619d085637b2"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["StatusValue","NotNull"],"fieldClassType":"Integer","fieldName":"statusFlag","groupValidationMessage":{"@type":"java.util.HashMap","updateStatus":Set["不正确的状态标识","状态不能为空"]},"metadataId":"01bb96a0c3ac442bb6977893143dc294"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"roleId","groupValidationMessage":{"@type":"java.util.HashMap","roleBindOrgScope":Set["角色id不能为空"]},"metadataId":"a8733b0f95e949e9a7d1599fbc58dd25"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"orgPids","metadataId":"e04fc306d0fb4586be61c8f1679ed58e"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"BigDecimal","fieldName":"orgSort","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["排序不能为空"],"edit":Set["排序不能为空"]},"metadataId":"619de4d08a924179b05f1937e84a70dd"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"orgRemark","metadataId":"f1bce0b3f6aa41c2a9449d4d94bb79f4"}]', N'[]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600390045697', N'guns', N'guns$hr_organization$role_bind_org_scope_antdv', N'AntdVue版本--获取组织机构树（用于角色配置数据范围类型，并且数据范围类型是指定组织机构时）', N'guns', N'HrOrganizationController', N'roleBindOrgScopeAntdv', N'HrOrganization', N'系统组织机构管理', N'172.27.128.1', N'N', N'/hrOrganization/roleBindOrgScopeAntdv', N'GET', N'Y', N'Y', N'Set["roleBindOrgScope"]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"orgId","groupValidationMessage":{"@type":"java.util.HashMap","edit":Set["主键不能为空"],"updateStatus":Set["主键不能为空"],"detail":Set["主键不能为空"],"delete":Set["主键不能为空"]},"metadataId":"39667faceae34041a9d5fb380ed5d4ad"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["StatusValue","NotNull"],"fieldClassType":"Integer","fieldName":"statusFlag","groupValidationMessage":{"@type":"java.util.HashMap","updateStatus":Set["不正确的状态标识","状态不能为空"]},"metadataId":"b7b4ec4f1d644f9aacb77ce465712baf"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"userId","groupValidationMessage":{"@type":"java.util.HashMap","userBindOrgScope":Set["用户id不能为空"]},"metadataId":"acea83cfe36a4f25ad3b64d664eff383"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"orgName","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["组织名称不能为空"],"edit":Set["组织名称不能为空"]},"metadataId":"2815af6120154fb0b7842b117cafecd2"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"roleId","groupValidationMessage":{"@type":"java.util.HashMap","roleBindOrgScope":Set["角色id不能为空"]},"metadataId":"b542fbe898154d40ad71bcc26f3bbdbc"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"BigDecimal","fieldName":"orgSort","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["排序不能为空"],"edit":Set["排序不能为空"]},"metadataId":"85f2d52162074cea93cacfe186595566"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"orgRemark","metadataId":"9114930072af429ab402b93d7a6d065c"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["TableUniqueValue","NotBlank"],"fieldClassType":"String","fieldName":"orgCode","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["组织编码不能为空","组织编码存在重复"],"edit":Set["组织编码不能为空","组织编码存在重复"]},"metadataId":"3672a83cf11f469893231e86469229ff"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"orgPids","metadataId":"492e92f4e8b740d7bad8bad0cc3a4276"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"orgParentId","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["父id不能为空"],"edit":Set["父id不能为空"]},"metadataId":"6e09c85d3ece4828a404a1f980276514"}]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Object","fieldName":"data","metadataId":"ac1a08fdf772441ba3990637ff5238dd"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"message","metadataId":"627acfe928de4dc39db6aeb9d742b498"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"success","metadataId":"b06e04a4c990457d9ceddf9bf23974f2"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"code","metadataId":"ad6566984bb44db6a3ad6d769121f80e"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600390045698', N'guns', N'guns$hr_organization$add', N'添加系统组织机构', N'guns', N'HrOrganizationController', N'add', N'HrOrganization', N'系统组织机构管理', N'172.27.128.1', N'N', N'/hrOrganization/add', N'POST', N'Y', N'Y', N'Set["add"]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"roleId","groupValidationMessage":{"@type":"java.util.HashMap","roleBindOrgScope":Set["角色id不能为空"]},"metadataId":"fd44f43f9b1c496686d11027f002a6fe"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"orgId","groupValidationMessage":{"@type":"java.util.HashMap","edit":Set["主键不能为空"],"updateStatus":Set["主键不能为空"],"detail":Set["主键不能为空"],"delete":Set["主键不能为空"]},"metadataId":"d8040eeda2b44fc6b971cc8fb48a22b3"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["TableUniqueValue","NotBlank"],"fieldClassType":"String","fieldName":"orgCode","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["组织编码不能为空","组织编码存在重复"],"edit":Set["组织编码不能为空","组织编码存在重复"]},"metadataId":"98d54ac730dc4322b385bfa0bebb6b81"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["StatusValue","NotNull"],"fieldClassType":"Integer","fieldName":"statusFlag","groupValidationMessage":{"@type":"java.util.HashMap","updateStatus":Set["不正确的状态标识","状态不能为空"]},"metadataId":"bb8c176c84ef44f588465d06d692c632"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"orgParentId","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["父id不能为空"],"edit":Set["父id不能为空"]},"metadataId":"bebcf8045b8d4e79833997f2c86f5173"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"orgPids","metadataId":"5d3024e362d34de8919eab8ab1c1b024"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"orgName","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["组织名称不能为空"],"edit":Set["组织名称不能为空"]},"metadataId":"1f900bdc0370472787b3ee1f4fd56f12"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"orgRemark","metadataId":"974a86c850dd45d3b70e80a7e4488fa1"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"userId","groupValidationMessage":{"@type":"java.util.HashMap","userBindOrgScope":Set["用户id不能为空"]},"metadataId":"3c6ace1b217c43de8b854f0d6d7e5cab"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"BigDecimal","fieldName":"orgSort","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["排序不能为空"],"edit":Set["排序不能为空"]},"metadataId":"482315f6dec14f60a504f95c990bbaa6"}]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"success","metadataId":"98b01dbf5baa43f481a8675a98fd6609"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"code","metadataId":"e6c0120a6d534e629b3ceeb43b199b41"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"message","metadataId":"a1a99d7a1a454fbf96a0312505d9a8a2"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Object","fieldName":"data","metadataId":"d3690d5879ce417d86b824e64faefdd5"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600398434305', N'guns', N'guns$hr_organization$delete', N'删除系统组织机构', N'guns', N'HrOrganizationController', N'delete', N'HrOrganization', N'系统组织机构管理', N'172.27.128.1', N'N', N'/hrOrganization/delete', N'POST', N'Y', N'Y', N'Set["delete"]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"orgParentId","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["父id不能为空"],"edit":Set["父id不能为空"]},"metadataId":"3b186cf420c345e0a54a55685ead0ac9"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["TableUniqueValue","NotBlank"],"fieldClassType":"String","fieldName":"orgCode","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["组织编码不能为空","组织编码存在重复"],"edit":Set["组织编码不能为空","组织编码存在重复"]},"metadataId":"1ebc6b48d0f149518415eb6fd9a3e629"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"orgId","groupValidationMessage":{"@type":"java.util.HashMap","edit":Set["主键不能为空"],"updateStatus":Set["主键不能为空"],"detail":Set["主键不能为空"],"delete":Set["主键不能为空"]},"metadataId":"ef27bd2acca247a7a50a2930d65c7f54"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"orgName","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["组织名称不能为空"],"edit":Set["组织名称不能为空"]},"metadataId":"7578e51e3496476fbdbae5217f1e99ef"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"roleId","groupValidationMessage":{"@type":"java.util.HashMap","roleBindOrgScope":Set["角色id不能为空"]},"metadataId":"15ee385fa73f4e0f9b9b60cd4691b06b"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"orgPids","metadataId":"1a140bb77a0b4b5197d71e36c5b99713"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"userId","groupValidationMessage":{"@type":"java.util.HashMap","userBindOrgScope":Set["用户id不能为空"]},"metadataId":"133e9c2748ee446da7fcbcf8217a0523"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"orgRemark","metadataId":"ca1694c299024e58be6547681aacbc95"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"BigDecimal","fieldName":"orgSort","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["排序不能为空"],"edit":Set["排序不能为空"]},"metadataId":"1e41f93913d84cfc8d7c2e6039bd9a40"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["StatusValue","NotNull"],"fieldClassType":"Integer","fieldName":"statusFlag","groupValidationMessage":{"@type":"java.util.HashMap","updateStatus":Set["不正确的状态标识","状态不能为空"]},"metadataId":"d134846f9ccc45f09aee472982a49e9a"}]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"success","metadataId":"9caa89edae4c4b92ac93699a4bd40618"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"message","metadataId":"0d240b98666e41babbb076e2d14b88ec"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Object","fieldName":"data","metadataId":"e29ea613e6764c9b8161a13b154e16e0"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"code","metadataId":"98668cff71b84a7fbcfa1034bc9623c5"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600398434306', N'guns', N'guns$file_view$details', N'文件详情页面', N'guns', N'FileViewController', N'details', N'FileView', N'文件管理界面', N'172.27.128.1', N'Y', N'/view/fileInfoDetails', N'GET', N'Y', N'Y', NULL, N'[]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"char[]","fieldName":"value","metadataId":"0d4bcaa6526c4080864d247b666ce736"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"int","fieldName":"hash","metadataId":"dd03383b0f534b56b4a58a19a7bd0e45"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"long","fieldName":"serialVersionUID","metadataId":"d758cbafdbc34659ac7520d5a5378ba3"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Comparator","fieldName":"CASE_INSENSITIVE_ORDER","metadataId":"5ff84d8d4a8c4e948a135f10df4c6ade"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"ObjectStreamField[]","fieldName":"serialPersistentFields","metadataId":"95e355e9737d494295d43f9cb8915da5"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600406822914', N'guns', N'guns$file_view$file_index', N'文件管理首页', N'guns', N'FileViewController', N'fileIndex', N'FileView', N'文件管理界面', N'172.27.128.1', N'Y', N'/view/file', N'GET', N'Y', N'Y', NULL, N'[]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Comparator","fieldName":"CASE_INSENSITIVE_ORDER","metadataId":"f25c7f83f390439a9840575c277bea1a"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"long","fieldName":"serialVersionUID","metadataId":"5da81a15f15d421da08b80aee0756981"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"int","fieldName":"hash","metadataId":"3304fedac76143c688d6f597eda24341"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"char[]","fieldName":"value","metadataId":"243701bab7e14040a42b9bcd85cf6b53"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"ObjectStreamField[]","fieldName":"serialPersistentFields","metadataId":"ef4d237efd014d9398f092a88a11854a"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600406822915', N'guns', N'guns$menu_view$menu_add', N'新增菜单界面', N'guns', N'MenuViewController', N'menuAdd', N'MenuView', N'菜单管理界面', N'172.27.128.1', N'Y', N'/view/menu/add', N'GET', N'Y', N'Y', NULL, N'[]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"int","fieldName":"hash","metadataId":"c6ab36a48491423c9e9470ece83c37cc"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"ObjectStreamField[]","fieldName":"serialPersistentFields","metadataId":"2710f2a7e9c642e2b6b165a71c9e92b6"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"long","fieldName":"serialVersionUID","metadataId":"bd27d56af73e410dbb402c3428f70cd3"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Comparator","fieldName":"CASE_INSENSITIVE_ORDER","metadataId":"057f49ec6e494c3595390526cd1125c4"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"char[]","fieldName":"value","metadataId":"aa52cd380994464991a32a849d894d04"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600415211522', N'guns', N'guns$menu_view$menu_edit', N'修改菜单界面', N'guns', N'MenuViewController', N'menuEdit', N'MenuView', N'菜单管理界面', N'172.27.128.1', N'Y', N'/view/menu/edit', N'GET', N'Y', N'Y', NULL, N'[]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"int","fieldName":"hash","metadataId":"474de13e21194bd08fcf487531abc409"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"ObjectStreamField[]","fieldName":"serialPersistentFields","metadataId":"8acb060e5c4b478e82efd72429ff1aa6"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"char[]","fieldName":"value","metadataId":"0a4b57bd225e41e6a488be4db7976df5"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Comparator","fieldName":"CASE_INSENSITIVE_ORDER","metadataId":"040fea5d9a6f4623a1562d79b2389d35"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"long","fieldName":"serialVersionUID","metadataId":"248b97d8e6e343b394db58b1a495caa9"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600415211523', N'guns', N'guns$menu_view$menu_index', N'菜单管理首页', N'guns', N'MenuViewController', N'menuIndex', N'MenuView', N'菜单管理界面', N'172.27.128.1', N'Y', N'/view/menu', N'GET', N'Y', N'Y', NULL, N'[]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"int","fieldName":"hash","metadataId":"600f8bc8267b406c8c7353a275b6ab79"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"long","fieldName":"serialVersionUID","metadataId":"74419d199efb44c0ad0e529e322e662a"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"char[]","fieldName":"value","metadataId":"d086b597c1d34195b615653bae24d035"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Comparator","fieldName":"CASE_INSENSITIVE_ORDER","metadataId":"4a3a0daceee54076bba288f26ceac47e"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"ObjectStreamField[]","fieldName":"serialPersistentFields","metadataId":"ee5411cc60c947a4b8f7e59ebea69373"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600415211524', N'guns', N'guns$message_view$view', N'我的消息界面', N'guns', N'MessageViewController', N'view', N'MessageView', N'系统消息相关的界面渲染', N'172.27.128.1', N'Y', N'/view/message_view', N'GET', N'Y', N'N', NULL, N'[]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"int","fieldName":"hash","metadataId":"7b565231a02e4be1ad28f775a0623fb0"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"ObjectStreamField[]","fieldName":"serialPersistentFields","metadataId":"0685e2a1b6124356adf11dd075514572"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Comparator","fieldName":"CASE_INSENSITIVE_ORDER","metadataId":"5072bef287d841929595e22a346d3636"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"long","fieldName":"serialVersionUID","metadataId":"78545d392c13458a9d5b0b1335e89074"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"char[]","fieldName":"value","metadataId":"65132fa671aa41ebad1b6de17e9163cc"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600423600130', N'guns', N'guns$message_view$message', N'系统消息界面', N'guns', N'MessageViewController', N'message', N'MessageView', N'系统消息相关的界面渲染', N'172.27.128.1', N'Y', N'/view/message', N'GET', N'Y', N'N', NULL, N'[]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"int","fieldName":"hash","metadataId":"abcdc5b181b64394b93421b971a3031b"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"char[]","fieldName":"value","metadataId":"840c28b5b383424a9a44292aaef7d0b7"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"long","fieldName":"serialVersionUID","metadataId":"be39927f27d44537a95825cb0512cf28"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"ObjectStreamField[]","fieldName":"serialPersistentFields","metadataId":"7f1abadf241a4506996293e7248ce915"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Comparator","fieldName":"CASE_INSENSITIVE_ORDER","metadataId":"dfe45d3f9dd441169fd26e6fbae56705"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600423600131', N'guns', N'guns$message_view$index_view', N'我的消息界面', N'guns', N'MessageViewController', N'indexView', N'MessageView', N'系统消息相关的界面渲染', N'172.27.128.1', N'Y', N'/view/message_list', N'GET', N'Y', N'N', NULL, N'[]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Comparator","fieldName":"CASE_INSENSITIVE_ORDER","metadataId":"25cede76afee44a2b595bbe2c2ec9432"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"ObjectStreamField[]","fieldName":"serialPersistentFields","metadataId":"1e045e2e48b5424785a37f355c5b1c08"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"char[]","fieldName":"value","metadataId":"9f1c983f70f544d5b5344ce1c0081fbd"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"long","fieldName":"serialVersionUID","metadataId":"b3091e1edda7437cb557eaf122a8f57e"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"int","fieldName":"hash","metadataId":"c606327058824f13a57add898d454b95"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600423600132', N'guns', N'guns$timers_view$edit_view', N'定时管理-修改-视图', N'guns', N'TimersViewController', N'editView', N'TimersView', N'定时管理相关的界面渲染', N'172.27.128.1', N'Y', N'/view/sysTimers/editView', N'GET', N'Y', N'Y', NULL, N'[]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"char[]","fieldName":"value","metadataId":"a3275b22df2646ffbf57e8ed45292bb5"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"ObjectStreamField[]","fieldName":"serialPersistentFields","metadataId":"e48f5f9652e04a9597535a3a356255bc"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Comparator","fieldName":"CASE_INSENSITIVE_ORDER","metadataId":"eb30ba2e422f4275b443984016be9d10"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"long","fieldName":"serialVersionUID","metadataId":"0d09b3db4e5941b79e85a03c320d382e"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"int","fieldName":"hash","metadataId":"aa00766b965c4e49bb432e5044f0d1b0"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600427794433', N'guns', N'guns$timers_view$add_view', N'定时管理-添加-视图', N'guns', N'TimersViewController', N'addView', N'TimersView', N'定时管理相关的界面渲染', N'172.27.128.1', N'Y', N'/view/sysTimers/addView', N'GET', N'Y', N'Y', NULL, N'[]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"ObjectStreamField[]","fieldName":"serialPersistentFields","metadataId":"fed86f2ee0f245478311517d1a2e3839"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"char[]","fieldName":"value","metadataId":"2eb6b82c263f454c920415b1d077834d"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Comparator","fieldName":"CASE_INSENSITIVE_ORDER","metadataId":"0c54182e52a445c0aede0f64bad358a5"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"int","fieldName":"hash","metadataId":"43e3088db05d4374a8e5c639c26bcb22"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"long","fieldName":"serialVersionUID","metadataId":"5cbf02defe2d4765af1eeb8ec0db967f"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600427794434', N'guns', N'guns$timers_view$index_view', N'定时管理-首页-视图', N'guns', N'TimersViewController', N'indexView', N'TimersView', N'定时管理相关的界面渲染', N'172.27.128.1', N'Y', N'/view/sysTimers', N'GET', N'Y', N'Y', NULL, N'[]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"char[]","fieldName":"value","metadataId":"754d80e4df394ab2bb06c1d542606aa4"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"int","fieldName":"hash","metadataId":"37ea508665bb4742b573d5cc500a97ff"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"long","fieldName":"serialVersionUID","metadataId":"8c6aa6bd5fd540d3a2aff93d99a91f01"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"ObjectStreamField[]","fieldName":"serialPersistentFields","metadataId":"3607bb88796b4e2fa60f0a593f7ff3ed"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Comparator","fieldName":"CASE_INSENSITIVE_ORDER","metadataId":"c8cc5eef20bf48a59b0a6323c9202cf0"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600427794435', N'guns', N'guns$log_manager$delete', N'删除日志', N'guns', N'LogManagerController', N'delete', N'LogManager', N'日志管理控制器', N'172.27.128.1', N'N', N'/logManager/delete', N'POST', N'Y', N'Y', N'Set["delete"]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"beginDate","groupValidationMessage":{"@type":"java.util.HashMap","delete":Set["起始时间不能为空"]},"metadataId":"3b5bcded827e4ca8af46dd46ce6ea1d5"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"endDate","groupValidationMessage":{"@type":"java.util.HashMap","delete":Set["结束时间不能为空"]},"metadataId":"9f36fde5f5464d098b7e5d862a9849a1"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"serverIp","metadataId":"7389c5b9e8954eac9a8d69d30b5d3042"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"logName","metadataId":"b8beebdce7b848abb1f9d7ee8e5e2822"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"clientIp","metadataId":"3a276878b46e4914a37c1ffef0ef7eb7"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"logId","groupValidationMessage":{"@type":"java.util.HashMap","detail":Set["日志id不能为空"]},"metadataId":"59f768a8db834598a691d55ae8f7ba39"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"appName","groupValidationMessage":{"@type":"java.util.HashMap","delete":Set["服务名称不能为空"]},"metadataId":"e861ddc9ca6b4942832e51d0711cc8c6"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Long","fieldName":"userId","metadataId":"828418e0b69542d3803b002e3d70cdf5"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"requestUrl","metadataId":"58c4575228ba4a0a983e25f268508e2a"}]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"message","metadataId":"7dc042470af74bd8a8206956cec7c199"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Object","fieldName":"data","metadataId":"c7bb2cd7af2c435c89029e4b015cee1d"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"success","metadataId":"c1c9d64fac3247f9a2610b334ac4e32c"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"code","metadataId":"daf31a7ff50f4810ae0cd240b034657c"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600427794436', N'guns', N'guns$log_manager$detail', N'查看日志详情', N'guns', N'LogManagerController', N'detail', N'LogManager', N'日志管理控制器', N'172.27.128.1', N'N', N'/logManager/detail', N'GET', N'Y', N'Y', N'Set["detail"]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"requestUrl","metadataId":"13f38b847c7e4f009cdb002daf3c05f4"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"endDate","groupValidationMessage":{"@type":"java.util.HashMap","delete":Set["结束时间不能为空"]},"metadataId":"c004841025894825893bfa8c79954994"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"logName","metadataId":"e2e163150e9246b692de561830d81962"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"serverIp","metadataId":"12ed27beee7245dfbd5c5c4555141713"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"logId","groupValidationMessage":{"@type":"java.util.HashMap","detail":Set["日志id不能为空"]},"metadataId":"a35d36d3e5984dad8f6706e6b4833c63"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"appName","groupValidationMessage":{"@type":"java.util.HashMap","delete":Set["服务名称不能为空"]},"metadataId":"68efb89df8ce4c878c9114bc1c1a139e"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Long","fieldName":"userId","metadataId":"84b2c0c33a0f47e48e3426954fb4fac8"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"clientIp","metadataId":"045dc112ab5149679a388652b12bc1bb"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"beginDate","groupValidationMessage":{"@type":"java.util.HashMap","delete":Set["起始时间不能为空"]},"metadataId":"89f4d424bc2e48b0b42ff2c311b4ddec"}]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"code","metadataId":"9b803b91198d4b8388116f63002934f4"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"success","metadataId":"793d4b1aaa644de980221ae5af365044"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"message","metadataId":"9e1dd9525e2646e7bea00bb6e171f8a0"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Object","fieldName":"data","metadataId":"05a7ea32a1d6433db8ba6b5212001ec8"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600436183041', N'guns', N'guns$log_manager$page', N'查询日志列表', N'guns', N'LogManagerController', N'page', N'LogManager', N'日志管理控制器', N'172.27.128.1', N'N', N'/logManager/page', N'GET', N'Y', N'Y', NULL, N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"clientIp","metadataId":"ea82b48e22e7410d89ed5ed134b43974"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"logName","metadataId":"63a285fef0044c1cba7a57a0b8f21154"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"beginDate","groupValidationMessage":{"@type":"java.util.HashMap","delete":Set["起始时间不能为空"]},"metadataId":"6e82782a76c74a6caffe9ed7dd7dee14"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"appName","groupValidationMessage":{"@type":"java.util.HashMap","delete":Set["服务名称不能为空"]},"metadataId":"66ba21c1c9d746e3bfc12b9801f6e076"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"endDate","groupValidationMessage":{"@type":"java.util.HashMap","delete":Set["结束时间不能为空"]},"metadataId":"db0c4199077d40ffa61878e3721a9ffa"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"serverIp","metadataId":"4fc5243e5f134cec9e18d9444c71677e"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Long","fieldName":"userId","metadataId":"9f19f1d116ff459e8cac6bcafef7368d"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"logId","groupValidationMessage":{"@type":"java.util.HashMap","detail":Set["日志id不能为空"]},"metadataId":"25bdf82786cc4083843a3e1c0ff32772"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"requestUrl","metadataId":"d01ec7214956426b920abad5953d805f"}]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Object","fieldName":"data","metadataId":"b878c4a313034ab6a61de8450ef32287"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"code","metadataId":"ed7c0eaccf9a4451884eb35c354f41ec"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"success","metadataId":"8a68ba7103ce4d4792588755238ffd77"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"message","metadataId":"60fc74e5ea01481994a5168d5818f9a5"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600440377346', N'guns', N'guns$log_manager$list', N'查询日志列表', N'guns', N'LogManagerController', N'list', N'LogManager', N'日志管理控制器', N'172.27.128.1', N'N', N'/logManager/list', N'GET', N'Y', N'Y', NULL, N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Long","fieldName":"userId","metadataId":"664d61a15e874949b6055be08b6e3626"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"logName","metadataId":"ebb890401d8d4580b3ef81267b8d8eaa"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"serverIp","metadataId":"c17d578b0477466da27802e79b5882db"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"clientIp","metadataId":"a4f0fa0ddefd440a9350fedd1858e543"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"appName","groupValidationMessage":{"@type":"java.util.HashMap","delete":Set["服务名称不能为空"]},"metadataId":"1fcdf26123cc4d4ebaec2690d3aa2c29"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"logId","groupValidationMessage":{"@type":"java.util.HashMap","detail":Set["日志id不能为空"]},"metadataId":"88a1315080974cab8c30c906bd594b6c"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"endDate","groupValidationMessage":{"@type":"java.util.HashMap","delete":Set["结束时间不能为空"]},"metadataId":"1ae8135f842147e7a181992d8f08d246"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"requestUrl","metadataId":"3548ec05d0b94229a21ea3fd6a8773f2"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"beginDate","groupValidationMessage":{"@type":"java.util.HashMap","delete":Set["起始时间不能为空"]},"metadataId":"de85268b0ab04988b9d8d02a09bac2b3"}]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"message","metadataId":"ee8374e89c574649904de7d731928272"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"code","metadataId":"8bb5660b8892438887944022817c132a"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Object","fieldName":"data","metadataId":"896ed64aa48041cd8899aa49d5e5aa82"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"success","metadataId":"cebb01647e1f4b258ee55336efbe0f65"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600440377347', N'guns', N'guns$sys_menu_button$batch_delete', N'批量删除多个系统菜单按钮', N'guns', N'SysMenuButtonController', N'batchDelete', N'SysMenuButton', N'菜单按钮管理', N'172.27.128.1', N'N', N'/sysMenuButton/batchDelete', N'POST', N'Y', N'Y', N'Set["batchDelete"]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"menuId","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["菜单id不能为空"],"def":Set["菜单id不能为空"],"edit":Set["菜单id不能为空"],"list":Set["菜单id不能为空"]},"metadataId":"6a5184b87214465a8c5a76b54541bcf1"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["TableUniqueValue","NotBlank"],"fieldClassType":"String","fieldName":"buttonCode","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["按钮编码存在重复","按钮编码不能为空"],"edit":Set["按钮编码存在重复","按钮编码不能为空"]},"metadataId":"cfb2bb941e3f495db4638c510d348eae"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotEmpty"],"fieldClassType":"Set","fieldName":"buttonIds","groupValidationMessage":{"@type":"java.util.HashMap","batchDelete":Set["菜单按钮主键集合不能为空"]},"metadataId":"ed944fb4aa8848a8a78d8f477d6e4cfd"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"buttonName","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["按钮名称不能为空"],"edit":Set["按钮名称不能为空"]},"metadataId":"fef17fc1d93f450e9e03c73784ea94f1"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"buttonId","groupValidationMessage":{"@type":"java.util.HashMap","edit":Set["按钮id不能为空"],"detail":Set["按钮id不能为空"],"delete":Set["按钮id不能为空"]},"metadataId":"42b137ccca7c4a41b478c2d33492e3b7"}]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"code","metadataId":"109056c9d108476a964cb2c5ed1d21f2"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Object","fieldName":"data","metadataId":"98f07034857449f79812fd85979dd5a2"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"success","metadataId":"80a3d80f4d124cca89258688338e3193"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"message","metadataId":"ea4f349dd1704b78bede4350920b07d1"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600440377348', N'guns', N'guns$sys_menu_button$add', N'添加系统菜单按钮', N'guns', N'SysMenuButtonController', N'add', N'SysMenuButton', N'菜单按钮管理', N'172.27.128.1', N'N', N'/sysMenuButton/add', N'POST', N'Y', N'Y', N'Set["add"]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["TableUniqueValue","NotBlank"],"fieldClassType":"String","fieldName":"buttonCode","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["按钮编码存在重复","按钮编码不能为空"],"edit":Set["按钮编码存在重复","按钮编码不能为空"]},"metadataId":"c441eaa8eac64dfcb2f6edbd788b4bab"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"menuId","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["菜单id不能为空"],"def":Set["菜单id不能为空"],"edit":Set["菜单id不能为空"],"list":Set["菜单id不能为空"]},"metadataId":"29ba01cfce604ab0adb1968e054c32ea"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"buttonName","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["按钮名称不能为空"],"edit":Set["按钮名称不能为空"]},"metadataId":"761ecb7608b048d8901dac7e26372b59"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotEmpty"],"fieldClassType":"Set","fieldName":"buttonIds","groupValidationMessage":{"@type":"java.util.HashMap","batchDelete":Set["菜单按钮主键集合不能为空"]},"metadataId":"2b7f7ba3aefc4c6d93c3eb33ea415d3a"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"buttonId","groupValidationMessage":{"@type":"java.util.HashMap","edit":Set["按钮id不能为空"],"detail":Set["按钮id不能为空"],"delete":Set["按钮id不能为空"]},"metadataId":"d94ca7ea03a148ada9780b5101757fd3"}]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"message","metadataId":"1d097d0be2d3421f820752b65f08c557"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Object","fieldName":"data","metadataId":"61ddbd98ad7e4c5fb579a526dfbbe7c8"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"code","metadataId":"c65f3e881fee4b3fb1a3e11dce20cc73"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"success","metadataId":"0ec222161adf47ac841b376f083dca77"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600440377349', N'guns', N'guns$sys_menu_button$delete', N'删除单个系统菜单按钮', N'guns', N'SysMenuButtonController', N'delete', N'SysMenuButton', N'菜单按钮管理', N'172.27.128.1', N'N', N'/sysMenuButton/delete', N'POST', N'Y', N'Y', N'Set["delete"]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"buttonName","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["按钮名称不能为空"],"edit":Set["按钮名称不能为空"]},"metadataId":"0fd0e738828e4ef6b8eebf5d31652539"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotEmpty"],"fieldClassType":"Set","fieldName":"buttonIds","groupValidationMessage":{"@type":"java.util.HashMap","batchDelete":Set["菜单按钮主键集合不能为空"]},"metadataId":"53c51fb3339d41bebcab6a3fdf3fbd11"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"menuId","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["菜单id不能为空"],"def":Set["菜单id不能为空"],"edit":Set["菜单id不能为空"],"list":Set["菜单id不能为空"]},"metadataId":"849ee8a5b0164061b9e661fb6cef2fda"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"buttonId","groupValidationMessage":{"@type":"java.util.HashMap","edit":Set["按钮id不能为空"],"detail":Set["按钮id不能为空"],"delete":Set["按钮id不能为空"]},"metadataId":"7ca1f367b3c34849967baf04f4a3c325"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["TableUniqueValue","NotBlank"],"fieldClassType":"String","fieldName":"buttonCode","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["按钮编码存在重复","按钮编码不能为空"],"edit":Set["按钮编码存在重复","按钮编码不能为空"]},"metadataId":"e117003c754440108385ad1960214d97"}]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"success","metadataId":"8474fac4d5a74f80bef08547b8d60c7e"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Object","fieldName":"data","metadataId":"d5a993a6b4ab499e9d10de8ea9034bb5"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"message","metadataId":"fb65d813dd1c4ddd8dd792e6268943be"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"code","metadataId":"edb8bc2fcc76420b9d213671a7bbc2b3"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600448765953', N'guns', N'guns$sys_menu_button$edit', N'编辑系统菜单按钮', N'guns', N'SysMenuButtonController', N'edit', N'SysMenuButton', N'菜单按钮管理', N'172.27.128.1', N'N', N'/sysMenuButton/edit', N'POST', N'Y', N'Y', N'Set["edit"]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"buttonId","groupValidationMessage":{"@type":"java.util.HashMap","edit":Set["按钮id不能为空"],"detail":Set["按钮id不能为空"],"delete":Set["按钮id不能为空"]},"metadataId":"14bc6a9e3afb4b46ad25458012c8e196"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"buttonName","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["按钮名称不能为空"],"edit":Set["按钮名称不能为空"]},"metadataId":"75578ea716704e0ea6f699222223e9f6"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"menuId","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["菜单id不能为空"],"def":Set["菜单id不能为空"],"edit":Set["菜单id不能为空"],"list":Set["菜单id不能为空"]},"metadataId":"1a74ae84d09e4cb0b92995ca776f3137"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotEmpty"],"fieldClassType":"Set","fieldName":"buttonIds","groupValidationMessage":{"@type":"java.util.HashMap","batchDelete":Set["菜单按钮主键集合不能为空"]},"metadataId":"4effb7bafc9f44ae9377c7a0a3231dfd"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["TableUniqueValue","NotBlank"],"fieldClassType":"String","fieldName":"buttonCode","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["按钮编码存在重复","按钮编码不能为空"],"edit":Set["按钮编码存在重复","按钮编码不能为空"]},"metadataId":"18d9d7302b5949b8b9dcd2cc6fab9bcb"}]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"code","metadataId":"db01880ff42e49bd858c747365be99f9"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Object","fieldName":"data","metadataId":"263ae369a47e4842acffa30b003c1cb4"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"success","metadataId":"bebab5f1b6314ad68fb28958746ace51"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"message","metadataId":"06abbbb2257b408cbfbcb0c867039f7b"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600448765954', N'guns', N'guns$sys_menu_button$page_list', N'获取菜单按钮列表', N'guns', N'SysMenuButtonController', N'pageList', N'SysMenuButton', N'菜单按钮管理', N'172.27.128.1', N'N', N'/sysMenuButton/pageList', N'GET', N'Y', N'Y', N'Set["list"]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"buttonId","groupValidationMessage":{"@type":"java.util.HashMap","edit":Set["按钮id不能为空"],"detail":Set["按钮id不能为空"],"delete":Set["按钮id不能为空"]},"metadataId":"3071ab00f1d44c31abc75733770fa52e"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotEmpty"],"fieldClassType":"Set","fieldName":"buttonIds","groupValidationMessage":{"@type":"java.util.HashMap","batchDelete":Set["菜单按钮主键集合不能为空"]},"metadataId":"fca07d1f7e1d4561bc436f754a49e0db"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"buttonName","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["按钮名称不能为空"],"edit":Set["按钮名称不能为空"]},"metadataId":"2e34266753d04ed1ae36f3fcb8674a7b"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["TableUniqueValue","NotBlank"],"fieldClassType":"String","fieldName":"buttonCode","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["按钮编码存在重复","按钮编码不能为空"],"edit":Set["按钮编码存在重复","按钮编码不能为空"]},"metadataId":"a1e52560ffdf4902b67634d66f9eb236"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"menuId","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["菜单id不能为空"],"def":Set["菜单id不能为空"],"edit":Set["菜单id不能为空"],"list":Set["菜单id不能为空"]},"metadataId":"ed480685512449eab9130ed894c392a5"}]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"success","metadataId":"2cc0efcb8dd54b7bb1e4fde84b5caa50"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Object","fieldName":"data","metadataId":"d4694e5c3e56433dbe07579ef85456e3"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"code","metadataId":"7b51848215324820a8119b02da4069d3"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"message","metadataId":"aae2725fefb645a2b599b4d7525d87fa"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600448765955', N'guns', N'guns$sys_menu_button$add_system_default_button', N'添加系统默认菜单按钮', N'guns', N'SysMenuButtonController', N'addSystemDefaultButton', N'SysMenuButton', N'菜单按钮管理', N'172.27.128.1', N'N', N'/sysMenuButton/addSystemDefaultButton', N'POST', N'Y', N'Y', N'Set["def"]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"menuId","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["菜单id不能为空"],"def":Set["菜单id不能为空"],"edit":Set["菜单id不能为空"],"list":Set["菜单id不能为空"]},"metadataId":"7b25f73363424ff4a2c7fb32f446c29d"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["TableUniqueValue","NotBlank"],"fieldClassType":"String","fieldName":"buttonCode","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["按钮编码存在重复","按钮编码不能为空"],"edit":Set["按钮编码存在重复","按钮编码不能为空"]},"metadataId":"62dca424c67041e3b5e48f7e384c859b"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"buttonName","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["按钮名称不能为空"],"edit":Set["按钮名称不能为空"]},"metadataId":"75e637f2f7614b478a902074089d2350"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotEmpty"],"fieldClassType":"Set","fieldName":"buttonIds","groupValidationMessage":{"@type":"java.util.HashMap","batchDelete":Set["菜单按钮主键集合不能为空"]},"metadataId":"aa42e5f49d7b4396b2264238e5ac85f1"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"buttonId","groupValidationMessage":{"@type":"java.util.HashMap","edit":Set["按钮id不能为空"],"detail":Set["按钮id不能为空"],"delete":Set["按钮id不能为空"]},"metadataId":"e34f303ac1624aa89281ba272a7e7c01"}]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Object","fieldName":"data","metadataId":"9ea8d0e6a3724c02afabc4abcf57c5f9"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"success","metadataId":"8df66f0564a149b7a0e115b1c4c8a2c2"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"message","metadataId":"2bec1a2a4a184cdb9ab11be18906a055"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"code","metadataId":"f771787ce2fb4dcabc9c82de6c8a135f"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600448765956', N'guns', N'guns$sys_menu_button$detail', N'获取菜单按钮详情', N'guns', N'SysMenuButtonController', N'detail', N'SysMenuButton', N'菜单按钮管理', N'172.27.128.1', N'N', N'/sysMenuButton/detail', N'GET', N'Y', N'Y', N'Set["detail"]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"buttonName","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["按钮名称不能为空"],"edit":Set["按钮名称不能为空"]},"metadataId":"8281d9c2c9844abbab56d92fd51d3907"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"menuId","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["菜单id不能为空"],"def":Set["菜单id不能为空"],"edit":Set["菜单id不能为空"],"list":Set["菜单id不能为空"]},"metadataId":"39202d4f027e4505b9b2a11c220a4c9b"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"buttonId","groupValidationMessage":{"@type":"java.util.HashMap","edit":Set["按钮id不能为空"],"detail":Set["按钮id不能为空"],"delete":Set["按钮id不能为空"]},"metadataId":"3b020951f4ed4d8ea85684e9974169b2"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["TableUniqueValue","NotBlank"],"fieldClassType":"String","fieldName":"buttonCode","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["按钮编码存在重复","按钮编码不能为空"],"edit":Set["按钮编码存在重复","按钮编码不能为空"]},"metadataId":"bd8fc4cfe0a24d79b1c84e688da21af4"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotEmpty"],"fieldClassType":"Set","fieldName":"buttonIds","groupValidationMessage":{"@type":"java.util.HashMap","batchDelete":Set["菜单按钮主键集合不能为空"]},"metadataId":"9092c2321ba64502a5f2f6c03b2eaa9e"}]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"success","metadataId":"27e8f6e64d644b6ba4efad2dede43d2d"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"message","metadataId":"6221b459455648cab35778eb3d5c1f45"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Object","fieldName":"data","metadataId":"e400ec87c74d409597a471e6f9406192"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"code","metadataId":"18505463c3714afa9b04e07e279b9320"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600448765957', N'guns', N'guns$dict_view$index_view', N'字典管理-列表-视图', N'guns', N'DictViewController', N'indexView', N'DictView', N'字典管理相关的界面渲染', N'172.27.128.1', N'Y', N'/view/dict', N'GET', N'Y', N'Y', NULL, N'[]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"ObjectStreamField[]","fieldName":"serialPersistentFields","metadataId":"a5474170485a42fa94c1c993b4d80bad"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"char[]","fieldName":"value","metadataId":"936a033890f34931aab8d2cf2d243e91"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Comparator","fieldName":"CASE_INSENSITIVE_ORDER","metadataId":"a9d8cd6d07a843baaa33026a4c6d4271"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"int","fieldName":"hash","metadataId":"b408f6ff7e674eee987d6de9cbcea3f6"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"long","fieldName":"serialVersionUID","metadataId":"ea5ba0809121461f9d13b14252e81478"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600457154562', N'guns', N'guns$dict_view$add_view', N'字典管理-添加-视图', N'guns', N'DictViewController', N'addView', N'DictView', N'字典管理相关的界面渲染', N'172.27.128.1', N'Y', N'/view/dict/addView', N'GET', N'Y', N'Y', NULL, N'[]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"ObjectStreamField[]","fieldName":"serialPersistentFields","metadataId":"a16bf7eaeeea4e96be40463443b46925"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"char[]","fieldName":"value","metadataId":"32790f738eb04ee480c2f4abb5dc4564"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"long","fieldName":"serialVersionUID","metadataId":"c56c237e3cc54f60b249597c29491e95"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"int","fieldName":"hash","metadataId":"78fbe8facabf47ae9d2889568e82f68d"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Comparator","fieldName":"CASE_INSENSITIVE_ORDER","metadataId":"eecf3593291c45f59d2f57a13bf28f03"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600457154563', N'guns', N'guns$dict_view$edit_view', N'字典管理-编辑-视图', N'guns', N'DictViewController', N'editView', N'DictView', N'字典管理相关的界面渲染', N'172.27.128.1', N'Y', N'/view/dict/editView', N'GET', N'Y', N'Y', NULL, N'[]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"long","fieldName":"serialVersionUID","metadataId":"0d0269b14d32464a9924f2901967142e"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"char[]","fieldName":"value","metadataId":"7fe598e17ade48e7b1746166f818be87"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"int","fieldName":"hash","metadataId":"0620ba09ec8f4ab1946459503ab90d75"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"ObjectStreamField[]","fieldName":"serialPersistentFields","metadataId":"b7aea26767654a5ba05ed90ab138be92"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Comparator","fieldName":"CASE_INSENSITIVE_ORDER","metadataId":"a4b1f42696ea449780c7674079bba11f"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600461348866', N'guns', N'guns$dict_view$add_config_view', N'字典管理-添加系统配置字典-视图', N'guns', N'DictViewController', N'addConfigView', N'DictView', N'字典管理相关的界面渲染', N'172.27.128.1', N'Y', N'/view/dict/addConfigView', N'GET', N'Y', N'Y', NULL, N'[]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"long","fieldName":"serialVersionUID","metadataId":"75aac32eda4a4cfb89e3c623006eb844"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Comparator","fieldName":"CASE_INSENSITIVE_ORDER","metadataId":"84a2b69f8b714524a85c037f963b04e3"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"char[]","fieldName":"value","metadataId":"2d4d660552b14f8e988714a0004e158f"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"ObjectStreamField[]","fieldName":"serialPersistentFields","metadataId":"710e9f53d5a94150ae9dba0aa9e88b23"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"int","fieldName":"hash","metadataId":"3d523fce4de9471f9e3ea564e1123dae"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600461348867', N'guns', N'guns$config_view$index_view', N'系统配置-列表-视图', N'guns', N'ConfigViewController', N'indexView', N'ConfigView', N'系统配置相关页面', N'172.27.128.1', N'Y', N'/view/config', N'GET', N'Y', N'Y', NULL, N'[]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"char[]","fieldName":"value","metadataId":"4f1cc85d5ed54e85ba8d54dc28b8f7f5"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"int","fieldName":"hash","metadataId":"b85253f1083f4f9f8aead2ed3da87206"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Comparator","fieldName":"CASE_INSENSITIVE_ORDER","metadataId":"f9b6dc89a6824f6187b8911c9ae71b82"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"long","fieldName":"serialVersionUID","metadataId":"e7c9d254d17f4e77aeec0463f971e256"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"ObjectStreamField[]","fieldName":"serialPersistentFields","metadataId":"f9c99954217d4c48970bfec80aa8971d"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600461348868', N'guns', N'guns$config_view$edit_view', N'系统配置-修改-视图', N'guns', N'ConfigViewController', N'editView', N'ConfigView', N'系统配置相关页面', N'172.27.128.1', N'Y', N'/view/config/editView', N'GET', N'Y', N'Y', NULL, N'[]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Comparator","fieldName":"CASE_INSENSITIVE_ORDER","metadataId":"7cd7646f88c34a1b93db2c41f3192c07"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"int","fieldName":"hash","metadataId":"09516656a7bd4bfa97da9a799df2f0ac"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"char[]","fieldName":"value","metadataId":"baeb80c656054e9da9d4461688d90b3e"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"ObjectStreamField[]","fieldName":"serialPersistentFields","metadataId":"ea8d7bd4ab9a46ef833616f79c89d175"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"long","fieldName":"serialVersionUID","metadataId":"812321ef36f64dbd93cdf1ed57d742ac"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600461348869', N'guns', N'guns$config_view$add_view', N'系统配置—新增-视图', N'guns', N'ConfigViewController', N'addView', N'ConfigView', N'系统配置相关页面', N'172.27.128.1', N'Y', N'/view/config/addView', N'GET', N'Y', N'Y', NULL, N'[]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"long","fieldName":"serialVersionUID","metadataId":"2c3a181ee1894a748dddb259822d7809"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Comparator","fieldName":"CASE_INSENSITIVE_ORDER","metadataId":"d98e86caa5c2477babb14fadd2ad99c0"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"ObjectStreamField[]","fieldName":"serialPersistentFields","metadataId":"2b59497e8b844c75ab4357898e9fdc63"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"int","fieldName":"hash","metadataId":"0410df70bb9a4940802abbb9905276f5"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"char[]","fieldName":"value","metadataId":"b8a44feec29642adba84756743abc80f"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600461348870', N'guns', N'guns$sys_role$delete', N'角色删除', N'guns', N'SysRoleController', N'delete', N'SysRole', N'系统角色管理', N'172.27.128.1', N'N', N'/sysRole/delete', N'POST', N'Y', N'Y', N'Set["delete"]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["TableUniqueValue","NotBlank"],"fieldClassType":"String","fieldName":"roleCode","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["角色编码存在重复","角色编码不能为空"],"edit":Set["角色编码存在重复","角色编码不能为空"]},"metadataId":"e9862d2110c742efaa8e330574ecff6c"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["Null","NotNull"],"fieldClassType":"Integer","fieldName":"dataScopeType","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["数据范围类型应该为空"],"edit":Set["数据范围类型应该为空"],"grantDataScope":Set["数据范围类型不能为空"]},"metadataId":"f57960d07bc54e33b06c34244dd96b95"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"remark","metadataId":"d2b6c25663724985b09a6e1ec384556b"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"roleName","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["角色名称不能为空"],"edit":Set["角色名称不能为空"]},"metadataId":"119b0e6e85164458abe25375e94f69fb"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"List","fieldName":"grantOrgIdList","metadataId":"06116d1e309640cabc69a7d1fa78e957"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"List","fieldName":"grantMenuButtonIdList","groupValidationMessage":{"@type":"java.util.HashMap","grantMenuButton":Set["授权菜单按钮Id不能为空"]},"metadataId":"15d3f2b89d46415f9ff0a9ee7bbc52fa"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Integer","fieldName":"statusFlag","metadataId":"a7a1edc15b28468db99729bbfe89b1c7"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"BigDecimal","fieldName":"roleSort","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["排序不能为空"],"edit":Set["排序不能为空"]},"metadataId":"a8e909480b1b45a4b6b3442cab89486b"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"roleId","groupValidationMessage":{"@type":"java.util.HashMap","grantMenuButton":Set["roleId不能为空"],"edit":Set["roleId不能为空"],"updateStatus":Set["roleId不能为空"],"grantDataScope":Set["roleId不能为空"],"grantResource":Set["roleId不能为空"],"detail":Set["roleId不能为空"],"delete":Set["roleId不能为空"]},"metadataId":"f634af4c9f654ff9b0bc0de707ca5978"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"roleSystemFlag","metadataId":"ed8504c2146d4877baa4a237e7d45863"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"roleTypeCode","metadataId":"2302b30bc3b140fe9e2cd560467df7a7"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"List","fieldName":"grantMenuIdList","groupValidationMessage":{"@type":"java.util.HashMap","grantMenuButton":Set["授权菜单Id不能为空"]},"metadataId":"f12f274828754b039514f2b91bcf59c5"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"List","fieldName":"grantResourceList","groupValidationMessage":{"@type":"java.util.HashMap","grantResource":Set["授权资源不能为空"]},"metadataId":"8397216b74684144970b1100b116b58c"}]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"message","metadataId":"8053fc79392e42d88ad635e8b15b9328"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"code","metadataId":"5aabfe54060e499c8b70eea08a0176af"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"success","metadataId":"b71bc3b3fd3546babb5a9cdb7e3ad63d"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Object","fieldName":"data","metadataId":"98686575660f4cb88cd88ac0a91278c6"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600469737474', N'guns', N'guns$sys_role$add', N'添加系统', N'guns', N'SysRoleController', N'add', N'SysRole', N'系统角色管理', N'172.27.128.1', N'N', N'/sysRole/add', N'POST', N'Y', N'Y', N'Set["add"]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"roleId","groupValidationMessage":{"@type":"java.util.HashMap","grantMenuButton":Set["roleId不能为空"],"edit":Set["roleId不能为空"],"updateStatus":Set["roleId不能为空"],"grantDataScope":Set["roleId不能为空"],"grantResource":Set["roleId不能为空"],"detail":Set["roleId不能为空"],"delete":Set["roleId不能为空"]},"metadataId":"7781af59e9064043944e702cf91cadf3"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"List","fieldName":"grantResourceList","groupValidationMessage":{"@type":"java.util.HashMap","grantResource":Set["授权资源不能为空"]},"metadataId":"a564fc0ac7c1416181c7f757fed34966"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"List","fieldName":"grantOrgIdList","metadataId":"abaa452bf8ee412197d0637482eb5d84"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"remark","metadataId":"9dc26e4c3c73492e8354d44071dc2a67"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["TableUniqueValue","NotBlank"],"fieldClassType":"String","fieldName":"roleCode","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["角色编码存在重复","角色编码不能为空"],"edit":Set["角色编码存在重复","角色编码不能为空"]},"metadataId":"eb3daa1600dc4c98a0378ddd9b0ccefb"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"roleTypeCode","metadataId":"be5deee6e5aa49f0894c3775ffa1da04"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Integer","fieldName":"statusFlag","metadataId":"12b0cc72868d465588e1e3a26b2027f1"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"List","fieldName":"grantMenuButtonIdList","groupValidationMessage":{"@type":"java.util.HashMap","grantMenuButton":Set["授权菜单按钮Id不能为空"]},"metadataId":"f0e462b8cd954ad598a95e2785a2afc9"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"roleName","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["角色名称不能为空"],"edit":Set["角色名称不能为空"]},"metadataId":"e03d4c2b167c41b0a51f8f5d98efe9e9"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["Null","NotNull"],"fieldClassType":"Integer","fieldName":"dataScopeType","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["数据范围类型应该为空"],"edit":Set["数据范围类型应该为空"],"grantDataScope":Set["数据范围类型不能为空"]},"metadataId":"84b647fa73374efd8c58f85bae25769f"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"roleSystemFlag","metadataId":"a19cc9327f9c4bc28ddeadaa1fd24cdc"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"List","fieldName":"grantMenuIdList","groupValidationMessage":{"@type":"java.util.HashMap","grantMenuButton":Set["授权菜单Id不能为空"]},"metadataId":"ad8b2c82a1414964982ff591354b3bfb"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"BigDecimal","fieldName":"roleSort","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["排序不能为空"],"edit":Set["排序不能为空"]},"metadataId":"67e999fb943c40d5949fe1ad7238190d"}]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"success","metadataId":"41f6ab69f6db4b08ab349fd44cf9596c"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"message","metadataId":"d53af02db07548dd824cd62b9af8fb2a"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Object","fieldName":"data","metadataId":"49d705ccf9514e2fae4521b9131fd36d"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"code","metadataId":"853b17a1a5464e8280bd53fe246ed444"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600469737475', N'guns', N'guns$sys_role$edit', N'角色编辑', N'guns', N'SysRoleController', N'edit', N'SysRole', N'系统角色管理', N'172.27.128.1', N'N', N'/sysRole/edit', N'POST', N'Y', N'Y', N'Set["edit"]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"roleId","groupValidationMessage":{"@type":"java.util.HashMap","grantMenuButton":Set["roleId不能为空"],"edit":Set["roleId不能为空"],"updateStatus":Set["roleId不能为空"],"grantDataScope":Set["roleId不能为空"],"grantResource":Set["roleId不能为空"],"detail":Set["roleId不能为空"],"delete":Set["roleId不能为空"]},"metadataId":"af090fd253c54e9cb77c586ddbdb33de"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"roleTypeCode","metadataId":"443607c9c5404f1a82ececac395c49e6"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"roleName","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["角色名称不能为空"],"edit":Set["角色名称不能为空"]},"metadataId":"0f7d4153ddab4a5aa5e0a969d8b207b8"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"roleSystemFlag","metadataId":"08710e4545364a9797d324dee93069d2"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"List","fieldName":"grantResourceList","groupValidationMessage":{"@type":"java.util.HashMap","grantResource":Set["授权资源不能为空"]},"metadataId":"c51d0eaff07348ad9a515f96c976b128"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"List","fieldName":"grantOrgIdList","metadataId":"7483e8cf34fb48ccae5ef5f7015874fc"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"List","fieldName":"grantMenuIdList","groupValidationMessage":{"@type":"java.util.HashMap","grantMenuButton":Set["授权菜单Id不能为空"]},"metadataId":"30c4942a96aa479d8c7376052b23dfed"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"BigDecimal","fieldName":"roleSort","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["排序不能为空"],"edit":Set["排序不能为空"]},"metadataId":"84684dc4463e4a2e8295716b688292b1"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"List","fieldName":"grantMenuButtonIdList","groupValidationMessage":{"@type":"java.util.HashMap","grantMenuButton":Set["授权菜单按钮Id不能为空"]},"metadataId":"2d2ea4159c124c58aec2cc1f57a6b2b9"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["Null","NotNull"],"fieldClassType":"Integer","fieldName":"dataScopeType","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["数据范围类型应该为空"],"edit":Set["数据范围类型应该为空"],"grantDataScope":Set["数据范围类型不能为空"]},"metadataId":"bed0d997d71d43e68078c43b44e6f1a1"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["TableUniqueValue","NotBlank"],"fieldClassType":"String","fieldName":"roleCode","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["角色编码存在重复","角色编码不能为空"],"edit":Set["角色编码存在重复","角色编码不能为空"]},"metadataId":"0beed3ad942c441c880324a08d61fd4d"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Integer","fieldName":"statusFlag","metadataId":"0ad82ebaab6441949faa90198792b63c"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"remark","metadataId":"f4f9b36c077f4b49a926c9c6955e71aa"}]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"code","metadataId":"2624c41e02684f0dad5157418fc8452b"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"success","metadataId":"3a69477df61e42448e93d5d45ae825cb"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Object","fieldName":"data","metadataId":"dc725171753d48fcbb77d4952fdd1e8a"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"message","metadataId":"804ca3ad5a03472cad3bcaf56f4107ae"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600473931778', N'guns', N'guns$sys_role$page', N'查询角色', N'guns', N'SysRoleController', N'page', N'SysRole', N'系统角色管理', N'172.27.128.1', N'N', N'/sysRole/page', N'GET', N'Y', N'Y', NULL, N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"roleId","groupValidationMessage":{"@type":"java.util.HashMap","grantMenuButton":Set["roleId不能为空"],"edit":Set["roleId不能为空"],"updateStatus":Set["roleId不能为空"],"grantDataScope":Set["roleId不能为空"],"grantResource":Set["roleId不能为空"],"detail":Set["roleId不能为空"],"delete":Set["roleId不能为空"]},"metadataId":"cc7495f15e7d472cbf49e9dd33c117a3"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"BigDecimal","fieldName":"roleSort","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["排序不能为空"],"edit":Set["排序不能为空"]},"metadataId":"549d4b31209e412985e8097afd11fd4e"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"roleTypeCode","metadataId":"7de38c88f01e4e7286f54514ce2befc9"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"roleSystemFlag","metadataId":"95f6a347a28d4be492bed4fbba21d730"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"roleName","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["角色名称不能为空"],"edit":Set["角色名称不能为空"]},"metadataId":"8fc73792e4b14b96800e301fd028fc1e"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Integer","fieldName":"statusFlag","metadataId":"294a9c5849754130940634a3362365c6"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"List","fieldName":"grantOrgIdList","metadataId":"d98f0408c0084edeb98bc6151622980b"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"List","fieldName":"grantMenuIdList","groupValidationMessage":{"@type":"java.util.HashMap","grantMenuButton":Set["授权菜单Id不能为空"]},"metadataId":"28f4d7723768416faab6e859736f4fa9"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"List","fieldName":"grantMenuButtonIdList","groupValidationMessage":{"@type":"java.util.HashMap","grantMenuButton":Set["授权菜单按钮Id不能为空"]},"metadataId":"f0dba4acd42d42ea86d40298a73f292d"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"List","fieldName":"grantResourceList","groupValidationMessage":{"@type":"java.util.HashMap","grantResource":Set["授权资源不能为空"]},"metadataId":"df787aee9f06479a89b306313d8a767d"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["Null","NotNull"],"fieldClassType":"Integer","fieldName":"dataScopeType","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["数据范围类型应该为空"],"edit":Set["数据范围类型应该为空"],"grantDataScope":Set["数据范围类型不能为空"]},"metadataId":"0ba2acc6dec045d3bb39eda3a0140eaf"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["TableUniqueValue","NotBlank"],"fieldClassType":"String","fieldName":"roleCode","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["角色编码存在重复","角色编码不能为空"],"edit":Set["角色编码存在重复","角色编码不能为空"]},"metadataId":"748dafb09b9b4e36bb84cd0e33e14c1f"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"remark","metadataId":"69720a9a18344efeaf2a43d9f99a4890"}]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"code","metadataId":"f84b261629d54834b7f51b93236a96eb"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Object","fieldName":"data","metadataId":"8c93e1b28a6d497799537679b7eed001"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"success","metadataId":"fe5f0968a18f4dd69290c4fd3134280e"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"message","metadataId":"851eb3ad7cb34763bced4a61e62ec775"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600473931779', N'guns', N'guns$sys_role$grant_resource', N'角色授权资源', N'guns', N'SysRoleController', N'grantResource', N'SysRole', N'系统角色管理', N'172.27.128.1', N'N', N'/sysRole/grantResource', N'POST', N'Y', N'Y', N'Set["grantResource"]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"List","fieldName":"grantMenuButtonIdList","groupValidationMessage":{"@type":"java.util.HashMap","grantMenuButton":Set["授权菜单按钮Id不能为空"]},"metadataId":"013f9f1c72f74b149511e03c75b60847"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"List","fieldName":"grantMenuIdList","groupValidationMessage":{"@type":"java.util.HashMap","grantMenuButton":Set["授权菜单Id不能为空"]},"metadataId":"2c6978e5b43f4f06a3fceeef6dfa37f4"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"roleSystemFlag","metadataId":"65977e615e5240e5955dc4a876636616"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"remark","metadataId":"b8eb3452f27849319545879d0b030c85"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"List","fieldName":"grantOrgIdList","metadataId":"d9e83a5791d24ca285d91934b02893fa"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"roleId","groupValidationMessage":{"@type":"java.util.HashMap","grantMenuButton":Set["roleId不能为空"],"edit":Set["roleId不能为空"],"updateStatus":Set["roleId不能为空"],"grantDataScope":Set["roleId不能为空"],"grantResource":Set["roleId不能为空"],"detail":Set["roleId不能为空"],"delete":Set["roleId不能为空"]},"metadataId":"439867242aba4ed2a0532dc6ac1969e2"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"roleTypeCode","metadataId":"9854a52eef7c46879e73252e40146879"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"List","fieldName":"grantResourceList","groupValidationMessage":{"@type":"java.util.HashMap","grantResource":Set["授权资源不能为空"]},"metadataId":"8b6f36188aaa4a7b96e704e45998e6d7"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"BigDecimal","fieldName":"roleSort","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["排序不能为空"],"edit":Set["排序不能为空"]},"metadataId":"cb153c0f2628490a920b7b59ec1c6937"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"roleName","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["角色名称不能为空"],"edit":Set["角色名称不能为空"]},"metadataId":"bc02464e00c84c9cbdc3a3e70bd32187"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Integer","fieldName":"statusFlag","metadataId":"40abf373203e47b08277afeb285a3ba0"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["TableUniqueValue","NotBlank"],"fieldClassType":"String","fieldName":"roleCode","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["角色编码存在重复","角色编码不能为空"],"edit":Set["角色编码存在重复","角色编码不能为空"]},"metadataId":"22f2ef7a8e4e4f35a239744addd87b31"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["Null","NotNull"],"fieldClassType":"Integer","fieldName":"dataScopeType","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["数据范围类型应该为空"],"edit":Set["数据范围类型应该为空"],"grantDataScope":Set["数据范围类型不能为空"]},"metadataId":"c245f8b9aeb548018704a935ed8f5313"}]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"code","metadataId":"d93d393c529b4822b4c205049c652940"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Object","fieldName":"data","metadataId":"a4963119082742489136d88c55b07bfe"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"message","metadataId":"6fa81aa788684340ad7f0d0857edb084"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"success","metadataId":"608783b6d65341bb92815719faaf378c"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600482320385', N'guns', N'guns$sys_role$detail', N'角色查看', N'guns', N'SysRoleController', N'detail', N'SysRole', N'系统角色管理', N'172.27.128.1', N'N', N'/sysRole/detail', N'GET', N'Y', N'Y', N'Set["detail"]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"roleId","groupValidationMessage":{"@type":"java.util.HashMap","grantMenuButton":Set["roleId不能为空"],"edit":Set["roleId不能为空"],"updateStatus":Set["roleId不能为空"],"grantDataScope":Set["roleId不能为空"],"grantResource":Set["roleId不能为空"],"detail":Set["roleId不能为空"],"delete":Set["roleId不能为空"]},"metadataId":"8aa1687ec0b84c44b857ddf82d9b0e37"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"List","fieldName":"grantMenuIdList","groupValidationMessage":{"@type":"java.util.HashMap","grantMenuButton":Set["授权菜单Id不能为空"]},"metadataId":"481f14c9a0f24ba5a99ac26a918d258f"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"List","fieldName":"grantOrgIdList","metadataId":"1d73c265c2994a349b681ff15dc812d5"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"roleSystemFlag","metadataId":"d907196f03384d53bc5a9b3c25d875ad"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"BigDecimal","fieldName":"roleSort","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["排序不能为空"],"edit":Set["排序不能为空"]},"metadataId":"a071bda9c4a04a5ab7f9bd584a35f694"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"roleTypeCode","metadataId":"883c3292e67548c49d8087f9cb40880f"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"List","fieldName":"grantMenuButtonIdList","groupValidationMessage":{"@type":"java.util.HashMap","grantMenuButton":Set["授权菜单按钮Id不能为空"]},"metadataId":"86af8a907fb143d89e28281164b4c817"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"roleName","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["角色名称不能为空"],"edit":Set["角色名称不能为空"]},"metadataId":"72fa77ce1cf44e568a8291b33e0f5969"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["TableUniqueValue","NotBlank"],"fieldClassType":"String","fieldName":"roleCode","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["角色编码存在重复","角色编码不能为空"],"edit":Set["角色编码存在重复","角色编码不能为空"]},"metadataId":"37a093c8589a4196893c4d7cdee38679"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Integer","fieldName":"statusFlag","metadataId":"a86dd86ca4964ff6bf32d6fff5ccd55c"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"remark","metadataId":"cf09c4f26f9748ee92a7c8c230f0764b"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["Null","NotNull"],"fieldClassType":"Integer","fieldName":"dataScopeType","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["数据范围类型应该为空"],"edit":Set["数据范围类型应该为空"],"grantDataScope":Set["数据范围类型不能为空"]},"metadataId":"2648de0eb0704c8381def03241ba8b2b"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"List","fieldName":"grantResourceList","groupValidationMessage":{"@type":"java.util.HashMap","grantResource":Set["授权资源不能为空"]},"metadataId":"0070b921f537438789422485d4cfc8dc"}]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"success","metadataId":"9bab701943214d81b1e6ef90c45a5006"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"code","metadataId":"2c9da51d26334b3aa6a5b4376f0cd0a3"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Object","fieldName":"data","metadataId":"ba65ddcc6edc4f08a521c7853383d8ce"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"message","metadataId":"98651f764df247bbaecaeb1ab027432d"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600482320386', N'guns', N'guns$sys_role$grant_data', N'设置角色绑定的数据范围类型和数据范围', N'guns', N'SysRoleController', N'grantData', N'SysRole', N'系统角色管理', N'172.27.128.1', N'N', N'/sysRole/grantDataScope', N'POST', N'Y', N'Y', N'Set["grantDataScope"]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"remark","metadataId":"e2c3e894592f437896537e3a9c9fe2db"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Integer","fieldName":"statusFlag","metadataId":"a5c14e554d5043b8bee189bc353e9fdf"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["Null","NotNull"],"fieldClassType":"Integer","fieldName":"dataScopeType","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["数据范围类型应该为空"],"edit":Set["数据范围类型应该为空"],"grantDataScope":Set["数据范围类型不能为空"]},"metadataId":"58ad2968e5ee4074a58bbb4b539fd74c"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"List","fieldName":"grantResourceList","groupValidationMessage":{"@type":"java.util.HashMap","grantResource":Set["授权资源不能为空"]},"metadataId":"f2eb3aa2f63b4f1da425f97ada917683"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"List","fieldName":"grantMenuIdList","groupValidationMessage":{"@type":"java.util.HashMap","grantMenuButton":Set["授权菜单Id不能为空"]},"metadataId":"a38019c117c64b63829fe2bdb8cd48aa"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["TableUniqueValue","NotBlank"],"fieldClassType":"String","fieldName":"roleCode","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["角色编码存在重复","角色编码不能为空"],"edit":Set["角色编码存在重复","角色编码不能为空"]},"metadataId":"be0dc11db1cb4c8dbc5b54a8d35b6b88"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"List","fieldName":"grantMenuButtonIdList","groupValidationMessage":{"@type":"java.util.HashMap","grantMenuButton":Set["授权菜单按钮Id不能为空"]},"metadataId":"9dbadb007729419fb6e5922699b83a9b"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"roleSystemFlag","metadataId":"25989dd05017470888b81358a8ecf030"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"List","fieldName":"grantOrgIdList","metadataId":"d939d719c34348a4971d8fab08a2656b"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"roleName","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["角色名称不能为空"],"edit":Set["角色名称不能为空"]},"metadataId":"1db1d94f975e43cf9e4cff2088c16cb3"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"roleId","groupValidationMessage":{"@type":"java.util.HashMap","grantMenuButton":Set["roleId不能为空"],"edit":Set["roleId不能为空"],"updateStatus":Set["roleId不能为空"],"grantDataScope":Set["roleId不能为空"],"grantResource":Set["roleId不能为空"],"detail":Set["roleId不能为空"],"delete":Set["roleId不能为空"]},"metadataId":"60a2cdb451bb4f8fac06d30fd2ff4b05"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"roleTypeCode","metadataId":"ac4eaeea665e410f815e232318964f5d"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"BigDecimal","fieldName":"roleSort","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["排序不能为空"],"edit":Set["排序不能为空"]},"metadataId":"9145046ec1a54a23bc485194f5eef010"}]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Object","fieldName":"data","metadataId":"fb5023218083434d866b87ba7478f76c"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"code","metadataId":"d8987e583b6d4256a158642ec20ce2b3"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"success","metadataId":"356d8734209a41759035a391802fc574"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"message","metadataId":"4d8422fb0c164888944a645847bea817"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600482320387', N'guns', N'guns$sys_role$get_role_data_scope', N'角色拥有数据', N'guns', N'SysRoleController', N'getRoleDataScope', N'SysRole', N'系统角色管理', N'172.27.128.1', N'N', N'/sysRole/getRoleDataScope', N'GET', N'Y', N'Y', N'Set["detail"]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"roleSystemFlag","metadataId":"50e8af7a576a4d1494c7295b36a589f0"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Integer","fieldName":"statusFlag","metadataId":"3c66462a8f304694b655d3ab00c8b5e8"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"roleId","groupValidationMessage":{"@type":"java.util.HashMap","grantMenuButton":Set["roleId不能为空"],"edit":Set["roleId不能为空"],"updateStatus":Set["roleId不能为空"],"grantDataScope":Set["roleId不能为空"],"grantResource":Set["roleId不能为空"],"detail":Set["roleId不能为空"],"delete":Set["roleId不能为空"]},"metadataId":"148ab694eb15452d80d5e26a34854da3"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["TableUniqueValue","NotBlank"],"fieldClassType":"String","fieldName":"roleCode","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["角色编码存在重复","角色编码不能为空"],"edit":Set["角色编码存在重复","角色编码不能为空"]},"metadataId":"475af42af1e54e0bb6413752269ceba0"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["Null","NotNull"],"fieldClassType":"Integer","fieldName":"dataScopeType","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["数据范围类型应该为空"],"edit":Set["数据范围类型应该为空"],"grantDataScope":Set["数据范围类型不能为空"]},"metadataId":"6c58b0da53f7455ab1b795feee5d6b5b"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"List","fieldName":"grantResourceList","groupValidationMessage":{"@type":"java.util.HashMap","grantResource":Set["授权资源不能为空"]},"metadataId":"05fcda85f2094daab9fa657539847ffe"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"List","fieldName":"grantOrgIdList","metadataId":"4400ab6c8e7b4f479695064fbd1d1e21"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"roleName","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["角色名称不能为空"],"edit":Set["角色名称不能为空"]},"metadataId":"d020ec3782f0479abd0d5f59ce18f122"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"List","fieldName":"grantMenuIdList","groupValidationMessage":{"@type":"java.util.HashMap","grantMenuButton":Set["授权菜单Id不能为空"]},"metadataId":"6adbd10fa167492b9d6d9a8b3a436068"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"remark","metadataId":"88b3b500fbb84fc2bcbdf48d55847569"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"BigDecimal","fieldName":"roleSort","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["排序不能为空"],"edit":Set["排序不能为空"]},"metadataId":"ffde8ec883144e0ba578690713fa9275"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"List","fieldName":"grantMenuButtonIdList","groupValidationMessage":{"@type":"java.util.HashMap","grantMenuButton":Set["授权菜单按钮Id不能为空"]},"metadataId":"155693f0702d48ed83efc4839c4f22dd"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"roleTypeCode","metadataId":"10f83aeeb2e549dab02ea30b96b04539"}]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"code","metadataId":"320c059ff10143ebb79e721eaf504bec"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"message","metadataId":"7c58a795560e47c39e1a8c3300dd0aee"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Object","fieldName":"data","metadataId":"f4db3a98326c4747b38257453fe3db60"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"success","metadataId":"02f7e5025fb045fb92533ed08bc32cea"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600482320388', N'guns', N'guns$sys_role$grant_menu_and_button', N'授权资源', N'guns', N'SysRoleController', N'grantMenuAndButton', N'SysRole', N'系统角色管理', N'172.27.128.1', N'N', N'/sysRole/grantMenuAndButton', N'POST', N'Y', N'Y', N'Set["grantMenuButton"]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"roleId","groupValidationMessage":{"@type":"java.util.HashMap","grantMenuButton":Set["roleId不能为空"],"edit":Set["roleId不能为空"],"updateStatus":Set["roleId不能为空"],"grantDataScope":Set["roleId不能为空"],"grantResource":Set["roleId不能为空"],"detail":Set["roleId不能为空"],"delete":Set["roleId不能为空"]},"metadataId":"b718e703e1f946088f36d6a42dff5748"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"roleTypeCode","metadataId":"e6952262447443569d0eeecbd51e2727"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"List","fieldName":"grantResourceList","groupValidationMessage":{"@type":"java.util.HashMap","grantResource":Set["授权资源不能为空"]},"metadataId":"ec1f0af459c24f1ead1aed424ad97def"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"BigDecimal","fieldName":"roleSort","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["排序不能为空"],"edit":Set["排序不能为空"]},"metadataId":"f230f24ea6c34ecb8a9a1f0536130417"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Integer","fieldName":"statusFlag","metadataId":"951e8eaa23164083b0cfe7ad9140f895"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"roleName","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["角色名称不能为空"],"edit":Set["角色名称不能为空"]},"metadataId":"5321a1bbb8274ef59598dfe8ccc71aa7"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"List","fieldName":"grantMenuIdList","groupValidationMessage":{"@type":"java.util.HashMap","grantMenuButton":Set["授权菜单Id不能为空"]},"metadataId":"9eb8292fe3214c269952b50f24d90ff7"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"remark","metadataId":"3b1161f266e441e7a90eaf474b6c10d1"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"List","fieldName":"grantMenuButtonIdList","groupValidationMessage":{"@type":"java.util.HashMap","grantMenuButton":Set["授权菜单按钮Id不能为空"]},"metadataId":"fcdfeec202a548a0bd7380aef75c7751"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"List","fieldName":"grantOrgIdList","metadataId":"39f1a5e3bc2f41d8a789b2bdd357146f"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["TableUniqueValue","NotBlank"],"fieldClassType":"String","fieldName":"roleCode","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["角色编码存在重复","角色编码不能为空"],"edit":Set["角色编码存在重复","角色编码不能为空"]},"metadataId":"2eef573d07cc4f5d9d9277ced1150541"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["Null","NotNull"],"fieldClassType":"Integer","fieldName":"dataScopeType","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["数据范围类型应该为空"],"edit":Set["数据范围类型应该为空"],"grantDataScope":Set["数据范围类型不能为空"]},"metadataId":"f4216a0c39ce4a4f884fdce84fcee01d"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"roleSystemFlag","metadataId":"a6e8521d029d4a7ebde762398ebf3042"}]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"code","metadataId":"949d6ea7e52a4472899f9f4a83499c17"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Object","fieldName":"data","metadataId":"37dd7b18361c476f896cc5b248fb473a"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"success","metadataId":"67ce5d87a65c458691e123e4bda797ba"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"message","metadataId":"0a57838c36924200976a8aecd085fe76"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600482320389', N'guns', N'guns$sys_role$drop_down', N'角色下拉', N'guns', N'SysRoleController', N'dropDown', N'SysRole', N'系统角色管理', N'172.27.128.1', N'N', N'/sysRole/dropDown', N'GET', N'Y', N'Y', NULL, N'[]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Object","fieldName":"data","metadataId":"89d38a0b12fd437cbe68742f2b50c8ce"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"success","metadataId":"ce5277d1f281416cbb4414c944d74c09"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"message","metadataId":"c503a88fb3114cacb188df0c8e4f0f7d"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"code","metadataId":"36dbb14fc7e84dd5a1e57e1f595f9847"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600490708994', N'guns', N'guns$sys_role$get_role_menus', N'角色拥有菜单', N'guns', N'SysRoleController', N'getRoleMenus', N'SysRole', N'系统角色管理', N'172.27.128.1', N'N', N'/sysRole/getRoleMenus', N'GET', N'Y', N'Y', N'Set["detail"]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["TableUniqueValue","NotBlank"],"fieldClassType":"String","fieldName":"roleCode","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["角色编码存在重复","角色编码不能为空"],"edit":Set["角色编码存在重复","角色编码不能为空"]},"metadataId":"0a7b15aa7ef74acbb4385f381ea61b5f"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"BigDecimal","fieldName":"roleSort","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["排序不能为空"],"edit":Set["排序不能为空"]},"metadataId":"d65fad8928484b76a70f96838a4c6478"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"List","fieldName":"grantMenuButtonIdList","groupValidationMessage":{"@type":"java.util.HashMap","grantMenuButton":Set["授权菜单按钮Id不能为空"]},"metadataId":"6045531b2e84420885ec6db8ee6a23fa"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"List","fieldName":"grantOrgIdList","metadataId":"e2900650dec143308bf16880fd748b39"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"roleTypeCode","metadataId":"04eeb3f9f1c94b60a16caab5096c7da4"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"roleName","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["角色名称不能为空"],"edit":Set["角色名称不能为空"]},"metadataId":"5ab9f0ad0c624c46b462d18d886b01e2"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"roleSystemFlag","metadataId":"9ef89bcb04684179b2800e2be3c1029a"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["Null","NotNull"],"fieldClassType":"Integer","fieldName":"dataScopeType","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["数据范围类型应该为空"],"edit":Set["数据范围类型应该为空"],"grantDataScope":Set["数据范围类型不能为空"]},"metadataId":"1d05769e78bc4101ac37ea4cb5c9471a"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"remark","metadataId":"052f8f6658874388a5809c6823e6f99a"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"List","fieldName":"grantMenuIdList","groupValidationMessage":{"@type":"java.util.HashMap","grantMenuButton":Set["授权菜单Id不能为空"]},"metadataId":"0b36c8d1c7c24704826140badedf687a"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"List","fieldName":"grantResourceList","groupValidationMessage":{"@type":"java.util.HashMap","grantResource":Set["授权资源不能为空"]},"metadataId":"031ebbc031fa4e8d9b9dd7fb1a531579"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Integer","fieldName":"statusFlag","metadataId":"728003169a8b49c2b8d296914c174457"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"roleId","groupValidationMessage":{"@type":"java.util.HashMap","grantMenuButton":Set["roleId不能为空"],"edit":Set["roleId不能为空"],"updateStatus":Set["roleId不能为空"],"grantDataScope":Set["roleId不能为空"],"grantResource":Set["roleId不能为空"],"detail":Set["roleId不能为空"],"delete":Set["roleId不能为空"]},"metadataId":"c99088fd20374595bf82556f26e9f77c"}]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"success","metadataId":"5c4588d24bc7445e8420b7e02fdb298f"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"message","metadataId":"bbed066074df4eef8c5267a6c8bb5ea1"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Object","fieldName":"data","metadataId":"80b3043ecbd64ca68664206a90e93c6b"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"code","metadataId":"0de9a87609a745e19bc8aa17bf8392fc"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600494903297', N'guns', N'guns$data_source_view$index_view', N'多数据源列表界面', N'guns', N'DataSourceViewController', N'indexView', N'DataSourceView', N'多数据源界面', N'172.27.128.1', N'Y', N'/view/datasource', N'GET', N'Y', N'Y', NULL, N'[]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Comparator","fieldName":"CASE_INSENSITIVE_ORDER","metadataId":"6c5b3455afa840b5b4f2673c7432696e"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"long","fieldName":"serialVersionUID","metadataId":"955761221b3147e780d5c0bd2ac7ea1e"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"char[]","fieldName":"value","metadataId":"ba8efc3d3feb4c3789dec05d33f558c2"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"int","fieldName":"hash","metadataId":"5ab71dc88016435da9851a2e680d7674"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"ObjectStreamField[]","fieldName":"serialPersistentFields","metadataId":"98b675dc690d47b4857e3f50829e6f73"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600494903298', N'guns', N'guns$data_source_view$add_view', N'多数据源新增界面', N'guns', N'DataSourceViewController', N'addView', N'DataSourceView', N'多数据源界面', N'172.27.128.1', N'Y', N'/view/datasource/add', N'GET', N'Y', N'Y', NULL, N'[]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"char[]","fieldName":"value","metadataId":"7c1b3c68c79d4667a2872d4f2eccec81"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Comparator","fieldName":"CASE_INSENSITIVE_ORDER","metadataId":"4ae54c5f7df84723811ff9a716d19f86"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"long","fieldName":"serialVersionUID","metadataId":"7458e9d33acc48069ef99bd10781931e"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"ObjectStreamField[]","fieldName":"serialPersistentFields","metadataId":"6ca917151a1047e498e8efa14e208802"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"int","fieldName":"hash","metadataId":"8ec5c52118ef4097a0a57ec490afed8a"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600494903299', N'guns', N'guns$dict$detail', N'获取字典详情', N'guns', N'DictController', N'detail', N'Dict', N'字典详情管理', N'172.27.128.1', N'N', N'/dict/detail', N'GET', N'Y', N'N', N'Set["detail"]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"dictEncode","metadataId":"9dd65d31dbbe41389cd278ac59f45014"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"dictId","groupValidationMessage":{"@type":"java.util.HashMap","edit":Set["id不能为空"],"updateStatus":Set["id不能为空"],"detail":Set["id不能为空"],"delete":Set["id不能为空"]},"metadataId":"4928351b5a484426a7d26d4a5777da71"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Long","fieldName":"dictTypeId","metadataId":"8de99905b4734065a1a870a7348c3375"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"dictNamePinYin","metadataId":"3dd57ad5cd814df0a9caf3b9f49db1e8"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["StatusValue","NotNull"],"fieldClassType":"Integer","fieldName":"statusFlag","groupValidationMessage":{"@type":"java.util.HashMap","updateStatus":Set["不正确的状态标识","状态不能为空"]},"metadataId":"09f14fe8aea644fcbe0131b428e5fd29"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["TableUniqueValue","NotBlank"],"fieldClassType":"String","fieldName":"dictCode","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["字典编码存在重复","字典编码不能为空"],"edit":Set["字典编码存在重复","字典编码不能为空"],"validateAvailable":Set["字典编码不能为空"]},"metadataId":"619a6a7f12dc4500a43fe0666ee808d6"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["TableUniqueValue","NotBlank"],"fieldClassType":"String","fieldName":"dictName","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["字典名称不能为空","字典名称存在重复"],"edit":Set["字典名称不能为空","字典名称存在重复"]},"metadataId":"4a6114cef45d4d7b9b95ba94232c2c89"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"dictShortName","metadataId":"4dcf351ef15445d5b371a3cc9789a62e"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"dictShortCode","metadataId":"bdf34c874c064a63a9556371e488b25a"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"dictPids","metadataId":"4a66216955e34128997a90100355a1de"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"dictTypeCode","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["字典类型编码不能为空"],"edit":Set["字典类型编码不能为空"],"treeList":Set["字典类型编码不能为空"],"dictZTree":Set["字典类型编码不能为空"]},"metadataId":"065462e4dc7346a8ad105281690fc866"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"BigDecimal","fieldName":"dictSort","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["排序不能为空"],"edit":Set["排序不能为空"]},"metadataId":"461a8f57cb8944cfb3d0d06c3c491f05"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Long","fieldName":"dictParentId","metadataId":"a00c604646c24507b241cdca91c183c3"}]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"code","metadataId":"ca43c82a4e3047ba87bffbcc7ec1b6b9"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"success","metadataId":"c732ff84ecbf490bba36868e8d96ab01"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Object","fieldName":"data","metadataId":"dc757047ce4d40e3a67e5dc7a382c253"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"message","metadataId":"b7cd4fa7bc8b47e0a3c4dfdc79386154"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600503291905', N'guns', N'guns$dict$add', N'添加字典', N'guns', N'DictController', N'add', N'Dict', N'字典详情管理', N'172.27.128.1', N'N', N'/dict/add', N'POST', N'Y', N'N', N'Set["add"]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"dictPids","metadataId":"02b244fc145545bbb1156e27799a64ad"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Long","fieldName":"dictParentId","metadataId":"01ec8f856db24672a7b9d05db28183f2"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"BigDecimal","fieldName":"dictSort","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["排序不能为空"],"edit":Set["排序不能为空"]},"metadataId":"f9a11e37309c4504a163557f4bbb8b78"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"dictId","groupValidationMessage":{"@type":"java.util.HashMap","edit":Set["id不能为空"],"updateStatus":Set["id不能为空"],"detail":Set["id不能为空"],"delete":Set["id不能为空"]},"metadataId":"1cd7db8a881d4b17a4a25073710986cf"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"dictNamePinYin","metadataId":"dd3a034004f746ee8de4e3daa994c4a9"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["TableUniqueValue","NotBlank"],"fieldClassType":"String","fieldName":"dictName","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["字典名称不能为空","字典名称存在重复"],"edit":Set["字典名称不能为空","字典名称存在重复"]},"metadataId":"79a01352d1494b999ff92cb52311adff"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Long","fieldName":"dictTypeId","metadataId":"608781b67d394367ac20ef6abc91ccac"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"dictTypeCode","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["字典类型编码不能为空"],"edit":Set["字典类型编码不能为空"],"treeList":Set["字典类型编码不能为空"],"dictZTree":Set["字典类型编码不能为空"]},"metadataId":"f3d1acf7e80646bc83c2894175aa6bd8"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["StatusValue","NotNull"],"fieldClassType":"Integer","fieldName":"statusFlag","groupValidationMessage":{"@type":"java.util.HashMap","updateStatus":Set["不正确的状态标识","状态不能为空"]},"metadataId":"cfdea193660c4f3088c68c4b9a461982"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"dictEncode","metadataId":"59d432279a3e4da8b5b8f8ccd08372a6"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["TableUniqueValue","NotBlank"],"fieldClassType":"String","fieldName":"dictCode","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["字典编码存在重复","字典编码不能为空"],"edit":Set["字典编码存在重复","字典编码不能为空"],"validateAvailable":Set["字典编码不能为空"]},"metadataId":"cc4f69d09dd244e98cf9e913e7551093"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"dictShortName","metadataId":"44b5bb628bb44efd8fb84a1dee35d820"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"dictShortCode","metadataId":"0ca256c7608d40469adc74bebdf210fd"}]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Object","fieldName":"data","metadataId":"94f1ce699e504295ae8c0bce47fd18fc"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"message","metadataId":"13a26ad6d66149c8b77a24724bb8580f"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"success","metadataId":"cbeda3d518804b00b4ce7d8ba2b8f071"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"code","metadataId":"7d70b2da735e49f5903450a31cab4a2c"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600503291906', N'guns', N'guns$dict$get_config_group_page', N'获取系统配置分组字典列表', N'guns', N'DictController', N'getConfigGroupPage', N'Dict', N'字典详情管理', N'172.27.128.1', N'N', N'/dict/getConfigGroupPage', N'GET', N'Y', N'N', NULL, N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"dictShortCode","metadataId":"77141e332bc44fdd9b95829e69426332"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"dictNamePinYin","metadataId":"f44b23a428454c918ad6e93ecbb1c679"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"dictShortName","metadataId":"996a831741ab4ff2865480e7740fb681"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"BigDecimal","fieldName":"dictSort","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["排序不能为空"],"edit":Set["排序不能为空"]},"metadataId":"2692337e5c4a4b1285221dcff0288f7d"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["TableUniqueValue","NotBlank"],"fieldClassType":"String","fieldName":"dictName","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["字典名称不能为空","字典名称存在重复"],"edit":Set["字典名称不能为空","字典名称存在重复"]},"metadataId":"1859befde5f14005b30a9369b3d9e537"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"dictTypeCode","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["字典类型编码不能为空"],"edit":Set["字典类型编码不能为空"],"treeList":Set["字典类型编码不能为空"],"dictZTree":Set["字典类型编码不能为空"]},"metadataId":"badfa9ff217346b69064cce6ff7f952d"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["TableUniqueValue","NotBlank"],"fieldClassType":"String","fieldName":"dictCode","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["字典编码存在重复","字典编码不能为空"],"edit":Set["字典编码存在重复","字典编码不能为空"],"validateAvailable":Set["字典编码不能为空"]},"metadataId":"4f85085ee33f4628a23c1e4e3f53f929"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Long","fieldName":"dictParentId","metadataId":"5bb792c9018b418e9c6be57c9d751480"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"dictPids","metadataId":"b6a050fe0f1b4bbab3c267fc5230be5f"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Long","fieldName":"dictTypeId","metadataId":"3cb8790b3e7247ca81f0864fa5de8bad"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"dictId","groupValidationMessage":{"@type":"java.util.HashMap","edit":Set["id不能为空"],"updateStatus":Set["id不能为空"],"detail":Set["id不能为空"],"delete":Set["id不能为空"]},"metadataId":"96e2135d174840ad9f7b58a8927a91f2"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"dictEncode","metadataId":"aef164f7b9604ac6854e02edadb51f03"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["StatusValue","NotNull"],"fieldClassType":"Integer","fieldName":"statusFlag","groupValidationMessage":{"@type":"java.util.HashMap","updateStatus":Set["不正确的状态标识","状态不能为空"]},"metadataId":"8f2d8a032a09420cb72ddbbc0ae3d264"}]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"message","metadataId":"92348dc4fb0c4b6d8f5f3137600f7145"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"success","metadataId":"ff870e157b02433d835dc54e9f0940db"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Object","fieldName":"data","metadataId":"4ec8faf1c0c341deab4cce014438422d"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"code","metadataId":"eb7e5a15ab4648b99eb7e648c1fd91a3"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600503291907', N'guns', N'guns$dict$list', N'获取字典列表', N'guns', N'DictController', N'list', N'Dict', N'字典详情管理', N'172.27.128.1', N'N', N'/dict/list', N'GET', N'Y', N'N', NULL, N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"dictNamePinYin","metadataId":"cf7f7b7f05424e70ad8fbb6da035aea7"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"dictEncode","metadataId":"3fa4947167f84bacbfe6a763ec4b71b5"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"BigDecimal","fieldName":"dictSort","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["排序不能为空"],"edit":Set["排序不能为空"]},"metadataId":"ea5a38d4d5914caabf65c6ed1b3e6241"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"dictTypeCode","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["字典类型编码不能为空"],"edit":Set["字典类型编码不能为空"],"treeList":Set["字典类型编码不能为空"],"dictZTree":Set["字典类型编码不能为空"]},"metadataId":"7ffb7fc37827429f86ee3a64b14812f7"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"dictShortName","metadataId":"08b07fe9e52447d2a3cfd0fa4a963cc2"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"dictShortCode","metadataId":"1e41709cb76d4c7ab3544896e22528c0"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["StatusValue","NotNull"],"fieldClassType":"Integer","fieldName":"statusFlag","groupValidationMessage":{"@type":"java.util.HashMap","updateStatus":Set["不正确的状态标识","状态不能为空"]},"metadataId":"5543d428e4764fda9806b0bd7b8f34e0"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Long","fieldName":"dictTypeId","metadataId":"3019841fd1e14bc995b9d6cf8be8891b"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"dictId","groupValidationMessage":{"@type":"java.util.HashMap","edit":Set["id不能为空"],"updateStatus":Set["id不能为空"],"detail":Set["id不能为空"],"delete":Set["id不能为空"]},"metadataId":"6d4d49397dad4a41b6d234d4d4c7e206"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Long","fieldName":"dictParentId","metadataId":"94444559e2a244c9a3824baca5667a51"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["TableUniqueValue","NotBlank"],"fieldClassType":"String","fieldName":"dictName","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["字典名称不能为空","字典名称存在重复"],"edit":Set["字典名称不能为空","字典名称存在重复"]},"metadataId":"fca0707e38a0490faa599905a9e4dde8"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["TableUniqueValue","NotBlank"],"fieldClassType":"String","fieldName":"dictCode","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["字典编码存在重复","字典编码不能为空"],"edit":Set["字典编码存在重复","字典编码不能为空"],"validateAvailable":Set["字典编码不能为空"]},"metadataId":"20d89d145807493c9fbbf3986cf5dbba"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"dictPids","metadataId":"620b9c22332c4d648d0f6a4139cc8890"}]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"message","metadataId":"1dadd4e7dac04ed1901c6e77096b0c20"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Object","fieldName":"data","metadataId":"93e2a16d08a04f21b7a8a4ad689d79eb"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"success","metadataId":"bb9456c754ce462b80cc20704722eeee"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"code","metadataId":"234d906a076e490ca1e3319eee17187b"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600511680514', N'guns', N'guns$dict$edit', N'修改字典', N'guns', N'DictController', N'edit', N'Dict', N'字典详情管理', N'172.27.128.1', N'N', N'/dict/edit', N'POST', N'Y', N'N', N'Set["edit"]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"dictId","groupValidationMessage":{"@type":"java.util.HashMap","edit":Set["id不能为空"],"updateStatus":Set["id不能为空"],"detail":Set["id不能为空"],"delete":Set["id不能为空"]},"metadataId":"ba552b832c2f4ef8b08bdecce661d8f6"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["TableUniqueValue","NotBlank"],"fieldClassType":"String","fieldName":"dictCode","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["字典编码存在重复","字典编码不能为空"],"edit":Set["字典编码存在重复","字典编码不能为空"],"validateAvailable":Set["字典编码不能为空"]},"metadataId":"9caa8e24a8cb4dfeb7ff7590a9a619c9"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Long","fieldName":"dictParentId","metadataId":"05e168f12231419ea7392ebc2b547bd7"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"dictNamePinYin","metadataId":"64e43ade5ff240eaadd7885c0d64d40c"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"dictShortName","metadataId":"254c62c6d9e14aaab673cd145fed2fe9"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"BigDecimal","fieldName":"dictSort","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["排序不能为空"],"edit":Set["排序不能为空"]},"metadataId":"a0fd202bd5bb4023b333c1c198ebe515"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"dictEncode","metadataId":"21688033745f4ac08194a6fbf15891cd"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"dictShortCode","metadataId":"3f8982af33b4405abe1b4436540f9cf0"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"dictPids","metadataId":"d10e97fe3a6740058d7a8c651fa423bd"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"dictTypeCode","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["字典类型编码不能为空"],"edit":Set["字典类型编码不能为空"],"treeList":Set["字典类型编码不能为空"],"dictZTree":Set["字典类型编码不能为空"]},"metadataId":"e8aa9e3fb62b4d1cba20d66860994d4f"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Long","fieldName":"dictTypeId","metadataId":"1046047feaf847ffaa2267643ecdd4b0"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["StatusValue","NotNull"],"fieldClassType":"Integer","fieldName":"statusFlag","groupValidationMessage":{"@type":"java.util.HashMap","updateStatus":Set["不正确的状态标识","状态不能为空"]},"metadataId":"79151151f2ed4c7e8b7030e81b30e75c"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["TableUniqueValue","NotBlank"],"fieldClassType":"String","fieldName":"dictName","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["字典名称不能为空","字典名称存在重复"],"edit":Set["字典名称不能为空","字典名称存在重复"]},"metadataId":"bbbf5f1cfad14ffcbd5f24861d9273e6"}]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Object","fieldName":"data","metadataId":"2eb510da007241eaae013f76fbd9bc5d"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"success","metadataId":"99ea0cd0293247ccb6e950d0ede19b87"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"message","metadataId":"e2ca4d8914ff4ccda917ef036e07724a"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"code","metadataId":"08563af34dd7403ab9eeb3d8eea57694"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600511680515', N'guns', N'guns$dict$page', N'获取字典列表', N'guns', N'DictController', N'page', N'Dict', N'字典详情管理', N'172.27.128.1', N'N', N'/dict/page', N'GET', N'Y', N'N', NULL, N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"dictTypeCode","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["字典类型编码不能为空"],"edit":Set["字典类型编码不能为空"],"treeList":Set["字典类型编码不能为空"],"dictZTree":Set["字典类型编码不能为空"]},"metadataId":"13907374dec747abbfe1f3d1f3092281"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["StatusValue","NotNull"],"fieldClassType":"Integer","fieldName":"statusFlag","groupValidationMessage":{"@type":"java.util.HashMap","updateStatus":Set["不正确的状态标识","状态不能为空"]},"metadataId":"f8f581ecacda49339bcd7df8786bfd32"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Long","fieldName":"dictTypeId","metadataId":"36f62570d2344175a516a729f3769d32"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"dictNamePinYin","metadataId":"bd67bd8c6ebd44819ad0f57e2e88072a"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Long","fieldName":"dictParentId","metadataId":"a74240097da94468907c754c3754fdc4"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"dictEncode","metadataId":"a6aaa474012140968694319452848ac6"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["TableUniqueValue","NotBlank"],"fieldClassType":"String","fieldName":"dictCode","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["字典编码存在重复","字典编码不能为空"],"edit":Set["字典编码存在重复","字典编码不能为空"],"validateAvailable":Set["字典编码不能为空"]},"metadataId":"0cadddc2afe94123b20133f926e0cf6e"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"dictShortName","metadataId":"b5005cf9a6ee4eaeb9c70d4eea66ecf9"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"dictPids","metadataId":"a11ded69ce09419fa10a62c01301a7ed"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"dictId","groupValidationMessage":{"@type":"java.util.HashMap","edit":Set["id不能为空"],"updateStatus":Set["id不能为空"],"detail":Set["id不能为空"],"delete":Set["id不能为空"]},"metadataId":"140c29f3354449329539183816827503"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"dictShortCode","metadataId":"0a7fdcbc94604d7cba3f62c8e7d4635a"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"BigDecimal","fieldName":"dictSort","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["排序不能为空"],"edit":Set["排序不能为空"]},"metadataId":"279640f3581b4e099545081f31f9b830"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["TableUniqueValue","NotBlank"],"fieldClassType":"String","fieldName":"dictName","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["字典名称不能为空","字典名称存在重复"],"edit":Set["字典名称不能为空","字典名称存在重复"]},"metadataId":"26bc84024d294092846cf9b374d8d5b0"}]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"success","metadataId":"bc6375f93a3d4c86bd0137b57127219a"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"code","metadataId":"1a18f60270524f35b7a325e44f53d961"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"message","metadataId":"550106c4025c4732b8d5a1bc00fadb22"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Object","fieldName":"data","metadataId":"c7ac38047f574554a347a0a75fa9b2be"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600511680516', N'guns', N'guns$dict$get_languages_page', N'获取多语言字典列表', N'guns', N'DictController', N'getLanguagesPage', N'Dict', N'字典详情管理', N'172.27.128.1', N'N', N'/dict/getLanguagesPage', N'GET', N'Y', N'N', NULL, N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"dictTypeCode","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["字典类型编码不能为空"],"edit":Set["字典类型编码不能为空"],"treeList":Set["字典类型编码不能为空"],"dictZTree":Set["字典类型编码不能为空"]},"metadataId":"2258ac11b683482d8d26d9018d0cd806"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"dictId","groupValidationMessage":{"@type":"java.util.HashMap","edit":Set["id不能为空"],"updateStatus":Set["id不能为空"],"detail":Set["id不能为空"],"delete":Set["id不能为空"]},"metadataId":"f5f93937416648b596b37e9a8a40ef31"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"dictEncode","metadataId":"c23e2e1e94344ba99b2c55e13f1e5cc4"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"dictNamePinYin","metadataId":"c6974059e433417a814d284334eb2058"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["StatusValue","NotNull"],"fieldClassType":"Integer","fieldName":"statusFlag","groupValidationMessage":{"@type":"java.util.HashMap","updateStatus":Set["不正确的状态标识","状态不能为空"]},"metadataId":"7c128a6fb3ab4f168ec564374aef75d9"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"dictPids","metadataId":"b4e5512065c442e8b9da531b7d50fe2f"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"BigDecimal","fieldName":"dictSort","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["排序不能为空"],"edit":Set["排序不能为空"]},"metadataId":"e10de6b776564c1d865bbf346ae5d258"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["TableUniqueValue","NotBlank"],"fieldClassType":"String","fieldName":"dictCode","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["字典编码存在重复","字典编码不能为空"],"edit":Set["字典编码存在重复","字典编码不能为空"],"validateAvailable":Set["字典编码不能为空"]},"metadataId":"f2b507ea15e14072a2f413d905e27a97"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Long","fieldName":"dictParentId","metadataId":"5daf9792ea4e434bafe6e9e508e15db8"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["TableUniqueValue","NotBlank"],"fieldClassType":"String","fieldName":"dictName","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["字典名称不能为空","字典名称存在重复"],"edit":Set["字典名称不能为空","字典名称存在重复"]},"metadataId":"2ee783a032f74eb685f894cc3811bac6"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Long","fieldName":"dictTypeId","metadataId":"8652d08891ae47d6b15ac6ec406eacdb"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"dictShortCode","metadataId":"67e80e092e4847e09def73beeb795dcc"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"dictShortName","metadataId":"a28bb4c9636f472bb5fd45adb738e0e8"}]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Object","fieldName":"data","metadataId":"58ce3c153f184304bec2ded1e4582d9f"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"message","metadataId":"03a7293bb2354cadbbff49ebff4f215a"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"success","metadataId":"e76d911936424a77a8480e0dcc91ade3"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"code","metadataId":"7785b30c054449c88d2471f3f81c0e19"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600520069121', N'guns', N'guns$dict$delete', N'删除字典', N'guns', N'DictController', N'delete', N'Dict', N'字典详情管理', N'172.27.128.1', N'N', N'/dict/delete', N'POST', N'Y', N'N', N'Set["delete"]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"dictTypeCode","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["字典类型编码不能为空"],"edit":Set["字典类型编码不能为空"],"treeList":Set["字典类型编码不能为空"],"dictZTree":Set["字典类型编码不能为空"]},"metadataId":"82a1146bda5a41849f26c00e43abc4c1"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"dictShortName","metadataId":"238fafc06351419eaf9eefe200b3c9a9"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"dictEncode","metadataId":"0e0b117c952a4c99a7b1739a478fe421"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["TableUniqueValue","NotBlank"],"fieldClassType":"String","fieldName":"dictCode","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["字典编码存在重复","字典编码不能为空"],"edit":Set["字典编码存在重复","字典编码不能为空"],"validateAvailable":Set["字典编码不能为空"]},"metadataId":"0edf8c827e8a46f5b4764ffc324ebd67"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"BigDecimal","fieldName":"dictSort","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["排序不能为空"],"edit":Set["排序不能为空"]},"metadataId":"579454f5a8a14d8ea98e5579375301d3"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"dictNamePinYin","metadataId":"874bdc2252d94833a5d04057b7792494"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["StatusValue","NotNull"],"fieldClassType":"Integer","fieldName":"statusFlag","groupValidationMessage":{"@type":"java.util.HashMap","updateStatus":Set["不正确的状态标识","状态不能为空"]},"metadataId":"9ab9032a931645048b4e164e7ba2f55b"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["TableUniqueValue","NotBlank"],"fieldClassType":"String","fieldName":"dictName","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["字典名称不能为空","字典名称存在重复"],"edit":Set["字典名称不能为空","字典名称存在重复"]},"metadataId":"3ce5570bd4e1425e8c316a0d92248260"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Long","fieldName":"dictTypeId","metadataId":"404f376e55a448dbba5f41a852b8f21e"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"dictShortCode","metadataId":"087216dba9714f19b38ab1cc1e4102db"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"dictPids","metadataId":"3c9854442d1c4c739632410738cb781b"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Long","fieldName":"dictParentId","metadataId":"f9e154437bfd4b61aeec1013769c9ada"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"dictId","groupValidationMessage":{"@type":"java.util.HashMap","edit":Set["id不能为空"],"updateStatus":Set["id不能为空"],"detail":Set["id不能为空"],"delete":Set["id不能为空"]},"metadataId":"67cc6cb71e9f4a179134a364a8739440"}]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"message","metadataId":"e778c3cd24e14957aa2cdf7a334e39d2"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"success","metadataId":"749f3895282547cf822845c2d5db2b9d"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"code","metadataId":"f3e0fff9b49d489282b1f2f85472606d"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Object","fieldName":"data","metadataId":"8dc97194211a432e9b63f265c6cb11e0"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600520069122', N'guns', N'guns$dict$get_dict_tree_list', N'获取树形字典列表', N'guns', N'DictController', N'getDictTreeList', N'Dict', N'字典详情管理', N'172.27.128.1', N'N', N'/dict/getDictTreeList', N'GET', N'Y', N'N', N'Set["treeList"]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["TableUniqueValue","NotBlank"],"fieldClassType":"String","fieldName":"dictCode","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["字典编码存在重复","字典编码不能为空"],"edit":Set["字典编码存在重复","字典编码不能为空"],"validateAvailable":Set["字典编码不能为空"]},"metadataId":"ae6a20ac646a4243ad1e27548e640739"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Long","fieldName":"dictParentId","metadataId":"c12f5bd9650042b1a9f107edc1b9721c"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Long","fieldName":"dictTypeId","metadataId":"4a29893f003045949765ff16107cfd63"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"BigDecimal","fieldName":"dictSort","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["排序不能为空"],"edit":Set["排序不能为空"]},"metadataId":"f85d9ced2c8c44c9a945fcee936f551c"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"dictEncode","metadataId":"f1ca1f27b983497f87fb5960dc31e507"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"dictId","groupValidationMessage":{"@type":"java.util.HashMap","edit":Set["id不能为空"],"updateStatus":Set["id不能为空"],"detail":Set["id不能为空"],"delete":Set["id不能为空"]},"metadataId":"e506ba2e4eb84494957127fc58876452"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"dictTypeCode","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["字典类型编码不能为空"],"edit":Set["字典类型编码不能为空"],"treeList":Set["字典类型编码不能为空"],"dictZTree":Set["字典类型编码不能为空"]},"metadataId":"b736fa1c1f7f414bab0abe77295c4763"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"dictShortCode","metadataId":"47b8207c53294117938b835035686d8f"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"dictShortName","metadataId":"45c108a251c345f5a10b07ef909e4e96"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["TableUniqueValue","NotBlank"],"fieldClassType":"String","fieldName":"dictName","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["字典名称不能为空","字典名称存在重复"],"edit":Set["字典名称不能为空","字典名称存在重复"]},"metadataId":"02b72322a8a145f8918880f394748432"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["StatusValue","NotNull"],"fieldClassType":"Integer","fieldName":"statusFlag","groupValidationMessage":{"@type":"java.util.HashMap","updateStatus":Set["不正确的状态标识","状态不能为空"]},"metadataId":"9df47a11b86246368651bf14b84ee596"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"dictNamePinYin","metadataId":"1f974237444541b69a663f71103daa0d"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"dictPids","metadataId":"daee3596e65f412896f29f37fba5d3c4"}]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"code","metadataId":"c8c1af2d09ad4d5780de21c89a58cec4"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Object","fieldName":"data","metadataId":"f5957d11836f43e79e39be8b3ff174d5"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"success","metadataId":"a2d7ee745a1d477fabfd9c8d5b846ef2"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"message","metadataId":"4b53a49d43ab4c1fa351af09d54734a4"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600524263425', N'guns', N'guns$api$get_resource_detail', N'获取API详情（用于接口文档页面）', N'guns', N'ApiController', N'getResourceDetail', N'Api', N'API接口管理', N'172.27.128.1', N'N', N'/resource/getDetail', N'GET', N'N', N'Y', N'Set["detail"]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"appCode","metadataId":"9aa9a310a3444455b349285f552560a3"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"url","metadataId":"06950c3c3d5a4fd8ba048b6a6fa2779d"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"resourceCode","groupValidationMessage":{"@type":"java.util.HashMap","detail":Set["资源编码为空"]},"metadataId":"c36b3ea6da044f84a8c68896f0b5d268"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"menuFlag","metadataId":"2f734cee0c2443db9687732731bb3ce3"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"resourceName","metadataId":"d16d5d0b92564666a3165165277a5a9a"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"long","fieldName":"serialVersionUID","metadataId":"c04424ce8c60407290d11345f38ae8cd"}]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"message","metadataId":"445d3a6af2e3438184a30819ad2afc59"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Object","fieldName":"data","metadataId":"f0e1cf3ea78f43a78b3555633dab78db"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"success","metadataId":"2c13bbe72fa4469186338a04fa9c7359"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"code","metadataId":"94a3c53833c14a4e92c43721de067e3e"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600524263426', N'guns', N'guns$api$get_tree', N'获取接口树列表（用于接口文档页面）', N'guns', N'ApiController', N'getTree', N'Api', N'API接口管理', N'172.27.128.1', N'N', N'/resource/getTree', N'GET', N'N', N'Y', NULL, N'[]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Object","fieldName":"data","metadataId":"ef499037f274425db923f203109d8f89"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"success","metadataId":"d90c5e4536a140f38f6fc0b736d20f98"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"code","metadataId":"506bbc6b03f948fcaa1cafb8582984a0"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"message","metadataId":"59ed395870a54d3f80350088b525e4af"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600524263427', N'guns', N'guns$online_user$online_user_list', N'当前在线用户列表', N'guns', N'OnlineUserController', N'onlineUserList', N'OnlineUser', N'在线用户管理', N'172.27.128.1', N'N', N'/sysUser/onlineUserList', N'GET', N'Y', N'Y', NULL, N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"account","metadataId":"7bbdbbbcc4b048daa54a1d5c4dfacf9e"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"token","groupValidationMessage":{"@type":"java.util.HashMap"},"metadataId":"047ff29f7ab84aacad7748082eee9e96"}]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Object","fieldName":"data","metadataId":"272b79b004c243c3b1f29559cccbe88b"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"success","metadataId":"ddb69830f06b4665b64a09289ab34e20"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"code","metadataId":"12132eebd954460b9e74152436774e7f"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"message","metadataId":"ff46c4555f6840ab97d17f6d92aaef7d"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600524263428', N'guns', N'guns$online_user$remove_session', N'踢掉在线用户', N'guns', N'OnlineUserController', N'removeSession', N'OnlineUser', N'在线用户管理', N'172.27.128.1', N'N', N'/sysUser/removeSession', N'POST', N'Y', N'Y', NULL, N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"token","groupValidationMessage":{"@type":"java.util.HashMap"},"metadataId":"121d9b546dfd46018ebfd2a890de27f4"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"account","metadataId":"92b28121088c471091b591bac6cec109"}]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"success","metadataId":"a2e258d51165482db847d9a7d2c05604"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"message","metadataId":"c38e9f1d9d394b59b67f52961fa4f83b"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"code","metadataId":"9c2f430486a94feebe6f411591d15b8b"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Object","fieldName":"data","metadataId":"682515cb2d2d41fdac57d1f7576ec286"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600524263429', N'guns', N'guns$app_view$app_add', N'新增应用界面', N'guns', N'AppViewController', N'appAdd', N'AppView', N'应用管理界面', N'172.27.128.1', N'Y', N'/view/app/add', N'GET', N'Y', N'Y', NULL, N'[]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"char[]","fieldName":"value","metadataId":"c3c174bb24b04a3eb08a4304f6cbc9f6"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"ObjectStreamField[]","fieldName":"serialPersistentFields","metadataId":"0aa9f1214d10430e8f01af6369d9bbfe"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Comparator","fieldName":"CASE_INSENSITIVE_ORDER","metadataId":"34052dd87f314d5a9f4ce17831aaa0a2"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"int","fieldName":"hash","metadataId":"3d6eaf1af69b4cee93cb4cdac7c57e71"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"long","fieldName":"serialVersionUID","metadataId":"e0c0e0b9c65a4a429e6345e47913f3ea"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600532652034', N'guns', N'guns$app_view$app_edit', N'编辑应用界面', N'guns', N'AppViewController', N'appEdit', N'AppView', N'应用管理界面', N'172.27.128.1', N'Y', N'/view/app/edit', N'GET', N'Y', N'Y', NULL, N'[]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"ObjectStreamField[]","fieldName":"serialPersistentFields","metadataId":"5e90f2dba09d4b8bbb4cb4c9ab32c62e"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"int","fieldName":"hash","metadataId":"c1ad12f1b3344151b70df5ff83a19564"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"char[]","fieldName":"value","metadataId":"06cf06c9ee3e4e55b760f7f41e780cd1"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"long","fieldName":"serialVersionUID","metadataId":"d53eb159bf20404e89436fa0a58a86be"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Comparator","fieldName":"CASE_INSENSITIVE_ORDER","metadataId":"dbd0bbae11634ff589f8317dc31d2c5b"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600532652035', N'guns', N'guns$app_view$app_index', N'应用管理首页', N'guns', N'AppViewController', N'appIndex', N'AppView', N'应用管理界面', N'172.27.128.1', N'Y', N'/view/app', N'GET', N'Y', N'Y', NULL, N'[]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"char[]","fieldName":"value","metadataId":"4dd4fb44b2a947a799c89b9823c9f75f"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Comparator","fieldName":"CASE_INSENSITIVE_ORDER","metadataId":"729c4d12476543e5a3defa4f82a7a498"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"long","fieldName":"serialVersionUID","metadataId":"c5c4eb3bb86940d9a2b7f9013a047cfd"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"int","fieldName":"hash","metadataId":"90a5ecb223fc4b70bcb895667ae633f9"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"ObjectStreamField[]","fieldName":"serialPersistentFields","metadataId":"b6616e8f8d864a8dafcc05de13472e72"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600532652036', N'guns', N'guns$test_multi_tran$test_success', N'测试多数据源成功', N'guns', N'TestMultiTranController', N'testSuccess', N'TestMultiTran', N'测试多数据源', N'172.27.128.1', N'N', N'/tran/multi/success', N'GET', N'Y', N'Y', NULL, N'[]', N'[]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600532652037', N'guns', N'guns$test_multi_tran$test_fail', N'测试多数据源失败', N'guns', N'TestMultiTranController', N'testFail', N'TestMultiTran', N'测试多数据源', N'172.27.128.1', N'N', N'/tran/multi/fail', N'GET', N'Y', N'Y', NULL, N'[]', N'[]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600532652038', N'guns', N'guns$dict_type$edit', N'修改字典类型', N'guns', N'DictTypeController', N'edit', N'DictType', N'字典类型管理', N'172.27.128.1', N'N', N'/dictType/edit', N'POST', N'Y', N'N', N'Set["edit"]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"dictTypeId","groupValidationMessage":{"@type":"java.util.HashMap","edit":Set["id不能为空"],"updateStatus":Set["id不能为空"],"detail":Set["id不能为空"],"delete":Set["id不能为空"]},"metadataId":"8fd59f21c3194f3fa200ac42f2cd8631"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"dictTypeNamePinYin","metadataId":"5c781d0722a349a2a5a333779f59d155"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["StatusValue","NotNull"],"fieldClassType":"Integer","fieldName":"statusFlag","groupValidationMessage":{"@type":"java.util.HashMap","updateStatus":Set["不正确的状态标识","状态不能为空"]},"metadataId":"ccd65957cf664348949e181ff3891375"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"dictTypeName","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["字典类型名称不能为空"],"edit":Set["字典类型名称不能为空"]},"metadataId":"4a034a020fcf4c209d9a6395cb2f9cd6"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Integer","fieldName":"dictTypeClass","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["字典类型不能为空"],"edit":Set["字典类型不能为空"]},"metadataId":"52da6e2fba1d48dd90f29f8830ff50e6"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["TableUniqueValue","NotBlank"],"fieldClassType":"String","fieldName":"dictTypeCode","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["字典类型编码不能为空","字典类型编码存在重复"],"edit":Set["字典类型编码不能为空","字典类型编码存在重复"],"validateCode":Set["字典类型编码不能为空"]},"metadataId":"aa3bb801180848d6b1209c083e3c27ad"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"dictTypeDesc","metadataId":"78c93f6a8e594461be14e228621007c9"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"BigDecimal","fieldName":"dictTypeSort","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["排序不能为空"],"edit":Set["排序不能为空"]},"metadataId":"7f7a3e3e884245ceada43dc6969f0e56"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"dictTypeBusCode","metadataId":"a8060b42fc0f480da0a0805c0d576ba4"}]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"code","metadataId":"0076f315ff724da0bb1e8efc8db8c42d"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"message","metadataId":"c38cce29688a4852b2f67161ca163628"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Object","fieldName":"data","metadataId":"145885f717bf40d5bfb7f167f624703f"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"success","metadataId":"ebf3aeb8e69e4f68bf9062acb44a4ef5"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600541040642', N'guns', N'guns$dict_type$page', N'获取字典类型列表(分页)', N'guns', N'DictTypeController', N'page', N'DictType', N'字典类型管理', N'172.27.128.1', N'N', N'/dictType/page', N'GET', N'Y', N'N', NULL, N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"dictTypeNamePinYin","metadataId":"e416101d020c490493e33e8d0c3fac58"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Integer","fieldName":"dictTypeClass","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["字典类型不能为空"],"edit":Set["字典类型不能为空"]},"metadataId":"d47d2acc312741f19e8ec34a083a7dff"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"dictTypeBusCode","metadataId":"b81ba9dd468d44a790e9cfd498dc6c40"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"dictTypeDesc","metadataId":"cfa7136be8104d6faeefc85cfbd2501e"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["TableUniqueValue","NotBlank"],"fieldClassType":"String","fieldName":"dictTypeCode","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["字典类型编码不能为空","字典类型编码存在重复"],"edit":Set["字典类型编码不能为空","字典类型编码存在重复"],"validateCode":Set["字典类型编码不能为空"]},"metadataId":"8318d2348da3498e9724cbb41b27b316"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"dictTypeName","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["字典类型名称不能为空"],"edit":Set["字典类型名称不能为空"]},"metadataId":"3b91563a0635436084b4921f82fc0fd2"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"dictTypeId","groupValidationMessage":{"@type":"java.util.HashMap","edit":Set["id不能为空"],"updateStatus":Set["id不能为空"],"detail":Set["id不能为空"],"delete":Set["id不能为空"]},"metadataId":"6912fa35c02245adb59ad6d52e12a233"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"BigDecimal","fieldName":"dictTypeSort","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["排序不能为空"],"edit":Set["排序不能为空"]},"metadataId":"39ed47ec8c214a6897974547b36e5bd9"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["StatusValue","NotNull"],"fieldClassType":"Integer","fieldName":"statusFlag","groupValidationMessage":{"@type":"java.util.HashMap","updateStatus":Set["不正确的状态标识","状态不能为空"]},"metadataId":"6e37fa9959ed431f8b6a670409225f23"}]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"message","metadataId":"0d23c8bf64004156a87099e95a998314"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"code","metadataId":"fe0d5e0741b24b808f5ab30a36436a6f"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Object","fieldName":"data","metadataId":"6b6551713208472d98c42da25fd6be79"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"success","metadataId":"8eac620b72274abaa78206c1267e9f61"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600545234945', N'guns', N'guns$dict_type$update_status', N'修改字典类型状态', N'guns', N'DictTypeController', N'updateStatus', N'DictType', N'字典类型管理', N'172.27.128.1', N'N', N'/dictType/updateStatus', N'POST', N'Y', N'N', N'Set["updateStatus"]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"dictTypeDesc","metadataId":"b857878c163a4136aa3fb96ef3e7dad9"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"dictTypeBusCode","metadataId":"b290bb0e58c1424e949c43b95e95b241"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["StatusValue","NotNull"],"fieldClassType":"Integer","fieldName":"statusFlag","groupValidationMessage":{"@type":"java.util.HashMap","updateStatus":Set["不正确的状态标识","状态不能为空"]},"metadataId":"f8ff43fdb8b44fa6a5f64e23ebd32904"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"BigDecimal","fieldName":"dictTypeSort","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["排序不能为空"],"edit":Set["排序不能为空"]},"metadataId":"fb5a2dd1efe64895a8f36843b41ffcb6"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Integer","fieldName":"dictTypeClass","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["字典类型不能为空"],"edit":Set["字典类型不能为空"]},"metadataId":"90bb6bbee52848c28a5c30ba3cbcde52"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"dictTypeNamePinYin","metadataId":"7dabbe3428a84413a3831dfbc54c0f99"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"dictTypeId","groupValidationMessage":{"@type":"java.util.HashMap","edit":Set["id不能为空"],"updateStatus":Set["id不能为空"],"detail":Set["id不能为空"],"delete":Set["id不能为空"]},"metadataId":"1b5e831f591e44afbb056605088babc2"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"dictTypeName","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["字典类型名称不能为空"],"edit":Set["字典类型名称不能为空"]},"metadataId":"514fc0e30e754df59955b55391cecd9d"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["TableUniqueValue","NotBlank"],"fieldClassType":"String","fieldName":"dictTypeCode","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["字典类型编码不能为空","字典类型编码存在重复"],"edit":Set["字典类型编码不能为空","字典类型编码存在重复"],"validateCode":Set["字典类型编码不能为空"]},"metadataId":"092128bad47544fea678fa6e54e6ffaf"}]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Object","fieldName":"data","metadataId":"d101ad8105d04549a00d3544a3d9a8bb"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"message","metadataId":"003e8454216549e6879aa81a0be2dc24"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"code","metadataId":"66a5d5efd4d946fabe15ee5147bfb8c3"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"success","metadataId":"987f7aecec9b4a418293e4ad77ec30b0"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600545234946', N'guns', N'guns$dict_type$detail', N'获取字典类型详情', N'guns', N'DictTypeController', N'detail', N'DictType', N'字典类型管理', N'172.27.128.1', N'N', N'/dictType/detail', N'GET', N'Y', N'N', N'Set["detail"]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["TableUniqueValue","NotBlank"],"fieldClassType":"String","fieldName":"dictTypeCode","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["字典类型编码不能为空","字典类型编码存在重复"],"edit":Set["字典类型编码不能为空","字典类型编码存在重复"],"validateCode":Set["字典类型编码不能为空"]},"metadataId":"8ae7e274ae7e4e26a9d22b1b40536a6e"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"dictTypeDesc","metadataId":"addce5f0a3d54929b34e8b40a6008042"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Integer","fieldName":"dictTypeClass","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["字典类型不能为空"],"edit":Set["字典类型不能为空"]},"metadataId":"b77711b11224434a9d310a6e311b331d"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"BigDecimal","fieldName":"dictTypeSort","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["排序不能为空"],"edit":Set["排序不能为空"]},"metadataId":"69457208b2f34225a7be99198e5323a8"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["StatusValue","NotNull"],"fieldClassType":"Integer","fieldName":"statusFlag","groupValidationMessage":{"@type":"java.util.HashMap","updateStatus":Set["不正确的状态标识","状态不能为空"]},"metadataId":"9e13bb7f2e1d4df0b9601d457fcab9fb"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"dictTypeName","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["字典类型名称不能为空"],"edit":Set["字典类型名称不能为空"]},"metadataId":"c9433cc5fb41426da49956a5ccd4ecb9"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"dictTypeNamePinYin","metadataId":"71a50aa1e88846f482624fb07ecd1f61"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"dictTypeId","groupValidationMessage":{"@type":"java.util.HashMap","edit":Set["id不能为空"],"updateStatus":Set["id不能为空"],"detail":Set["id不能为空"],"delete":Set["id不能为空"]},"metadataId":"b262af21884d4a13be5185d557c6803f"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"dictTypeBusCode","metadataId":"1e3f4a2b9506459f84021446a9c38f73"}]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"message","metadataId":"7dad15ad19844774b75a74cc57c61466"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"success","metadataId":"d516cfb8819447f9b6a43df07eec032d"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"code","metadataId":"07c57c6e83b14bfdb825838feb045eb6"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Object","fieldName":"data","metadataId":"f5cf6e00f1fa4b75a9961ac9d4a54a65"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600549429249', N'guns', N'guns$dict_type$add', N'添加字典类型', N'guns', N'DictTypeController', N'add', N'DictType', N'字典类型管理', N'172.27.128.1', N'N', N'/dictType/add', N'POST', N'Y', N'N', N'Set["add"]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"dictTypeBusCode","metadataId":"d41bf262a1a6459591436f323f18bf72"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["TableUniqueValue","NotBlank"],"fieldClassType":"String","fieldName":"dictTypeCode","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["字典类型编码不能为空","字典类型编码存在重复"],"edit":Set["字典类型编码不能为空","字典类型编码存在重复"],"validateCode":Set["字典类型编码不能为空"]},"metadataId":"6dd45bc54f3d4f23bccd0f9824a15355"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Integer","fieldName":"dictTypeClass","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["字典类型不能为空"],"edit":Set["字典类型不能为空"]},"metadataId":"8c0701458a184444b4e68a40d04af6e3"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"dictTypeDesc","metadataId":"608a45a956dd4e458e83c67d55e52127"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"BigDecimal","fieldName":"dictTypeSort","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["排序不能为空"],"edit":Set["排序不能为空"]},"metadataId":"f24e63452f48486486bcbbba62861341"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"dictTypeName","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["字典类型名称不能为空"],"edit":Set["字典类型名称不能为空"]},"metadataId":"fb8f521928b742cfa6b2f1de158c1966"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"dictTypeId","groupValidationMessage":{"@type":"java.util.HashMap","edit":Set["id不能为空"],"updateStatus":Set["id不能为空"],"detail":Set["id不能为空"],"delete":Set["id不能为空"]},"metadataId":"44e79e20839347ec95e4616b0c909c04"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["StatusValue","NotNull"],"fieldClassType":"Integer","fieldName":"statusFlag","groupValidationMessage":{"@type":"java.util.HashMap","updateStatus":Set["不正确的状态标识","状态不能为空"]},"metadataId":"cbc0352b08434df3a7c5b4b840091f4b"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"dictTypeNamePinYin","metadataId":"5cd6bad7f6de48b492af6136945b6b52"}]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"message","metadataId":"058a12d23f0c4af393453967dd8f033c"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Object","fieldName":"data","metadataId":"02f884178cae4decb65be44b405fe9ea"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"code","metadataId":"28210d4f0bc345cd80e9a3af21d0b15b"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"success","metadataId":"74e0b34236b64cb5af64b84fc280810e"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600549429250', N'guns', N'guns$dict_type$get_config_dict_type_detail', N'获取系统配置字典类型详情', N'guns', N'DictTypeController', N'getConfigDictTypeDetail', N'DictType', N'字典类型管理', N'172.27.128.1', N'N', N'/dictType/getConfigDictTypeDetail', N'GET', N'Y', N'N', NULL, N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Integer","fieldName":"dictTypeClass","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["字典类型不能为空"],"edit":Set["字典类型不能为空"]},"metadataId":"ec010d086b89493b9435ad9644ab4e76"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"dictTypeId","groupValidationMessage":{"@type":"java.util.HashMap","edit":Set["id不能为空"],"updateStatus":Set["id不能为空"],"detail":Set["id不能为空"],"delete":Set["id不能为空"]},"metadataId":"aabdded3cb1547e0a71793c2e806f0a8"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"dictTypeName","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["字典类型名称不能为空"],"edit":Set["字典类型名称不能为空"]},"metadataId":"ae591af8c86c416eae422a49775f13fe"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"dictTypeBusCode","metadataId":"9de69bad22ba44d5997ad910df7b1a38"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"BigDecimal","fieldName":"dictTypeSort","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["排序不能为空"],"edit":Set["排序不能为空"]},"metadataId":"16cb2c68043b46bea9829eb9c049267d"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"dictTypeNamePinYin","metadataId":"79deea344595433da43ca42c8751201d"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["TableUniqueValue","NotBlank"],"fieldClassType":"String","fieldName":"dictTypeCode","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["字典类型编码不能为空","字典类型编码存在重复"],"edit":Set["字典类型编码不能为空","字典类型编码存在重复"],"validateCode":Set["字典类型编码不能为空"]},"metadataId":"f1b03d1e4e834b0d843347e949bd0a6b"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"dictTypeDesc","metadataId":"f22262f084d04d8aab9c6617152927b5"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["StatusValue","NotNull"],"fieldClassType":"Integer","fieldName":"statusFlag","groupValidationMessage":{"@type":"java.util.HashMap","updateStatus":Set["不正确的状态标识","状态不能为空"]},"metadataId":"179b898a8c134993a9f997e2fd12c1ae"}]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"code","metadataId":"6c296ee5499842d192be20d8313ba387"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"message","metadataId":"5ed80535e4c6478c8edfcda9824820d8"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Object","fieldName":"data","metadataId":"c53dc1338d234c44a824897ea26723cf"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"success","metadataId":"27e200cdcd0c4c85abf7747c1d334cf8"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600549429251', N'guns', N'guns$dict_type$get_translation_detail', N'获取语种字典类型型详情', N'guns', N'DictTypeController', N'getTranslationDetail', N'DictType', N'字典类型管理', N'172.27.128.1', N'N', N'/dictType/getTranslationDetail', N'GET', N'Y', N'N', NULL, N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"dictTypeNamePinYin","metadataId":"4a8a9e1ca6124ce59352ec79ed2bebca"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Integer","fieldName":"dictTypeClass","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["字典类型不能为空"],"edit":Set["字典类型不能为空"]},"metadataId":"7ec41411df7840c7b5adb8017877885e"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["StatusValue","NotNull"],"fieldClassType":"Integer","fieldName":"statusFlag","groupValidationMessage":{"@type":"java.util.HashMap","updateStatus":Set["不正确的状态标识","状态不能为空"]},"metadataId":"9b7dcb654e3344959e1c90c95827a0c0"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["TableUniqueValue","NotBlank"],"fieldClassType":"String","fieldName":"dictTypeCode","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["字典类型编码不能为空","字典类型编码存在重复"],"edit":Set["字典类型编码不能为空","字典类型编码存在重复"],"validateCode":Set["字典类型编码不能为空"]},"metadataId":"4c3b9d77c9e44b4b9abeaf33c98cd0ec"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"dictTypeId","groupValidationMessage":{"@type":"java.util.HashMap","edit":Set["id不能为空"],"updateStatus":Set["id不能为空"],"detail":Set["id不能为空"],"delete":Set["id不能为空"]},"metadataId":"40f0543d8f574b4e8433af0913829326"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"dictTypeBusCode","metadataId":"b3a4104d92364b56857e43264e897c90"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"dictTypeName","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["字典类型名称不能为空"],"edit":Set["字典类型名称不能为空"]},"metadataId":"9f899496406b4ed6aa1cf81bde703648"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"dictTypeDesc","metadataId":"23919718c37e46a1a043f5750f102881"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"BigDecimal","fieldName":"dictTypeSort","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["排序不能为空"],"edit":Set["排序不能为空"]},"metadataId":"3a5ef88bb99c4a3e930550c941eae2f2"}]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Object","fieldName":"data","metadataId":"2ddf5c3f73cd44568b3746874438d122"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"success","metadataId":"5afa476ae0a4413b80fbec17e2468b6b"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"message","metadataId":"6aa9fb2b9e344afda7f3b718cec2b5e0"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"code","metadataId":"59d2007f7dc34b70b8705586c4da53c4"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600549429252', N'guns', N'guns$dict_type$delete', N'删除字典类型', N'guns', N'DictTypeController', N'delete', N'DictType', N'字典类型管理', N'172.27.128.1', N'N', N'/dictType/delete', N'POST', N'Y', N'N', N'Set["delete"]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"BigDecimal","fieldName":"dictTypeSort","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["排序不能为空"],"edit":Set["排序不能为空"]},"metadataId":"c8f31da5f4334c6396e9db2a33a3f868"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Integer","fieldName":"dictTypeClass","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["字典类型不能为空"],"edit":Set["字典类型不能为空"]},"metadataId":"505899fd885549339addd4ee14ce57eb"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["StatusValue","NotNull"],"fieldClassType":"Integer","fieldName":"statusFlag","groupValidationMessage":{"@type":"java.util.HashMap","updateStatus":Set["不正确的状态标识","状态不能为空"]},"metadataId":"7e498a2baee24d7d8b1245ef4d7addab"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["TableUniqueValue","NotBlank"],"fieldClassType":"String","fieldName":"dictTypeCode","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["字典类型编码不能为空","字典类型编码存在重复"],"edit":Set["字典类型编码不能为空","字典类型编码存在重复"],"validateCode":Set["字典类型编码不能为空"]},"metadataId":"8e0d6c8b73b4435d98500b33cb258ed2"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"dictTypeNamePinYin","metadataId":"26f89c659a52462ea6934b2461aa6384"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"dictTypeBusCode","metadataId":"c2791933ef2d403d9d29228288feb22e"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"dictTypeDesc","metadataId":"8ff13128cce441c1a405eba162aea1cc"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"dictTypeId","groupValidationMessage":{"@type":"java.util.HashMap","edit":Set["id不能为空"],"updateStatus":Set["id不能为空"],"detail":Set["id不能为空"],"delete":Set["id不能为空"]},"metadataId":"efd002ae0f134777b58d03d7c2df101e"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"dictTypeName","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["字典类型名称不能为空"],"edit":Set["字典类型名称不能为空"]},"metadataId":"60827fe6b69b43a783b1e2c2747d7a39"}]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"message","metadataId":"cbd129157b30430fb2fd0492bb860428"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Object","fieldName":"data","metadataId":"9788193ab78346189ed8142d90d2e52a"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"success","metadataId":"9096a839325645f7ba8c62f14a2dffad"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"code","metadataId":"cb1ad07558fa42ce8287c98b335d65bb"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600557817858', N'guns', N'guns$dict_type$list', N'获取字典类型列表', N'guns', N'DictTypeController', N'list', N'DictType', N'字典类型管理', N'172.27.128.1', N'N', N'/dictType/list', N'GET', N'Y', N'N', NULL, N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"dictTypeId","groupValidationMessage":{"@type":"java.util.HashMap","edit":Set["id不能为空"],"updateStatus":Set["id不能为空"],"detail":Set["id不能为空"],"delete":Set["id不能为空"]},"metadataId":"b8b2c00d039a40949599033684034c37"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"dictTypeName","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["字典类型名称不能为空"],"edit":Set["字典类型名称不能为空"]},"metadataId":"4cb1fa1a98f949fe9ec0d4182a15707e"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"BigDecimal","fieldName":"dictTypeSort","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["排序不能为空"],"edit":Set["排序不能为空"]},"metadataId":"0178012029b34e5494eee7700823a075"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"dictTypeDesc","metadataId":"989c7b8e11184a4b9df903966494b453"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["StatusValue","NotNull"],"fieldClassType":"Integer","fieldName":"statusFlag","groupValidationMessage":{"@type":"java.util.HashMap","updateStatus":Set["不正确的状态标识","状态不能为空"]},"metadataId":"6bdae36a819a42488bd5588776657271"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"dictTypeBusCode","metadataId":"04adf5e157d7421aac781f446bec71d0"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"dictTypeNamePinYin","metadataId":"9a8485442a424e388645019c36bcc031"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Integer","fieldName":"dictTypeClass","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["字典类型不能为空"],"edit":Set["字典类型不能为空"]},"metadataId":"97d76595deaa4c6ba70dbd028d77f7f6"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["TableUniqueValue","NotBlank"],"fieldClassType":"String","fieldName":"dictTypeCode","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["字典类型编码不能为空","字典类型编码存在重复"],"edit":Set["字典类型编码不能为空","字典类型编码存在重复"],"validateCode":Set["字典类型编码不能为空"]},"metadataId":"8b289433516f4a87a5d78c354e56b269"}]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Object","fieldName":"data","metadataId":"45702d7bc41d4f4abac71003f6abcbb8"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"message","metadataId":"9690736565d5433b966c3bca7deb47a0"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"success","metadataId":"a6c957bace6b4f0891a16c1bce70c6fa"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"code","metadataId":"964d91221b3e4fb986da28bdcd26ced9"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600557817859', N'guns', N'guns$kaptcha$captcha', N'获取图形验证码', N'guns', N'KaptchaController', N'captcha', N'Kaptcha', N'用户登录图形验证码', N'172.27.128.1', N'N', N'/captcha', N'GET', N'N', N'N', NULL, N'[]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"message","metadataId":"fe202e0c7cf448f5bc25ebf23043892b"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"success","metadataId":"d043393d3c2b4acab8f6f8545ff921ba"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Object","fieldName":"data","metadataId":"c9fb7f91f5544515abac9821941418f0"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"code","metadataId":"72e51d782ab941f0b564c0ce052bd1f3"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600557817860', N'guns', N'guns$user_view$forget_view', N'用户管理-找回密码-视图', N'guns', N'UserViewController', N'forgetView', N'UserView', N'用户管理界面渲染', N'172.27.128.1', N'N', N'/forget', N'GET', N'N', N'N', NULL, N'[]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"int","fieldName":"hash","metadataId":"01f5182ba76e4989b2b7d96aaa71c6ed"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"char[]","fieldName":"value","metadataId":"c04bda7c57004a4b94d6e891dabf5ea6"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"ObjectStreamField[]","fieldName":"serialPersistentFields","metadataId":"99c2685f15f5472fb5010b6e55650f42"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"long","fieldName":"serialVersionUID","metadataId":"0b55553e012647b1bb2d7bea42be55af"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Comparator","fieldName":"CASE_INSENSITIVE_ORDER","metadataId":"678a22782b934d249d7986824c8c3a56"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600557817861', N'guns', N'guns$user_view$role_view', N'用户管理-角色-视图', N'guns', N'UserViewController', N'roleView', N'UserView', N'用户管理界面渲染', N'172.27.128.1', N'Y', N'/view/user/roleView', N'GET', N'Y', N'Y', NULL, N'[]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"char[]","fieldName":"value","metadataId":"00a13deee15e4778a7319c59e1757a5a"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"int","fieldName":"hash","metadataId":"d51c07d039094b809a332852f244bedb"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"ObjectStreamField[]","fieldName":"serialPersistentFields","metadataId":"fc08a74b653c490cb2558f5e6054f754"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"long","fieldName":"serialVersionUID","metadataId":"d9c176cdf8884a16be08780ae3067098"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Comparator","fieldName":"CASE_INSENSITIVE_ORDER","metadataId":"01fc0dbd0b4849d4bae54282f935e80e"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600566206466', N'guns', N'guns$user_view$register_view', N'用户管理-注册-视图', N'guns', N'UserViewController', N'registerView', N'UserView', N'用户管理界面渲染', N'172.27.128.1', N'N', N'/register', N'GET', N'N', N'N', NULL, N'[]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"long","fieldName":"serialVersionUID","metadataId":"f90c254b5d444358993cb804be6c7456"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Comparator","fieldName":"CASE_INSENSITIVE_ORDER","metadataId":"d7881923471645e6afd3fb8a67f959c9"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"int","fieldName":"hash","metadataId":"b364584fb8db4792b872264674b6a873"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"ObjectStreamField[]","fieldName":"serialPersistentFields","metadataId":"db8782fbc121472db72b6a489ffee0c4"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"char[]","fieldName":"value","metadataId":"8ff9c8d6f7984abdb194a5d02f95f8ec"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600566206467', N'guns', N'guns$user_view$add_view', N'用户管理—新增-视图', N'guns', N'UserViewController', N'addView', N'UserView', N'用户管理界面渲染', N'172.27.128.1', N'Y', N'/view/user/addView', N'GET', N'Y', N'Y', NULL, N'[]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"long","fieldName":"serialVersionUID","metadataId":"b9d840ac3bf14765887c31cc6872ed19"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"ObjectStreamField[]","fieldName":"serialPersistentFields","metadataId":"6a6f51400be44acea8ed9606f8f3d679"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Comparator","fieldName":"CASE_INSENSITIVE_ORDER","metadataId":"d2b67a51e0e94417a293662993bd3145"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"char[]","fieldName":"value","metadataId":"ade98f9e35ac46838772085e045ad89b"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"int","fieldName":"hash","metadataId":"92fc9c0f0c4649629726166530d40519"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600566206468', N'guns', N'guns$user_view$index_view', N'用户管理-首页-视图', N'guns', N'UserViewController', N'indexView', N'UserView', N'用户管理界面渲染', N'172.27.128.1', N'Y', N'/view/user', N'GET', N'Y', N'Y', NULL, N'[]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"long","fieldName":"serialVersionUID","metadataId":"ebde9fdce8414189903ffa07223914ed"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Comparator","fieldName":"CASE_INSENSITIVE_ORDER","metadataId":"e4fdeb69b55c44a2b44bf072618d943f"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"char[]","fieldName":"value","metadataId":"84926a4b6d334fcea6e90184ec7ba176"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"int","fieldName":"hash","metadataId":"f165e19d3c5b494485149a6a7be08010"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"ObjectStreamField[]","fieldName":"serialPersistentFields","metadataId":"03825c9b3d094843a25088c142ecd6f5"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600566206469', N'guns', N'guns$user_view$edit_view', N'用户管理-修改-视图', N'guns', N'UserViewController', N'editView', N'UserView', N'用户管理界面渲染', N'172.27.128.1', N'Y', N'/view/user/editView', N'GET', N'Y', N'Y', NULL, N'[]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"int","fieldName":"hash","metadataId":"463780db9f1e473d9a2e37a443a7ecfb"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"ObjectStreamField[]","fieldName":"serialPersistentFields","metadataId":"a61c273f08474d8e992d5095a8268fc9"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"char[]","fieldName":"value","metadataId":"96402cc4927b4d638db7b79bd1bff230"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"long","fieldName":"serialVersionUID","metadataId":"e7a22ec5598747ff8102807579cdd1d0"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Comparator","fieldName":"CASE_INSENSITIVE_ORDER","metadataId":"6954ba38f5ee43e69de558ff71523097"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600566206470', N'guns', N'guns$resource$get_lateral_tree_children', N'AntdVue版本--获取资源树列表，用于角色分配接口权限', N'guns', N'ResourceController', N'getLateralTreeChildren', N'Resource', N'资源管理', N'172.27.128.1', N'N', N'/resource/getRoleResourceTreeAntdv', N'GET', N'Y', N'Y', NULL, N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"roleId","groupValidationMessage":{"@type":"java.util.HashMap","grantMenuButton":Set["roleId不能为空"],"edit":Set["roleId不能为空"],"updateStatus":Set["roleId不能为空"],"grantDataScope":Set["roleId不能为空"],"grantResource":Set["roleId不能为空"],"detail":Set["roleId不能为空"],"delete":Set["roleId不能为空"]},"metadataId":"57d0f4dea13a4f3082ec0212ebfe7dd2"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"remark","metadataId":"ee502782656d47679e87cfde65c3a395"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"List","fieldName":"grantMenuButtonIdList","groupValidationMessage":{"@type":"java.util.HashMap","grantMenuButton":Set["授权菜单按钮Id不能为空"]},"metadataId":"14565fe30ee748bdbf8d443e74e5e1a9"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"List","fieldName":"grantMenuIdList","groupValidationMessage":{"@type":"java.util.HashMap","grantMenuButton":Set["授权菜单Id不能为空"]},"metadataId":"a4cf7b9b07d64bf9a6ffcc9085662fae"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"List","fieldName":"grantResourceList","groupValidationMessage":{"@type":"java.util.HashMap","grantResource":Set["授权资源不能为空"]},"metadataId":"b7d93c5f7898493abe43f72181b31942"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"roleTypeCode","metadataId":"8633930f96a04a159f3b0149c30abafc"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"roleSystemFlag","metadataId":"9c8645ab7cd04cf69132668d035dc56e"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["TableUniqueValue","NotBlank"],"fieldClassType":"String","fieldName":"roleCode","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["角色编码存在重复","角色编码不能为空"],"edit":Set["角色编码存在重复","角色编码不能为空"]},"metadataId":"371279bc45484cb5bd65d81f87f22806"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"List","fieldName":"grantOrgIdList","metadataId":"1873510ca6b24d48911d92ef4653fa40"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Integer","fieldName":"statusFlag","metadataId":"e4a1ce59a90d4c9eac469fc477e4147e"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["Null","NotNull"],"fieldClassType":"Integer","fieldName":"dataScopeType","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["数据范围类型应该为空"],"edit":Set["数据范围类型应该为空"],"grantDataScope":Set["数据范围类型不能为空"]},"metadataId":"d6c8d1a129dd40a4a3e202b78f7c115f"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"roleName","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["角色名称不能为空"],"edit":Set["角色名称不能为空"]},"metadataId":"36983baebae44dfeb7072a388d123b49"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"BigDecimal","fieldName":"roleSort","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["排序不能为空"],"edit":Set["排序不能为空"]},"metadataId":"49318c59958a479da2324683935e3634"}]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"message","metadataId":"af24994f75e949a58785fe934c30f512"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Object","fieldName":"data","metadataId":"9863dce34a7a437a8db35fb0f3ac6eea"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"success","metadataId":"3b5796159e5045f5826e4b34a9fccb89"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"code","metadataId":"3376b084a01448df8ca25e952d1ed6ce"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600566206471', N'guns', N'guns$resource$page_list', N'获取资源列表', N'guns', N'ResourceController', N'pageList', N'Resource', N'资源管理', N'172.27.128.1', N'N', N'/resource/pageList', N'GET', N'Y', N'Y', NULL, N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"appCode","metadataId":"b458592f701e4d44ac584f46fc75c7e9"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"resourceName","metadataId":"17df6be838874c9dabd32e26acf27391"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"url","metadataId":"2314991333024881b0f32b19206871ab"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"long","fieldName":"serialVersionUID","metadataId":"299bab9b6f994a9286595f4c1ea4d2c0"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"resourceCode","groupValidationMessage":{"@type":"java.util.HashMap","detail":Set["资源编码为空"]},"metadataId":"ec70283ccc8f447fad0354a81ab44023"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"menuFlag","metadataId":"3bfc8df74fdc4e79845708eea3d66bb4"}]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"message","metadataId":"5168d30622f34f8fbc67b21e6b0bdd3d"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"success","metadataId":"9b2e409cefe14525bcc98709ca997098"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Object","fieldName":"data","metadataId":"3a087a1ec51746b9b32a407e35dbbde6"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"code","metadataId":"f33b0aa79a424031b3cebeadab69dbaf"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600574595074', N'guns', N'guns$resource$get_menu_resource_list', N'获取资源下拉列表', N'guns', N'ResourceController', N'getMenuResourceList', N'Resource', N'资源管理', N'172.27.128.1', N'N', N'/resource/getMenuResourceList', N'GET', N'Y', N'Y', NULL, N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"appCode","metadataId":"b049896ecb984da5afca8d5438d9643d"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"url","metadataId":"f8f4899947f6451da9231ed475c00178"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"menuFlag","metadataId":"80580b3e9d904e57ae51522ca50906b4"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"long","fieldName":"serialVersionUID","metadataId":"a1e38e3c8d2b4b03ace77d8821f1f310"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"resourceName","metadataId":"02cf32166b9f4195a07500772e20a9f5"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"resourceCode","groupValidationMessage":{"@type":"java.util.HashMap","detail":Set["资源编码为空"]},"metadataId":"2aeb6db423984a999953fc52105fda5d"}]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"success","metadataId":"fce17bf1f7b8444cbb3d1c1cff272d8e"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"message","metadataId":"9a4bb750097c43d5b89a981cdf7b846b"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"code","metadataId":"09a4faa4ceaa41d688d9d9761d37a9ce"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Object","fieldName":"data","metadataId":"542cced74d2f465aabb7444a54c04fec"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600574595075', N'guns', N'guns$resource$get_lateral_tree', N'Layui版本--获取资源树列表，用于角色分配接口权限', N'guns', N'ResourceController', N'getLateralTree', N'Resource', N'资源管理', N'172.27.128.1', N'N', N'/resource/getRoleResourceTree', N'GET', N'Y', N'Y', NULL, N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"BigDecimal","fieldName":"roleSort","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["排序不能为空"],"edit":Set["排序不能为空"]},"metadataId":"5422968bedcc47d481ab66f2a2cbfd33"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"List","fieldName":"grantMenuButtonIdList","groupValidationMessage":{"@type":"java.util.HashMap","grantMenuButton":Set["授权菜单按钮Id不能为空"]},"metadataId":"0789c205ffe8493bb3e7771e879b2e23"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["Null","NotNull"],"fieldClassType":"Integer","fieldName":"dataScopeType","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["数据范围类型应该为空"],"edit":Set["数据范围类型应该为空"],"grantDataScope":Set["数据范围类型不能为空"]},"metadataId":"4d575c6fce0342acb01b0092b8bef4c3"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"roleSystemFlag","metadataId":"9d5525233838499d985a04e7d4ccf618"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Integer","fieldName":"statusFlag","metadataId":"67dc402192d147b5b09c5d2d180a6e4e"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"List","fieldName":"grantMenuIdList","groupValidationMessage":{"@type":"java.util.HashMap","grantMenuButton":Set["授权菜单Id不能为空"]},"metadataId":"87bb5af3832b4969a670301e395e81d0"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"roleId","groupValidationMessage":{"@type":"java.util.HashMap","grantMenuButton":Set["roleId不能为空"],"edit":Set["roleId不能为空"],"updateStatus":Set["roleId不能为空"],"grantDataScope":Set["roleId不能为空"],"grantResource":Set["roleId不能为空"],"detail":Set["roleId不能为空"],"delete":Set["roleId不能为空"]},"metadataId":"95066f25c43e4239b7cccf837b4c2138"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"roleTypeCode","metadataId":"9f88bc4518a34ffd8f4cbcca6493c68a"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"roleName","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["角色名称不能为空"],"edit":Set["角色名称不能为空"]},"metadataId":"844b253c831d4f2c93a9d2afe53a4696"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["TableUniqueValue","NotBlank"],"fieldClassType":"String","fieldName":"roleCode","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["角色编码存在重复","角色编码不能为空"],"edit":Set["角色编码存在重复","角色编码不能为空"]},"metadataId":"49641e9b3a7e41a8bdb9298945bf3908"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"remark","metadataId":"c97095df6be94d879bd08026786ac6b8"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"List","fieldName":"grantOrgIdList","metadataId":"8c7e0785926d4424b13cd20b408a5f7f"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"List","fieldName":"grantResourceList","groupValidationMessage":{"@type":"java.util.HashMap","grantResource":Set["授权资源不能为空"]},"metadataId":"e778a02d9d714f3c84788e0b266fe638"}]', N'[]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600574595076', N'guns', N'guns$sys_login_log$page', N'分页查询登录日志', N'guns', N'SysLoginLogController', N'page', N'SysLoginLog', N'登录日志', N'172.27.128.1', N'N', N'/loginLog/page', N'GET', N'Y', N'Y', NULL, N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"llgName","metadataId":"ac514c54f0ef48f2bd8c0586a1d5be03"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"llgMessage","metadataId":"211b6561b8de4a448dee3d8c6d425d06"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"endTime","metadataId":"ea618f6b568d49ef9ca9afc6cdcfdc6c"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"llgSucceed","metadataId":"a2362b3c44784ac3a0ddd961341924f6"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"llgId","groupValidationMessage":{"@type":"java.util.HashMap","detail":Set["llgId不能为空"]},"metadataId":"b6237e64890d4c8186d7c6f772b6ff77"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Long","fieldName":"userId","metadataId":"9fb3f931c3cf43b59fb5bf75cac69fae"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Date","fieldName":"createTime","metadataId":"fdcfc43b76e646879244a1de0b7cac7e"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"beginTime","metadataId":"2983d02a26014b82823bb659c2844dbf"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"llgIpAddress","metadataId":"77eea75b28844961bd5e222ea616086e"}]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"code","metadataId":"4b817b3e2fdf498cbe05d4b62755b95e"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"success","metadataId":"44a79291f7a44b578592bb18a8d888fe"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"message","metadataId":"1a6529e502d34beda7b6f5e062fc7abc"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Object","fieldName":"data","metadataId":"c389e51fd0074b25920a96e36e3ed9f3"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600574595077', N'guns', N'guns$sys_login_log$detail', N'查看详情登录日志', N'guns', N'SysLoginLogController', N'detail', N'SysLoginLog', N'登录日志', N'172.27.128.1', N'N', N'/loginLog/detail', N'GET', N'Y', N'Y', N'Set["detail"]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Date","fieldName":"createTime","metadataId":"ce32d67afe874a9186903ced0b27089a"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"endTime","metadataId":"26d472b7f1764629b847c1ce951e917e"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"llgId","groupValidationMessage":{"@type":"java.util.HashMap","detail":Set["llgId不能为空"]},"metadataId":"49616644adc04a05b53ce1bfb1e51082"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"llgName","metadataId":"43a87df8f27043b6800e450c1118f7b2"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"llgIpAddress","metadataId":"d0639e04fa73475e96e08201e7dfa597"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"llgSucceed","metadataId":"4f7889f178424d3ca686aade1afbc101"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Long","fieldName":"userId","metadataId":"9bbff1c30b154cb8aa8b65dc7c8c01b1"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"beginTime","metadataId":"c90b44d87dba4a678ca4a2faa011ca2c"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"llgMessage","metadataId":"fbccde02b4d64ae6b9cbfef3bc516207"}]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Object","fieldName":"data","metadataId":"b1f18dc765644fcf99ca99fe0c3ee1c8"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"success","metadataId":"daec1be41d4b4726987932bdbbf5c951"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"message","metadataId":"1faf8d1e22f648e0882f10ccc17bfcf7"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"code","metadataId":"179dfd44f54042ab9423964e658ae910"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600574595078', N'guns', N'guns$sys_login_log$delete_all', N'清空登录日志', N'guns', N'SysLoginLogController', N'deleteAll', N'SysLoginLog', N'登录日志', N'172.27.128.1', N'N', N'/loginLog/deleteAll', N'GET', N'Y', N'Y', NULL, N'[]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"success","metadataId":"09dd04a839224231af6508192bce7089"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Object","fieldName":"data","metadataId":"e7954d5dd9654ee6ad31fed879c2990c"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"message","metadataId":"c51b97263a584c34915ad0479fc7084a"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"code","metadataId":"7feab34cbb3e4a57a5cb3c32fd1037ee"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600582983682', N'guns', N'guns$dict_type_view$index_view', N'字典类型管理-列表-视图', N'guns', N'DictTypeViewController', N'indexView', N'DictTypeView', N'字典类型管理相关的界面渲染', N'172.27.128.1', N'Y', N'/view/dictType', N'GET', N'Y', N'Y', NULL, N'[]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"int","fieldName":"hash","metadataId":"9ebd3a6e0c1c4594829709abf033e58d"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"long","fieldName":"serialVersionUID","metadataId":"c95229ca083e4dd28c6f2f854c3c8a19"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"char[]","fieldName":"value","metadataId":"33b2916adfcc48ec9cfcd67227877de0"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"ObjectStreamField[]","fieldName":"serialPersistentFields","metadataId":"82c48d7e8aa644b5977e17db691fc42a"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Comparator","fieldName":"CASE_INSENSITIVE_ORDER","metadataId":"71cc24d3aa2c42999cd79224ead5b882"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600582983683', N'guns', N'guns$dict_type_view$edit_view', N'字典类型管理-编辑-视图', N'guns', N'DictTypeViewController', N'editView', N'DictTypeView', N'字典类型管理相关的界面渲染', N'172.27.128.1', N'Y', N'/view/dictType/editView', N'GET', N'Y', N'Y', NULL, N'[]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"int","fieldName":"hash","metadataId":"1b2c670a6cf84daa8debb68bddf843e0"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"char[]","fieldName":"value","metadataId":"11440f5f30654c089ae5776c4cfb7caf"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Comparator","fieldName":"CASE_INSENSITIVE_ORDER","metadataId":"19c358025d254c7aac7f3e8a85c26bd6"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"long","fieldName":"serialVersionUID","metadataId":"ff6ac420bb7a4460a74a796abe2a6e6a"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"ObjectStreamField[]","fieldName":"serialPersistentFields","metadataId":"fb72074520924e738dc6a5e168546088"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600582983684', N'guns', N'guns$dict_type_view$add_view', N'字典类型管理-添加-视图', N'guns', N'DictTypeViewController', N'addView', N'DictTypeView', N'字典类型管理相关的界面渲染', N'172.27.128.1', N'Y', N'/view/dictType/addView', N'GET', N'Y', N'Y', NULL, N'[]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"int","fieldName":"hash","metadataId":"a569679a216a4100ae74216d4b6c77a2"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"ObjectStreamField[]","fieldName":"serialPersistentFields","metadataId":"35aad752a6724e2fb3ad7d5d53827922"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"char[]","fieldName":"value","metadataId":"e086d8244a4b41c8878c6176d1f2d467"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Comparator","fieldName":"CASE_INSENSITIVE_ORDER","metadataId":"5ed942deca2d4097b91069ea8c9972cc"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"long","fieldName":"serialVersionUID","metadataId":"88d2cc2b152c4069b0583072474d1f42"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600582983685', N'guns', N'guns$hr_position$detail', N'查看详情系统职位', N'guns', N'HrPositionController', N'detail', N'HrPosition', N'系统职位管理', N'172.27.128.1', N'N', N'/hrPosition/detail', N'GET', N'Y', N'Y', N'Set["detail"]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"positionId","groupValidationMessage":{"@type":"java.util.HashMap","edit":Set["主键不能为空"],"detail":Set["主键不能为空"],"delete":Set["主键不能为空"]},"metadataId":"f6bc879a7a4e47ac9430e97b1b8cdc0c"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["TableUniqueValue","NotBlank"],"fieldClassType":"String","fieldName":"positionCode","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["职位编码不能为空","职位编码存在重复"],"edit":Set["职位编码存在重复"]},"metadataId":"54de34898fdc47c7b79ccb77c32b95f3"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["StatusValue","NotNull"],"fieldClassType":"Integer","fieldName":"statusFlag","groupValidationMessage":{"@type":"java.util.HashMap","updateStatus":Set["不正确的状态标识","状态不能为空"]},"metadataId":"9254bf12c3d2455087836767c408108e"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"BigDecimal","fieldName":"positionSort","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["排序不能为空"],"edit":Set["排序不能为空"]},"metadataId":"5414e81a4a81442e9424bc0762e1656a"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"List","fieldName":"positionIds","groupValidationMessage":{"@type":"java.util.HashMap","batchDelete":Set["职位id集合不能为空"]},"metadataId":"65dfeea194d04f15864f020f6a13f543"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"positionName","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["职位名称不能为空"],"edit":Set["职位名称不能为空"]},"metadataId":"488d5d24268c4dbc9795869cdbf1a60d"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"positionRemark","metadataId":"3fd717dd5c924d38a722bf84d3b2ee8b"}]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Object","fieldName":"data","metadataId":"cee365b32b0c41b6a4c4cec7eeba6d6f"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"code","metadataId":"dd419ee51d1441a5baa339d743e9bf39"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"message","metadataId":"0c8734ae40c94c0dba0b9d4089831bd1"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"success","metadataId":"9b458d930182451b80615008bb448569"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600591372290', N'guns', N'guns$hr_position$page', N'分页查询系统职位', N'guns', N'HrPositionController', N'page', N'HrPosition', N'系统职位管理', N'172.27.128.1', N'N', N'/hrPosition/page', N'GET', N'Y', N'Y', NULL, N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"positionRemark","metadataId":"223c3c34ab734200b2f47d0a645ab3b3"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["StatusValue","NotNull"],"fieldClassType":"Integer","fieldName":"statusFlag","groupValidationMessage":{"@type":"java.util.HashMap","updateStatus":Set["不正确的状态标识","状态不能为空"]},"metadataId":"3a1b8125ef7b444cbc2eae1b21df84e6"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"List","fieldName":"positionIds","groupValidationMessage":{"@type":"java.util.HashMap","batchDelete":Set["职位id集合不能为空"]},"metadataId":"dba33acf4df44c608761caa9840d3761"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["TableUniqueValue","NotBlank"],"fieldClassType":"String","fieldName":"positionCode","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["职位编码不能为空","职位编码存在重复"],"edit":Set["职位编码存在重复"]},"metadataId":"6375e6468a37436793d48a533c884024"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"BigDecimal","fieldName":"positionSort","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["排序不能为空"],"edit":Set["排序不能为空"]},"metadataId":"7a0379692f43478883d2c9ff5ae20600"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"positionName","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["职位名称不能为空"],"edit":Set["职位名称不能为空"]},"metadataId":"a6ca4768bbe74bdc818c0cced6ebfd1e"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"positionId","groupValidationMessage":{"@type":"java.util.HashMap","edit":Set["主键不能为空"],"detail":Set["主键不能为空"],"delete":Set["主键不能为空"]},"metadataId":"866c7f2b2566417c9b878e997a40240c"}]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"message","metadataId":"036e879b6a93464e89f54503635ef339"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"success","metadataId":"627a196640a346e19c232d6dabf8de01"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"code","metadataId":"0bbb808c2ded42599cdb5a9e5b35d9c2"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Object","fieldName":"data","metadataId":"72c5a396392b484e8dc10faec5ab50b5"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600591372291', N'guns', N'guns$hr_position$update_status', N'更新职位状态', N'guns', N'HrPositionController', N'updateStatus', N'HrPosition', N'系统职位管理', N'172.27.128.1', N'N', N'/hrPosition/updateStatus', N'POST', N'Y', N'Y', N'Set["updateStatus"]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"BigDecimal","fieldName":"positionSort","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["排序不能为空"],"edit":Set["排序不能为空"]},"metadataId":"6c72b91d9f964d749666ec8ac14e1763"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"List","fieldName":"positionIds","groupValidationMessage":{"@type":"java.util.HashMap","batchDelete":Set["职位id集合不能为空"]},"metadataId":"35b1f5f8fb6247b9ac6c59eb1b2ad048"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["StatusValue","NotNull"],"fieldClassType":"Integer","fieldName":"statusFlag","groupValidationMessage":{"@type":"java.util.HashMap","updateStatus":Set["不正确的状态标识","状态不能为空"]},"metadataId":"d1349834f8a24bbfb60179cf36e4e178"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"positionId","groupValidationMessage":{"@type":"java.util.HashMap","edit":Set["主键不能为空"],"detail":Set["主键不能为空"],"delete":Set["主键不能为空"]},"metadataId":"550b5c6d0e8043189218d66015ce4d07"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"positionRemark","metadataId":"eded213d5741429a8bf31a0b61116bca"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"positionName","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["职位名称不能为空"],"edit":Set["职位名称不能为空"]},"metadataId":"ca88b812ca7c4140b9206ee5b868be66"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["TableUniqueValue","NotBlank"],"fieldClassType":"String","fieldName":"positionCode","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["职位编码不能为空","职位编码存在重复"],"edit":Set["职位编码存在重复"]},"metadataId":"04362669eeb94e9f9fbb144c66f4dcc8"}]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"code","metadataId":"c30dcef095c84e4da221d4115af21bd0"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Object","fieldName":"data","metadataId":"ee6113c940d64f0e9766ef2e50d1a7ac"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"success","metadataId":"154700f9640a4751a1302017a1c8fad7"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"message","metadataId":"f4f9466428ad418f937b9a81061ad056"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600591372292', N'guns', N'guns$hr_position$delete', N'删除系统职位', N'guns', N'HrPositionController', N'delete', N'HrPosition', N'系统职位管理', N'172.27.128.1', N'N', N'/hrPosition/delete', N'POST', N'Y', N'Y', N'Set["delete"]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"BigDecimal","fieldName":"positionSort","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["排序不能为空"],"edit":Set["排序不能为空"]},"metadataId":"aac50a2003b540549a24bba60cbc3376"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"List","fieldName":"positionIds","groupValidationMessage":{"@type":"java.util.HashMap","batchDelete":Set["职位id集合不能为空"]},"metadataId":"b62bea4c515d413f9edc33846b3c66bf"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"positionRemark","metadataId":"8ece248fe5a64b859b8c5fe03e77f467"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["TableUniqueValue","NotBlank"],"fieldClassType":"String","fieldName":"positionCode","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["职位编码不能为空","职位编码存在重复"],"edit":Set["职位编码存在重复"]},"metadataId":"f60e45f12a8c45f78c3ee54ae047a950"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["StatusValue","NotNull"],"fieldClassType":"Integer","fieldName":"statusFlag","groupValidationMessage":{"@type":"java.util.HashMap","updateStatus":Set["不正确的状态标识","状态不能为空"]},"metadataId":"4d86ad48b43a454a9fbe7740d9dacf6a"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"positionId","groupValidationMessage":{"@type":"java.util.HashMap","edit":Set["主键不能为空"],"detail":Set["主键不能为空"],"delete":Set["主键不能为空"]},"metadataId":"ca6d4e6aab17480ca54086c9ec83c22c"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"positionName","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["职位名称不能为空"],"edit":Set["职位名称不能为空"]},"metadataId":"d46207305096479e9f2f5ee60735895c"}]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"code","metadataId":"f68da0a20f634e1d90f19c92c0616f24"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"message","metadataId":"54d94b450acf455c9c5f53f220a6ab51"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Object","fieldName":"data","metadataId":"c85fa624eec24ebe81083fba454d422c"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"success","metadataId":"4a28678ac19944c5b3f78bf9ccbacdee"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600599760898', N'guns', N'guns$hr_position$list', N'获取全部系统职位', N'guns', N'HrPositionController', N'list', N'HrPosition', N'系统职位管理', N'172.27.128.1', N'N', N'/hrPosition/list', N'GET', N'Y', N'Y', NULL, N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"List","fieldName":"positionIds","groupValidationMessage":{"@type":"java.util.HashMap","batchDelete":Set["职位id集合不能为空"]},"metadataId":"03075675d07f4d92865a4bd326f1c1a2"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"positionName","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["职位名称不能为空"],"edit":Set["职位名称不能为空"]},"metadataId":"529869907215421d984e3e9f589f016c"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"BigDecimal","fieldName":"positionSort","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["排序不能为空"],"edit":Set["排序不能为空"]},"metadataId":"38cc16a5825a47319a45fcce2ce6f37c"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"positionId","groupValidationMessage":{"@type":"java.util.HashMap","edit":Set["主键不能为空"],"detail":Set["主键不能为空"],"delete":Set["主键不能为空"]},"metadataId":"4f2fe990747140f6a912a407a79f17b2"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["TableUniqueValue","NotBlank"],"fieldClassType":"String","fieldName":"positionCode","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["职位编码不能为空","职位编码存在重复"],"edit":Set["职位编码存在重复"]},"metadataId":"caa7fd672b5945dc846e4621202549d9"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["StatusValue","NotNull"],"fieldClassType":"Integer","fieldName":"statusFlag","groupValidationMessage":{"@type":"java.util.HashMap","updateStatus":Set["不正确的状态标识","状态不能为空"]},"metadataId":"23f18bbedaf14ce98bdbb853282415b5"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"positionRemark","metadataId":"a3f8f08ce0144cd7815d7218e2426d2a"}]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"message","metadataId":"5f0326612e644d508ec7d2f292c69ed9"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Object","fieldName":"data","metadataId":"b15236e84e5c403bafb17cd421169cc0"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"success","metadataId":"47f5b56c1aa843eb805a54eeac40ffc9"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"code","metadataId":"a67a933b051b428199ce28319b5e8b68"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600599760899', N'guns', N'guns$hr_position$batch_delete', N'批量删除系统职位', N'guns', N'HrPositionController', N'batchDelete', N'HrPosition', N'系统职位管理', N'172.27.128.1', N'N', N'/hrPosition/batchDelete', N'POST', N'Y', N'Y', N'Set["batchDelete"]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"List","fieldName":"positionIds","groupValidationMessage":{"@type":"java.util.HashMap","batchDelete":Set["职位id集合不能为空"]},"metadataId":"4020bb1fd1604c5c898234884aceb40d"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"positionName","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["职位名称不能为空"],"edit":Set["职位名称不能为空"]},"metadataId":"226fe5dd7e9e4e28a750116d09bf31e9"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["TableUniqueValue","NotBlank"],"fieldClassType":"String","fieldName":"positionCode","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["职位编码不能为空","职位编码存在重复"],"edit":Set["职位编码存在重复"]},"metadataId":"e652d3a01b224aa992f12ab364bc127f"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"positionId","groupValidationMessage":{"@type":"java.util.HashMap","edit":Set["主键不能为空"],"detail":Set["主键不能为空"],"delete":Set["主键不能为空"]},"metadataId":"35d466755c95464085c1f7c444828fd5"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"BigDecimal","fieldName":"positionSort","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["排序不能为空"],"edit":Set["排序不能为空"]},"metadataId":"a5fb1311f52b40af829fe279b8dbba41"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["StatusValue","NotNull"],"fieldClassType":"Integer","fieldName":"statusFlag","groupValidationMessage":{"@type":"java.util.HashMap","updateStatus":Set["不正确的状态标识","状态不能为空"]},"metadataId":"30a3a911222a4ce99f6eafe3557efaa8"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"positionRemark","metadataId":"1519a71cd59a46c493fcdf48926cbb47"}]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Object","fieldName":"data","metadataId":"2f566736163f472fb842b78c7b2ff713"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"success","metadataId":"a6b708248d02499a840cad26beb0abb5"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"message","metadataId":"91d2b7dde4e348fcb18ec74a390c8c5e"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"code","metadataId":"357eb044790d40d1b696a6286a422b4c"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600599760900', N'guns', N'guns$hr_position$edit', N'编辑系统职位', N'guns', N'HrPositionController', N'edit', N'HrPosition', N'系统职位管理', N'172.27.128.1', N'N', N'/hrPosition/edit', N'POST', N'Y', N'Y', N'Set["edit"]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["StatusValue","NotNull"],"fieldClassType":"Integer","fieldName":"statusFlag","groupValidationMessage":{"@type":"java.util.HashMap","updateStatus":Set["不正确的状态标识","状态不能为空"]},"metadataId":"9dbef493e1704696abc4ee98e5922a0c"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"positionId","groupValidationMessage":{"@type":"java.util.HashMap","edit":Set["主键不能为空"],"detail":Set["主键不能为空"],"delete":Set["主键不能为空"]},"metadataId":"d288b019cc6845598d4dc337c9b423aa"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"positionName","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["职位名称不能为空"],"edit":Set["职位名称不能为空"]},"metadataId":"b76dc21bbae746cdb77b7f00a767cbfd"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"List","fieldName":"positionIds","groupValidationMessage":{"@type":"java.util.HashMap","batchDelete":Set["职位id集合不能为空"]},"metadataId":"3ad26fc1454241a493c6920e69920164"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"BigDecimal","fieldName":"positionSort","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["排序不能为空"],"edit":Set["排序不能为空"]},"metadataId":"6b2af7e16c744c84b0399be08ce5e368"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["TableUniqueValue","NotBlank"],"fieldClassType":"String","fieldName":"positionCode","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["职位编码不能为空","职位编码存在重复"],"edit":Set["职位编码存在重复"]},"metadataId":"7898ad9237af45f3a5e3a5b0d57348e6"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"positionRemark","metadataId":"764ff250fddc4a98a2db9e921a9c37cb"}]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"message","metadataId":"eec0929d68894162a68421f2dd7d0d9e"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"success","metadataId":"e699aba597c445c8886410f5f708c222"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"code","metadataId":"6ef84e1feb0349dfad84be35e05ee5f9"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Object","fieldName":"data","metadataId":"046682f4a0c9408f8ded883ccab44b7f"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600599760901', N'guns', N'guns$hr_position$add', N'添加系统职位', N'guns', N'HrPositionController', N'add', N'HrPosition', N'系统职位管理', N'172.27.128.1', N'N', N'/hrPosition/add', N'POST', N'Y', N'Y', N'Set["add"]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"positionName","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["职位名称不能为空"],"edit":Set["职位名称不能为空"]},"metadataId":"aa88ecf77dfb44b1b0744c6967bc3a67"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"BigDecimal","fieldName":"positionSort","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["排序不能为空"],"edit":Set["排序不能为空"]},"metadataId":"c225d62d45814c3aaaf2fe67d5b989ae"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"positionId","groupValidationMessage":{"@type":"java.util.HashMap","edit":Set["主键不能为空"],"detail":Set["主键不能为空"],"delete":Set["主键不能为空"]},"metadataId":"4d76320e714d4a789bc4967096af8b83"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"List","fieldName":"positionIds","groupValidationMessage":{"@type":"java.util.HashMap","batchDelete":Set["职位id集合不能为空"]},"metadataId":"0c3f2bd903d34180bbd8f015aeb486d3"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["TableUniqueValue","NotBlank"],"fieldClassType":"String","fieldName":"positionCode","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["职位编码不能为空","职位编码存在重复"],"edit":Set["职位编码存在重复"]},"metadataId":"d5a1b26b91794bebb2624d52f0213e23"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["StatusValue","NotNull"],"fieldClassType":"Integer","fieldName":"statusFlag","groupValidationMessage":{"@type":"java.util.HashMap","updateStatus":Set["不正确的状态标识","状态不能为空"]},"metadataId":"f193192727a2431fb6a998fa3d097f76"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"positionRemark","metadataId":"102755caf0844100ad799a814c6c7266"}]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"success","metadataId":"339ba5d50a234a2db3e9ff74d19495d2"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Object","fieldName":"data","metadataId":"577638e37e204535954ca9a2d7994c01"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"message","metadataId":"4aa181a13c4f4587ad1c525a624b1ac5"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"code","metadataId":"f7c85e14ef684e9790fbc350551d4eaf"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600608149505', N'guns', N'guns$monitor_status$get_system_info', N'获取系统信息', N'guns', N'MonitorStatusController', N'getSystemInfo', N'MonitorStatus', N'监控的控制器', N'172.27.128.1', N'N', N'/getSystemInfo', N'GET', N'Y', N'Y', NULL, N'[]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Object","fieldName":"data","metadataId":"77b1fc4ee63546298d874c15c7babeef"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"success","metadataId":"bdb79c8f847546beb9a15dd3d67881c5"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"message","metadataId":"007aa5499c44455ea8cd9392d8648414"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"code","metadataId":"1db7b20c6eba4d45a522aea3672d02a5"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600608149506', N'guns', N'guns$sys_menu$edit', N'编辑系统菜单', N'guns', N'SysMenuController', N'edit', N'SysMenu', N'菜单管理', N'172.27.128.1', N'N', N'/sysMenu/edit', N'POST', N'Y', N'Y', N'Set["edit"]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"remark","metadataId":"783a4dfb58cd4889b36700e482beb98f"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"antdvIcon","metadataId":"53d1ff5bd4b14ba2abab7ec243c75f9f"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"layuiPath","metadataId":"0e730a716e714d1082c3a38e324ceeb9"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"antdvRouter","metadataId":"d0f5fe3bde5b46cb926f41e8eaf07be4"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["TableUniqueValue","NotBlank"],"fieldClassType":"String","fieldName":"menuName","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["菜单名称不能为空","菜单名称存在重复"],"edit":Set["菜单名称不能为空","菜单名称存在重复"]},"metadataId":"a4347adcfb6944839e0b0bbdcda24ae1"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"appCode","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["appCode不能为空"],"getAppMenusAntdVue":Set["appCode不能为空"],"edit":Set["appCode不能为空"]},"metadataId":"65e4803ab4434c76a0684ae061f02b03"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["FlagValue"],"fieldClassType":"String","fieldName":"visible","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["是否可见格式错误，正确格式应该Y或者N"],"edit":Set["是否可见格式错误，正确格式应该Y或者N"]},"metadataId":"65693cc51ad646bcb522e6d624e15b69"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"layuiIcon","metadataId":"39000553aff14f5885cb0a2e95e362f9"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"menuParentId","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["menuParentId不能为空"],"edit":Set["menuParentId不能为空"]},"metadataId":"f99a15ad7d0743308c0517449467dc23"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"antdvComponent","metadataId":"b6ad2564cdeb4245b57a7bf16f88e33f"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"menuId","groupValidationMessage":{"@type":"java.util.HashMap","edit":Set["menuId不能为空"],"detail":Set["menuId不能为空"],"delete":Set["menuId不能为空"]},"metadataId":"e3325926711344bb9bc1e2018de338dd"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"antdvLinkUrl","metadataId":"8697f3ab5658472da8514dad279dd39a"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Integer","fieldName":"antdvLinkOpenType","metadataId":"afc9458c6e6345cc822688e95b797cd6"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"BigDecimal","fieldName":"menuSort","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["排序不能为空"],"edit":Set["排序不能为空"]},"metadataId":"01f8392932fe4548b0c28e25a44f0828"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["TableUniqueValue","NotBlank"],"fieldClassType":"String","fieldName":"menuCode","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["菜单的编码存在重复","菜单的编码不能为空"],"edit":Set["菜单的编码存在重复","菜单的编码不能为空"]},"metadataId":"e4ddb6b48401451a9c8b8306b2aa31fc"}]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"code","metadataId":"043c8c7785bd475ab6778f065f9895f6"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Object","fieldName":"data","metadataId":"af57f5c0482c4534a6cae36019793ee8"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"success","metadataId":"31f9d58274004c1a9afc3ae1c51609d0"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"message","metadataId":"50eb8ce29b974f3688970928fb52fb16"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600612343809', N'guns', N'guns$sys_menu$add', N'添加系统菜单', N'guns', N'SysMenuController', N'add', N'SysMenu', N'菜单管理', N'172.27.128.1', N'N', N'/sysMenu/add', N'POST', N'Y', N'Y', N'Set["add"]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Integer","fieldName":"antdvLinkOpenType","metadataId":"f90f7cbc0db44564ab464b7041ee73a1"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"antdvIcon","metadataId":"e929e911af2b48819549bc49f4fa098e"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"menuParentId","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["menuParentId不能为空"],"edit":Set["menuParentId不能为空"]},"metadataId":"9734a2d210e7486480b3d70518f4f1f7"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"appCode","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["appCode不能为空"],"getAppMenusAntdVue":Set["appCode不能为空"],"edit":Set["appCode不能为空"]},"metadataId":"7ae2948c0e5849e6951410ebfd879324"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"remark","metadataId":"65474f0fc575464681b140ba5ff86e07"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"antdvLinkUrl","metadataId":"7acfbbbafdc64b2791694a602eb5973a"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"antdvComponent","metadataId":"ae92675e296248c18f7b5c89e9532f6f"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"antdvRouter","metadataId":"49ce2584577f4e19b963328ee0926ac6"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["TableUniqueValue","NotBlank"],"fieldClassType":"String","fieldName":"menuCode","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["菜单的编码存在重复","菜单的编码不能为空"],"edit":Set["菜单的编码存在重复","菜单的编码不能为空"]},"metadataId":"f9157471837946b9b11403869f294cff"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"BigDecimal","fieldName":"menuSort","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["排序不能为空"],"edit":Set["排序不能为空"]},"metadataId":"b1bb73d0dde2445180ce8505e32e2f91"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"layuiIcon","metadataId":"beda8ea3fc1b4859a33b099df1119923"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["TableUniqueValue","NotBlank"],"fieldClassType":"String","fieldName":"menuName","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["菜单名称不能为空","菜单名称存在重复"],"edit":Set["菜单名称不能为空","菜单名称存在重复"]},"metadataId":"975f878d8c754ea28ee9be7b0e8b3c38"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"layuiPath","metadataId":"96a15826908a46ae9024aa969b628c3f"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"menuId","groupValidationMessage":{"@type":"java.util.HashMap","edit":Set["menuId不能为空"],"detail":Set["menuId不能为空"],"delete":Set["menuId不能为空"]},"metadataId":"c4a5ae5b01934aa98f16320b2980d11e"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["FlagValue"],"fieldClassType":"String","fieldName":"visible","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["是否可见格式错误，正确格式应该Y或者N"],"edit":Set["是否可见格式错误，正确格式应该Y或者N"]},"metadataId":"1eaf98faf0514ecf9219b1b8f76ff826"}]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Object","fieldName":"data","metadataId":"7488331c1a2f4dffba204aa2190138e1"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"message","metadataId":"3d62297da26049a8baee01c2d7824b1f"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"code","metadataId":"d42da04f7ce84c6d97f62852af9ebde0"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"success","metadataId":"17ba474696aa481285c75ebe05f1205e"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600612343810', N'guns', N'guns$sys_menu$delete', N'删除系统菜单', N'guns', N'SysMenuController', N'delete', N'SysMenu', N'菜单管理', N'172.27.128.1', N'N', N'/sysMenu/delete', N'POST', N'Y', N'Y', N'Set["delete"]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"antdvRouter","metadataId":"8d45b3e5d6184baa9ccc38acdc13407c"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"layuiPath","metadataId":"d64966a73aed424993394e293494c3de"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Integer","fieldName":"antdvLinkOpenType","metadataId":"19746bdf262046c9b46294872754eb28"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"menuId","groupValidationMessage":{"@type":"java.util.HashMap","edit":Set["menuId不能为空"],"detail":Set["menuId不能为空"],"delete":Set["menuId不能为空"]},"metadataId":"3d9f92305e8240eaa78c4ad2599973d9"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["TableUniqueValue","NotBlank"],"fieldClassType":"String","fieldName":"menuName","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["菜单名称不能为空","菜单名称存在重复"],"edit":Set["菜单名称不能为空","菜单名称存在重复"]},"metadataId":"aa04c98a368f4f70a398f7626d6262e6"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"antdvLinkUrl","metadataId":"75db227990da4d2a8c5178095a801c2e"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"remark","metadataId":"ab1f1fe83c6c428d99146ac72a81eaec"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"appCode","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["appCode不能为空"],"getAppMenusAntdVue":Set["appCode不能为空"],"edit":Set["appCode不能为空"]},"metadataId":"9db45bccc97a47d997d2aab7ca57bf24"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["TableUniqueValue","NotBlank"],"fieldClassType":"String","fieldName":"menuCode","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["菜单的编码存在重复","菜单的编码不能为空"],"edit":Set["菜单的编码存在重复","菜单的编码不能为空"]},"metadataId":"b05e282137e743bbb530145f0f7435c9"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"layuiIcon","metadataId":"e352b307192a4887abdd73a737d7ef09"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"antdvIcon","metadataId":"973dd0f66f2b4accb752eb5fe3670327"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["FlagValue"],"fieldClassType":"String","fieldName":"visible","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["是否可见格式错误，正确格式应该Y或者N"],"edit":Set["是否可见格式错误，正确格式应该Y或者N"]},"metadataId":"fa4fbd9a483f434c86ac185242356303"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"antdvComponent","metadataId":"1525b2cffaac45c495eec7095234b924"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"menuParentId","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["menuParentId不能为空"],"edit":Set["menuParentId不能为空"]},"metadataId":"6154c41bdc2e4c86ae4d914fb6c59028"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"BigDecimal","fieldName":"menuSort","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["排序不能为空"],"edit":Set["排序不能为空"]},"metadataId":"99c73fd83b7c4c20b901752a33a59d1e"}]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"code","metadataId":"04a045118667452b9f2c72f5019d8601"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"message","metadataId":"2fdd8cd4e7b64fb09c131027025ccd5e"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Object","fieldName":"data","metadataId":"de63a09c92854a53a40d7983c2806c46"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"success","metadataId":"53c399aa088e415f933e9482804e9187"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600616538113', N'guns', N'guns$sys_menu$layui_list', N'获取菜单列表（layui版本）', N'guns', N'SysMenuController', N'layuiList', N'SysMenu', N'菜单管理', N'172.27.128.1', N'N', N'/sysMenu/layuiList', N'GET', N'Y', N'Y', NULL, N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["TableUniqueValue","NotBlank"],"fieldClassType":"String","fieldName":"menuCode","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["菜单的编码存在重复","菜单的编码不能为空"],"edit":Set["菜单的编码存在重复","菜单的编码不能为空"]},"metadataId":"155a90c559324bcab7505fc7da88468e"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"menuParentId","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["menuParentId不能为空"],"edit":Set["menuParentId不能为空"]},"metadataId":"7bdb365418094e83a9a162b8556a1729"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"antdvRouter","metadataId":"33e2a30caae14b799f23544b3254e2b7"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"layuiPath","metadataId":"4ecec7e38ec741a7bae87335cb88e617"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"BigDecimal","fieldName":"menuSort","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["排序不能为空"],"edit":Set["排序不能为空"]},"metadataId":"af3e82be68114f86b957fb9c11497b26"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"antdvLinkUrl","metadataId":"f2875bf9bca64283836df833dbbc99ae"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"antdvIcon","metadataId":"ba95cf6ea4e14749b36158905f13434a"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"menuId","groupValidationMessage":{"@type":"java.util.HashMap","edit":Set["menuId不能为空"],"detail":Set["menuId不能为空"],"delete":Set["menuId不能为空"]},"metadataId":"7d47581bad6d40ebb9b82eeef5bd4f7f"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["TableUniqueValue","NotBlank"],"fieldClassType":"String","fieldName":"menuName","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["菜单名称不能为空","菜单名称存在重复"],"edit":Set["菜单名称不能为空","菜单名称存在重复"]},"metadataId":"3f94f6f79f1444f59cb2ec62c0a1c35a"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"layuiIcon","metadataId":"fe8c5bd9ede744bfba1bc29a6d7cff9d"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"remark","metadataId":"0a3ca5aa8ce84954a1f77a275ac97ae6"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Integer","fieldName":"antdvLinkOpenType","metadataId":"7a9eab666b1e4c408ab5d60640638d98"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["FlagValue"],"fieldClassType":"String","fieldName":"visible","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["是否可见格式错误，正确格式应该Y或者N"],"edit":Set["是否可见格式错误，正确格式应该Y或者N"]},"metadataId":"59e99f36404146fbb523d05365afe980"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"appCode","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["appCode不能为空"],"getAppMenusAntdVue":Set["appCode不能为空"],"edit":Set["appCode不能为空"]},"metadataId":"9e4bbf65369a4f58b4ddf4befcb5ad45"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"antdvComponent","metadataId":"279c440f29e544bda1f4ce9526e24d86"}]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"code","metadataId":"f29d291ffe934c79a9f327401ca25305"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"message","metadataId":"81ad230fa67e4fff8347416dc2a72510"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Object","fieldName":"data","metadataId":"462290814ec64f54905500710468a7b2"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"success","metadataId":"3a96f149c8584eb5bf96454a739625ed"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600620732418', N'guns', N'guns$sys_menu$layui_select_parent_menu_tree_list', N'获取菜单的树形列表（用于选择上级菜单）（layui版本）', N'guns', N'SysMenuController', N'layuiSelectParentMenuTreeList', N'SysMenu', N'菜单管理', N'172.27.128.1', N'N', N'/sysMenu/layuiSelectParentMenuTreeList', N'GET', N'Y', N'Y', NULL, N'[]', N'[]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600620732419', N'guns', N'guns$sys_menu$tree', N'获取系统菜单树，用于新增，编辑时选择上级节点', N'guns', N'SysMenuController', N'tree', N'SysMenu', N'菜单管理', N'172.27.128.1', N'N', N'/sysMenu/tree', N'GET', N'Y', N'Y', NULL, N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"remark","metadataId":"9bf4d712d9dc4c6d9cd05b94b160bd0e"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"menuId","groupValidationMessage":{"@type":"java.util.HashMap","edit":Set["menuId不能为空"],"detail":Set["menuId不能为空"],"delete":Set["menuId不能为空"]},"metadataId":"63c558f2b26646bc9c271b23ed420266"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["TableUniqueValue","NotBlank"],"fieldClassType":"String","fieldName":"menuCode","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["菜单的编码存在重复","菜单的编码不能为空"],"edit":Set["菜单的编码存在重复","菜单的编码不能为空"]},"metadataId":"94173cf6e2754822a76a7c920b8906ab"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"layuiPath","metadataId":"cdbc2b8ddf114ee1938a90265d7c65a2"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["FlagValue"],"fieldClassType":"String","fieldName":"visible","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["是否可见格式错误，正确格式应该Y或者N"],"edit":Set["是否可见格式错误，正确格式应该Y或者N"]},"metadataId":"6e881c529979484d837545cae3c2cf14"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"antdvLinkUrl","metadataId":"4b82b7de81074acc841f9d97674c170d"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Integer","fieldName":"antdvLinkOpenType","metadataId":"a20d14d646824afd8592895688cf0c3e"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"appCode","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["appCode不能为空"],"getAppMenusAntdVue":Set["appCode不能为空"],"edit":Set["appCode不能为空"]},"metadataId":"372eb25fcb2740a29a1b13916618a6c0"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"layuiIcon","metadataId":"bcdf104fe97a49f690391c4d0326056e"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"antdvRouter","metadataId":"ce6a7a3a09464f529c52482ea5628de3"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"BigDecimal","fieldName":"menuSort","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["排序不能为空"],"edit":Set["排序不能为空"]},"metadataId":"b0ca184781464a238c155081408d986a"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"antdvIcon","metadataId":"c7e610ef8b78479f9c105c456c70a5b2"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"antdvComponent","metadataId":"66b5986dd3624ebf93de09228c6a0f65"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["TableUniqueValue","NotBlank"],"fieldClassType":"String","fieldName":"menuName","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["菜单名称不能为空","菜单名称存在重复"],"edit":Set["菜单名称不能为空","菜单名称存在重复"]},"metadataId":"05bee61e0e9e4c0cb4e76c94263640eb"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"menuParentId","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["menuParentId不能为空"],"edit":Set["menuParentId不能为空"]},"metadataId":"396c4aff9d5940889e701e18c1e7db86"}]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"code","metadataId":"fc625f65d76143daa18b1cad7bed3080"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"message","metadataId":"204fca854f954df58d20c6a1a53fee90"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"success","metadataId":"892a76242afc4675b91d43030d6298bf"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Object","fieldName":"data","metadataId":"824701355d3a4eaa89b804fd121a58aa"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600620732420', N'guns', N'guns$sys_menu$menu_and_button_tree', N'获取系统菜单和按钮的树，用于角色分配菜单按钮（layui版本使用）', N'guns', N'SysMenuController', N'menuAndButtonTree', N'SysMenu', N'菜单管理', N'172.27.128.1', N'N', N'/sysMenu/menuAndButtonTree', N'GET', N'Y', N'Y', NULL, N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"roleTypeCode","metadataId":"7919aca9ae3c4833bfba4b6c5b61352e"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"List","fieldName":"grantMenuButtonIdList","groupValidationMessage":{"@type":"java.util.HashMap","grantMenuButton":Set["授权菜单按钮Id不能为空"]},"metadataId":"074001636c964d0387d31b6cffbcf173"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Integer","fieldName":"statusFlag","metadataId":"711ef6386b28418ca5ec7b7853b44061"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"BigDecimal","fieldName":"roleSort","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["排序不能为空"],"edit":Set["排序不能为空"]},"metadataId":"f86c6ccdc8c04867912842f6b8c7c8bd"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"List","fieldName":"grantResourceList","groupValidationMessage":{"@type":"java.util.HashMap","grantResource":Set["授权资源不能为空"]},"metadataId":"9dd01908fda344c492e4ced36b27d4ec"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["Null","NotNull"],"fieldClassType":"Integer","fieldName":"dataScopeType","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["数据范围类型应该为空"],"edit":Set["数据范围类型应该为空"],"grantDataScope":Set["数据范围类型不能为空"]},"metadataId":"eb8c78c0be9e431a85c971400dfadf95"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"roleName","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["角色名称不能为空"],"edit":Set["角色名称不能为空"]},"metadataId":"45b89dd94ac247eaa8c9a315e44a093c"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"roleSystemFlag","metadataId":"41cb801a39d84e1dab9841fe22514db0"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"roleId","groupValidationMessage":{"@type":"java.util.HashMap","grantMenuButton":Set["roleId不能为空"],"edit":Set["roleId不能为空"],"updateStatus":Set["roleId不能为空"],"grantDataScope":Set["roleId不能为空"],"grantResource":Set["roleId不能为空"],"detail":Set["roleId不能为空"],"delete":Set["roleId不能为空"]},"metadataId":"0560a1d90e5c43678ef06980f1eff279"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["TableUniqueValue","NotBlank"],"fieldClassType":"String","fieldName":"roleCode","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["角色编码存在重复","角色编码不能为空"],"edit":Set["角色编码存在重复","角色编码不能为空"]},"metadataId":"9581f8ac77e5411d926e9068a62ae1b0"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"remark","metadataId":"a6a4e5ca3704496798e511fd1aafd232"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"List","fieldName":"grantOrgIdList","metadataId":"04aba5a98dfb400a9c1fb42f5d7646e3"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"List","fieldName":"grantMenuIdList","groupValidationMessage":{"@type":"java.util.HashMap","grantMenuButton":Set["授权菜单Id不能为空"]},"metadataId":"bd026aecc5b74a699ce87d0226d2d50c"}]', N'[]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600620732421', N'guns', N'guns$sys_menu$get_left_menus_antdv', N'获取系统所有菜单（适用于登录后获取左侧菜单）（适配antd vue版本）', N'guns', N'SysMenuController', N'getLeftMenusAntdv', N'SysMenu', N'菜单管理', N'172.27.128.1', N'N', N'/sysMenu/getLeftMenusAntdv', N'GET', N'Y', N'N', NULL, N'[]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Object","fieldName":"data","metadataId":"b8f6766a1ba44e78a73c95940ddf0a79"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"success","metadataId":"f302dd9d569f4feab2cfca4b35e076ed"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"message","metadataId":"d50133b5058643e09becfc29c9e35867"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"code","metadataId":"2b6bf599417942499b8dec206764ab72"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600620732422', N'guns', N'guns$sys_menu$menu_and_button_tree_children', N'获取系统菜单和按钮的树，用于角色分配菜单按钮（antd vue版本使用）', N'guns', N'SysMenuController', N'menuAndButtonTreeChildren', N'SysMenu', N'菜单管理', N'172.27.128.1', N'N', N'/sysMenu/menuAndButtonTreeChildren', N'GET', N'Y', N'Y', NULL, N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"remark","metadataId":"6d0d349fe1574fbb892e55cb78f6cf77"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"List","fieldName":"grantMenuButtonIdList","groupValidationMessage":{"@type":"java.util.HashMap","grantMenuButton":Set["授权菜单按钮Id不能为空"]},"metadataId":"1330ef23694f43e0befe5aa22d96acb7"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["TableUniqueValue","NotBlank"],"fieldClassType":"String","fieldName":"roleCode","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["角色编码存在重复","角色编码不能为空"],"edit":Set["角色编码存在重复","角色编码不能为空"]},"metadataId":"1678104009574fad97e8074a0ea944f4"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"List","fieldName":"grantMenuIdList","groupValidationMessage":{"@type":"java.util.HashMap","grantMenuButton":Set["授权菜单Id不能为空"]},"metadataId":"031b39916d3d4bf480464d12f2139d57"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Integer","fieldName":"statusFlag","metadataId":"e5553f62b2a3466fad64de933176314b"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"BigDecimal","fieldName":"roleSort","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["排序不能为空"],"edit":Set["排序不能为空"]},"metadataId":"ea1187688b084715aa7becc7863dce16"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"List","fieldName":"grantResourceList","groupValidationMessage":{"@type":"java.util.HashMap","grantResource":Set["授权资源不能为空"]},"metadataId":"c93e32872804412bb07ff3df9b918ac1"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"roleName","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["角色名称不能为空"],"edit":Set["角色名称不能为空"]},"metadataId":"10a4df30aee54e72be19d5973224b0a2"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"roleTypeCode","metadataId":"9255633939d9478ebf176db364582fbb"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"roleId","groupValidationMessage":{"@type":"java.util.HashMap","grantMenuButton":Set["roleId不能为空"],"edit":Set["roleId不能为空"],"updateStatus":Set["roleId不能为空"],"grantDataScope":Set["roleId不能为空"],"grantResource":Set["roleId不能为空"],"detail":Set["roleId不能为空"],"delete":Set["roleId不能为空"]},"metadataId":"9ef7558d28214cfa96f2ca2d52aec1fc"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"roleSystemFlag","metadataId":"3ca4461740a14b719fb5e4e3a04bff4e"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["Null","NotNull"],"fieldClassType":"Integer","fieldName":"dataScopeType","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["数据范围类型应该为空"],"edit":Set["数据范围类型应该为空"],"grantDataScope":Set["数据范围类型不能为空"]},"metadataId":"78ba876e071a4fcebc83709344386388"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"List","fieldName":"grantOrgIdList","metadataId":"9d2e061f6eda429d8aad26a58b797c67"}]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Object","fieldName":"data","metadataId":"6e68b302d516400f9bc0ee76b9309c76"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"code","metadataId":"03fa2a8908b748099256edb1c67c5335"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"success","metadataId":"ffcbddb41c2a4272b4b0eaf560ac86b0"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"message","metadataId":"0078e30793684934962fafea8e474220"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600620732423', N'guns', N'guns$sys_menu$detail', N'查看系统菜单', N'guns', N'SysMenuController', N'detail', N'SysMenu', N'菜单管理', N'172.27.128.1', N'N', N'/sysMenu/detail', N'GET', N'Y', N'Y', N'Set["detail"]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"menuParentId","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["menuParentId不能为空"],"edit":Set["menuParentId不能为空"]},"metadataId":"87cdb50a6a9348589044b2152372ef81"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"layuiPath","metadataId":"36e26b95da884598865c075c797313e9"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["TableUniqueValue","NotBlank"],"fieldClassType":"String","fieldName":"menuName","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["菜单名称不能为空","菜单名称存在重复"],"edit":Set["菜单名称不能为空","菜单名称存在重复"]},"metadataId":"45d060951a574e48a20ebefc8154ecaf"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"layuiIcon","metadataId":"9e3d14c6209f4b6385e713b550d32f98"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"antdvComponent","metadataId":"606a52d778f2481d98a398d5ccec8ac2"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"antdvIcon","metadataId":"1d8cfac0e6b04ce5bb9a7ac1ee1e27ac"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["FlagValue"],"fieldClassType":"String","fieldName":"visible","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["是否可见格式错误，正确格式应该Y或者N"],"edit":Set["是否可见格式错误，正确格式应该Y或者N"]},"metadataId":"55f6c57d6ec74998899edeb896c4e89f"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["TableUniqueValue","NotBlank"],"fieldClassType":"String","fieldName":"menuCode","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["菜单的编码存在重复","菜单的编码不能为空"],"edit":Set["菜单的编码存在重复","菜单的编码不能为空"]},"metadataId":"cb9b45d0ff26435b88cf45982c1d6c60"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"antdvLinkUrl","metadataId":"e6577d5cf82a44edb7d1657d54178312"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"BigDecimal","fieldName":"menuSort","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["排序不能为空"],"edit":Set["排序不能为空"]},"metadataId":"276f2c17e94e4af2993dbf8f903e1530"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"appCode","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["appCode不能为空"],"getAppMenusAntdVue":Set["appCode不能为空"],"edit":Set["appCode不能为空"]},"metadataId":"b99ca367de714673a04059f8f8143e5d"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"remark","metadataId":"a22dd008a5ec4e55894b746b335bc8c2"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"antdvRouter","metadataId":"bafc06733cf7469eb7c00d508bbeae12"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Integer","fieldName":"antdvLinkOpenType","metadataId":"5e0b1e7bc32344c48c7b048831ffc6aa"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"menuId","groupValidationMessage":{"@type":"java.util.HashMap","edit":Set["menuId不能为空"],"detail":Set["menuId不能为空"],"delete":Set["menuId不能为空"]},"metadataId":"9cc8167f2957461296a14fd096f0cd4b"}]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"message","metadataId":"9fb4366347d64512ada555ee7fec85ec"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"code","metadataId":"7f7a9367751b4cd7bccf874d1db72c83"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Object","fieldName":"data","metadataId":"63f7c96c22a5452da61b4b2b557160d9"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"success","metadataId":"89af5205d0674f7d858d6b1cefa59346"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600629121026', N'guns', N'guns$sys_menu$list', N'系统菜单列表（树）', N'guns', N'SysMenuController', N'list', N'SysMenu', N'菜单管理', N'172.27.128.1', N'N', N'/sysMenu/list', N'GET', N'Y', N'Y', NULL, N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"remark","metadataId":"7d37b3a81c0a449d95287f1d7fc5058c"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"menuId","groupValidationMessage":{"@type":"java.util.HashMap","edit":Set["menuId不能为空"],"detail":Set["menuId不能为空"],"delete":Set["menuId不能为空"]},"metadataId":"f86bd8973e7c493c87ea9598ed2643f2"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"menuParentId","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["menuParentId不能为空"],"edit":Set["menuParentId不能为空"]},"metadataId":"e05f5a8caa5b4617afa6ec982aca6706"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"BigDecimal","fieldName":"menuSort","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["排序不能为空"],"edit":Set["排序不能为空"]},"metadataId":"e611acae7f204fd09e5b7c80dc615a1e"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"antdvLinkUrl","metadataId":"310a79768a8b47df879b2f5aedb77596"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"antdvRouter","metadataId":"62303d8158dc40a9ace7a14f65bdf3c8"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"appCode","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["appCode不能为空"],"getAppMenusAntdVue":Set["appCode不能为空"],"edit":Set["appCode不能为空"]},"metadataId":"b6fe4b28c5eb485783a96516ae092668"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["TableUniqueValue","NotBlank"],"fieldClassType":"String","fieldName":"menuCode","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["菜单的编码存在重复","菜单的编码不能为空"],"edit":Set["菜单的编码存在重复","菜单的编码不能为空"]},"metadataId":"6934ae6a14d342dc905b29434f29fbb1"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"layuiPath","metadataId":"c8a67083c6034672967dd15c498c54f7"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"antdvIcon","metadataId":"a5bebb588ec844baabea881412c15deb"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"antdvComponent","metadataId":"78e3408f344e44f8bfa4ef4a2d23b21e"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["TableUniqueValue","NotBlank"],"fieldClassType":"String","fieldName":"menuName","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["菜单名称不能为空","菜单名称存在重复"],"edit":Set["菜单名称不能为空","菜单名称存在重复"]},"metadataId":"64f07b11310a49f78152052f3bb74fb7"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["FlagValue"],"fieldClassType":"String","fieldName":"visible","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["是否可见格式错误，正确格式应该Y或者N"],"edit":Set["是否可见格式错误，正确格式应该Y或者N"]},"metadataId":"ba2b5f174e2042a694b73bc673783420"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Integer","fieldName":"antdvLinkOpenType","metadataId":"7ace9be3074f43abb5e59ab8fead0535"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"layuiIcon","metadataId":"cf9c1d1853a34633846a9a8cfc2079c2"}]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"success","metadataId":"3c160ed8008747188a65cd0aa9a10753"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"message","metadataId":"e5b5186163004f83924d5703751f5571"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"code","metadataId":"3145e67389c54838b8a6217606f45e06"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Object","fieldName":"data","metadataId":"07c216c812774e39be754aba3d757ff5"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600633315329', N'guns', N'guns$common_view$common_tree_select', N'通用的树列表选择器', N'guns', N'CommonViewController', N'commonTreeSelect', N'CommonView', N'通用界面', N'172.27.128.1', N'Y', N'/view/common/tree', N'GET', N'Y', N'Y', NULL, N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"formName","groupValidationMessage":{"@type":"java.util.HashMap"},"metadataId":"5a9ad98259c64f3289cbafa2b92ca098"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"formId","groupValidationMessage":{"@type":"java.util.HashMap"},"metadataId":"c7a48e8636994a6cac536ec7c5ba841c"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"treeUrl","groupValidationMessage":{"@type":"java.util.HashMap"},"metadataId":"1fdc7da1248e47f1bfc9f99a663f3560"}]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Comparator","fieldName":"CASE_INSENSITIVE_ORDER","metadataId":"50e57218c7404947a1fba5784caff201"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"long","fieldName":"serialVersionUID","metadataId":"0c17e578b889468d925b3d91b0caf0cd"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"ObjectStreamField[]","fieldName":"serialPersistentFields","metadataId":"d4632128d7234fb6baa4a99ed771d7fa"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"int","fieldName":"hash","metadataId":"7b911b98548a4a419bafe993c6b04f91"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"char[]","fieldName":"value","metadataId":"c4b916fb7676443ca0e2adf96879847d"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600633315330', N'guns', N'guns$sys_message$detail', N'查看系统消息', N'guns', N'SysMessageController', N'detail', N'SysMessage', N'系统消息控制器', N'172.27.128.1', N'N', N'/sysMessage/detail', N'GET', N'Y', N'Y', N'Set["detail"]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Long","fieldName":"businessId","metadataId":"ac2fb8e1347147b78c1c20d376376bfe"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Date","fieldName":"messageSendTime","metadataId":"ad92a5215868447daec9f20eb0476b76"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Integer","fieldName":"readFlag","groupValidationMessage":{"@type":"java.util.HashMap","updateStatus":Set["阅读状态不能为空"]},"metadataId":"33c31010c182419d95993ce8ac924650"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Long","fieldName":"sendUserId","metadataId":"6818056c73104746b8054594cc5ebdcc"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"priorityLevel","metadataId":"b1d3098a39314d09b738512dad3f1892"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"messageTitle","metadataId":"c2228d3bbee04cb3b699af0b1a4b610e"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"messageId","groupValidationMessage":{"@type":"java.util.HashMap","edit":Set["messageId不能为空"],"updateStatus":Set["messageId不能为空"],"detail":Set["messageId不能为空"],"delete":Set["messageId不能为空"]},"metadataId":"4f26f95b1ca34d46bcef573b53d62508"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"messageContent","metadataId":"479feac535f948f29660b72093de2245"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotEmpty"],"fieldClassType":"List","fieldName":"messageIdList","groupValidationMessage":{"@type":"java.util.HashMap","updateReadFlag":Set["消息id集合不能为空"]},"metadataId":"c3442c1953d042568aabb67573a7732a"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"businessType","metadataId":"d4b479aed9934d329d3bdf5b2a62ecc3"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Long","fieldName":"receiveUserId","metadataId":"a20501bc15f64950aaa5abcca4a586b5"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"messageType","metadataId":"f58aef58f3954427a7e854de7fcd3df6"}]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Object","fieldName":"data","metadataId":"08d69c1d4940481693e135e3337c49c9"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"code","metadataId":"041a730f417a41f4aac5e206290c9f6c"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"message","metadataId":"ddfb7d35a892428382f9238522dd67c9"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"success","metadataId":"8d6b2e76ff524997978f7c1e6232de8e"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600633315331', N'guns', N'guns$sys_message$delete', N'删除系统消息', N'guns', N'SysMessageController', N'delete', N'SysMessage', N'系统消息控制器', N'172.27.128.1', N'N', N'/sysMessage/delete', N'POST', N'Y', N'Y', N'Set["delete"]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"priorityLevel","metadataId":"aa755352b50a4fcaa15a85b8a24a849f"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Long","fieldName":"receiveUserId","metadataId":"63bb472acc7b4f06933be89ea58d3c81"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"messageTitle","metadataId":"d572c71e20434c2c98b4903f2ae93d16"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Date","fieldName":"messageSendTime","metadataId":"062d3eeda32f4691802ebeb7c09daa66"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Long","fieldName":"sendUserId","metadataId":"815415449b9b4cd99bfb9ed79ca62399"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"messageContent","metadataId":"e997090624364e94946890db381ff0db"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotEmpty"],"fieldClassType":"List","fieldName":"messageIdList","groupValidationMessage":{"@type":"java.util.HashMap","updateReadFlag":Set["消息id集合不能为空"]},"metadataId":"2bb1be624b744cac9deaef9afabe2f46"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Long","fieldName":"businessId","metadataId":"770d7d01e9084d36bc6b1971422f9ea9"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Integer","fieldName":"readFlag","groupValidationMessage":{"@type":"java.util.HashMap","updateStatus":Set["阅读状态不能为空"]},"metadataId":"e906e7751ee640e69998d5ec820a5e2b"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"messageId","groupValidationMessage":{"@type":"java.util.HashMap","edit":Set["messageId不能为空"],"updateStatus":Set["messageId不能为空"],"detail":Set["messageId不能为空"],"delete":Set["messageId不能为空"]},"metadataId":"ad3dc9bd52d94b55b73e290c31390101"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"messageType","metadataId":"2214259d01dd45b0a00df372ce316dce"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"businessType","metadataId":"0c674fb01eee40db89bf11e023d8a92c"}]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"success","metadataId":"ba99fa706ebb45d394b7c397afc91e73"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"code","metadataId":"1d03f7fd7b1540c2982da64b238fa57d"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"message","metadataId":"2cd94d7188a2435fb6b452fd0bae0c36"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Object","fieldName":"data","metadataId":"607269a31b6646949941f1e8c19f3df3"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600633315332', N'guns', N'guns$sys_message$all_message_read_flag', N'系统消息全部修改已读', N'guns', N'SysMessageController', N'allMessageReadFlag', N'SysMessage', N'系统消息控制器', N'172.27.128.1', N'N', N'/sysMessage/allMessageReadFlag', N'GET', N'Y', N'Y', NULL, N'[]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Object","fieldName":"data","metadataId":"c5931f8aed924fe0b4db22931d24815e"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"code","metadataId":"a8df793f60a640ddb2c3400480a63a08"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"message","metadataId":"9c23df40aba2427ebf7cbf4f610f19a2"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"success","metadataId":"e15a463a48384038bc82b576f9078d29"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600641703937', N'guns', N'guns$sys_message$send_message', N'发送系统消息', N'guns', N'SysMessageController', N'sendMessage', N'SysMessage', N'系统消息控制器', N'172.27.128.1', N'N', N'/sysMessage/sendMessage', N'POST', N'Y', N'Y', N'Set["add"]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"messageType","metadataId":"8a29e2ce44d849fa9961c64bdf0251fe"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"priorityLevel","metadataId":"e5025d3e298b4bb19044879d38d1667e"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"messageContent","metadataId":"671d67bf1c07497aaef3e0cb62e1408a"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"businessId","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["业务id不能为空"],"edit":Set["业务id不能为空"]},"metadataId":"640e4c45438645339b33796909d39db4"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"messageTitle","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["消息标题不能为空"],"edit":Set["消息标题不能为空"]},"metadataId":"1f612fdc6b1341a088a3686f5ac90b71"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"businessType","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["业务类型不能为空"],"edit":Set["业务类型不能为空"]},"metadataId":"d1a47539794d481b91fa98c34fef458c"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Date","fieldName":"messageSendTime","metadataId":"34702e46c4bc45fa8c196b1c115f83d7"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"receiveUserIds","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["接收用户ID字符串不能为空"],"edit":Set["接收用户ID字符串不能为空"]},"metadataId":"213d4d6c8fa54a27a9b633860ab651e0"}]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Object","fieldName":"data","metadataId":"1a126dcb398e4f0da8ae23b4bc6dd099"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"success","metadataId":"a8c39468bc9d41fa9a8174fa5d780ff7"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"message","metadataId":"d5ff6f223d8947649a700d35622714b3"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"code","metadataId":"3b9e93ff198a4401b6a3d770d945c706"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600641703938', N'guns', N'guns$sys_message$page', N'分页查询系统消息列表', N'guns', N'SysMessageController', N'page', N'SysMessage', N'系统消息控制器', N'172.27.128.1', N'N', N'/sysMessage/page', N'GET', N'Y', N'Y', NULL, N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"messageId","groupValidationMessage":{"@type":"java.util.HashMap","edit":Set["messageId不能为空"],"updateStatus":Set["messageId不能为空"],"detail":Set["messageId不能为空"],"delete":Set["messageId不能为空"]},"metadataId":"cf87b38332f241e08d95b99f8aa887e2"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Long","fieldName":"receiveUserId","metadataId":"c05661df56c543a6b7d3c5bdac92fbb8"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"messageContent","metadataId":"fb893cafe08845bb8825bc79177d60d8"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"businessType","metadataId":"48b5835c7c824bdf93d38a30b94f0a89"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"messageType","metadataId":"5faf09c6e21945fe9f1f4d428d8c98d2"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Integer","fieldName":"readFlag","groupValidationMessage":{"@type":"java.util.HashMap","updateStatus":Set["阅读状态不能为空"]},"metadataId":"fd6626cb68e14876b2d0b9999cd0e2f0"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Long","fieldName":"sendUserId","metadataId":"3f7b34e6a54a4506924f147585dd8d07"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"messageTitle","metadataId":"ab0dbe4adf2e41dba5da20b476f37b56"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Date","fieldName":"messageSendTime","metadataId":"fd69b62bb5f4406a9cab05afab4a5c41"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotEmpty"],"fieldClassType":"List","fieldName":"messageIdList","groupValidationMessage":{"@type":"java.util.HashMap","updateReadFlag":Set["消息id集合不能为空"]},"metadataId":"c582e44aa3554cea8b97bf4e8a38e7c4"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Long","fieldName":"businessId","metadataId":"40d27d652bf8470a94047fc41558f264"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"priorityLevel","metadataId":"176aa7aee2ad44d194a680293beaa6ec"}]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"code","metadataId":"e9cdcd7bc31241fab716ef424c581ea6"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Object","fieldName":"data","metadataId":"4d9bd6f28f42450786612c601693a1b9"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"success","metadataId":"32bb0416acfe451789498dabc7eb9fbb"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"message","metadataId":"1bb4bdc1265c4630825b92f224911bb7"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600645898241', N'guns', N'guns$sys_message$batch_update_read_flag', N'批量更新系统消息状态', N'guns', N'SysMessageController', N'batchUpdateReadFlag', N'SysMessage', N'系统消息控制器', N'172.27.128.1', N'N', N'/sysMessage/batchUpdateReadFlag', N'POST', N'Y', N'Y', N'Set["updateReadFlag"]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"messageType","metadataId":"166dda6fd82f4361af3ab05981eec8f4"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Integer","fieldName":"readFlag","groupValidationMessage":{"@type":"java.util.HashMap","updateStatus":Set["阅读状态不能为空"]},"metadataId":"3fa5e662de194132a23b8f43756e2eee"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"messageId","groupValidationMessage":{"@type":"java.util.HashMap","edit":Set["messageId不能为空"],"updateStatus":Set["messageId不能为空"],"detail":Set["messageId不能为空"],"delete":Set["messageId不能为空"]},"metadataId":"f79e402cec214d5a94f549f372ba2f7e"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotEmpty"],"fieldClassType":"List","fieldName":"messageIdList","groupValidationMessage":{"@type":"java.util.HashMap","updateReadFlag":Set["消息id集合不能为空"]},"metadataId":"d6ca1089c6cd4ef980f29b5528a896e9"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Long","fieldName":"receiveUserId","metadataId":"ee46a7f0918440d6a58118fde090210f"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Long","fieldName":"businessId","metadataId":"54eeec56ef8d4596abb6d09547944c55"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"businessType","metadataId":"174b3201129b49d69917f914e67af10a"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"messageContent","metadataId":"99179c2d854a4b58b10ab681680b35e1"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Date","fieldName":"messageSendTime","metadataId":"b4fccb980a6443cd828cfa41784d2abd"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Long","fieldName":"sendUserId","metadataId":"a70095dcc9ca492f8f8890ca226d1162"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"messageTitle","metadataId":"3383a2a9b9f8451f81364300bf48c75b"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"priorityLevel","metadataId":"b7acd5b229c24eee914b9d3d6d8e550f"}]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"success","metadataId":"b31c22500f37485e95ec85c78a7f5f6b"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"message","metadataId":"626d6750dd404495bc7b3462d21493ed"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Object","fieldName":"data","metadataId":"77f404e56e36411d89d194903beb5f99"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"code","metadataId":"af44a6e056a74ebcb2cd396d32ea46af"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600650092545', N'guns', N'guns$sys_message$msg_un_read', N'系统消息列表', N'guns', N'SysMessageController', N'msgUnRead', N'SysMessage', N'系统消息控制器', N'172.27.128.1', N'N', N'/sysMessage/unReadCount', N'GET', N'Y', N'Y', NULL, N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Long","fieldName":"businessId","metadataId":"6668bdffffa04e4d9b5380f975157b1f"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"messageTitle","metadataId":"bc0ed168e0dd4078acd96ccaa2519e88"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Date","fieldName":"messageSendTime","metadataId":"20b0dd01de0543469584f9b406ebca4d"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"businessType","metadataId":"9d6ea1de41e743708e48f9c1dada562f"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotEmpty"],"fieldClassType":"List","fieldName":"messageIdList","groupValidationMessage":{"@type":"java.util.HashMap","updateReadFlag":Set["消息id集合不能为空"]},"metadataId":"a2533eec056c4fccbbcc22ddd171e386"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"messageId","groupValidationMessage":{"@type":"java.util.HashMap","edit":Set["messageId不能为空"],"updateStatus":Set["messageId不能为空"],"detail":Set["messageId不能为空"],"delete":Set["messageId不能为空"]},"metadataId":"db676ee47b8c45be9b5e7b13612b610e"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"messageContent","metadataId":"c5d5a75824334b7ba1f72470526fb8b3"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"priorityLevel","metadataId":"7d57cb71bbfa42b4821217f8f2ec0441"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"messageType","metadataId":"b4cde0cd716e43b4b7d0136d631712bd"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Integer","fieldName":"readFlag","groupValidationMessage":{"@type":"java.util.HashMap","updateStatus":Set["阅读状态不能为空"]},"metadataId":"88f37f24a9e24f89b0b9dea9a33247aa"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Long","fieldName":"receiveUserId","metadataId":"75bfc35e6bbf4a7a82a2570d36e89cca"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Long","fieldName":"sendUserId","metadataId":"1a2f58fbbc5c4694b800d4c5fe22ba5b"}]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"message","metadataId":"415163c6459047ad9bb598a9ee63767f"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"success","metadataId":"2f73258060424b25a3b11ce159d59317"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"code","metadataId":"efdf00844419442bab37528671ec6745"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Object","fieldName":"data","metadataId":"0274c6e2332a4924a0361cec766ec851"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600650092546', N'guns', N'guns$sys_message$list', N'系统消息列表', N'guns', N'SysMessageController', N'list', N'SysMessage', N'系统消息控制器', N'172.27.128.1', N'N', N'/sysMessage/list', N'GET', N'Y', N'Y', NULL, N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Long","fieldName":"businessId","metadataId":"6aef38268e8a4f049637962769545536"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Long","fieldName":"receiveUserId","metadataId":"e1a068af6d694450a507dfe0a496e864"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"messageTitle","metadataId":"a8c953ca707249de946521db86f0516b"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotEmpty"],"fieldClassType":"List","fieldName":"messageIdList","groupValidationMessage":{"@type":"java.util.HashMap","updateReadFlag":Set["消息id集合不能为空"]},"metadataId":"2912a6272d0647a5b9bb1139000f5c54"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"priorityLevel","metadataId":"08b3824f497346e5b7768048a44c92b2"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Integer","fieldName":"readFlag","groupValidationMessage":{"@type":"java.util.HashMap","updateStatus":Set["阅读状态不能为空"]},"metadataId":"db566086117b4f1d93c45dbd5f313cb4"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"messageContent","metadataId":"81144c1f886447cda1ace8d9795d896b"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"businessType","metadataId":"923b708b10d3416d8f864f88f666fcd8"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"messageType","metadataId":"711468df61bd4f84b2e86e17328277d6"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"messageId","groupValidationMessage":{"@type":"java.util.HashMap","edit":Set["messageId不能为空"],"updateStatus":Set["messageId不能为空"],"detail":Set["messageId不能为空"],"delete":Set["messageId不能为空"]},"metadataId":"84c75270c47b4af689caa566944df93e"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Long","fieldName":"sendUserId","metadataId":"9b5f0ae2bd914c148bb968d16418ac19"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Date","fieldName":"messageSendTime","metadataId":"94f00b09ecd7415b9cf1b9b3b7925923"}]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"code","metadataId":"b2059ba2f842440d98ff6d83328c4fab"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"success","metadataId":"d1e846e69a4a4c7789ccb17233ef02e6"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"message","metadataId":"afcf1e6161b04cb39e61f70a1c06f7cd"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Object","fieldName":"data","metadataId":"491a90d28071412c9a58f3b6cf1d96f8"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600650092547', N'guns', N'guns$role_view$role_assign_api', N'分配接口界面', N'guns', N'RoleViewController', N'roleAssignApi', N'RoleView', N'角色管理界面', N'172.27.128.1', N'Y', N'/view/role/assignApi', N'GET', N'Y', N'Y', NULL, N'[]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"int","fieldName":"hash","metadataId":"adf743061835497bb25dff9140ff2769"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"long","fieldName":"serialVersionUID","metadataId":"bbd2ee1a3f5c420a994b657957e07f1a"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"char[]","fieldName":"value","metadataId":"26cb40b19804484d8678704f3269c9b5"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"ObjectStreamField[]","fieldName":"serialPersistentFields","metadataId":"f25967fd75cc4dda8c91dd77da59eb2d"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Comparator","fieldName":"CASE_INSENSITIVE_ORDER","metadataId":"0c7f05af2f6740718ea8f77b529f32ba"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600658481154', N'guns', N'guns$role_view$role_assign_menu_button', N'分配菜单界面', N'guns', N'RoleViewController', N'roleAssignMenuButton', N'RoleView', N'角色管理界面', N'172.27.128.1', N'Y', N'/view/role/assignMenuAndButtons', N'GET', N'Y', N'Y', NULL, N'[]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"char[]","fieldName":"value","metadataId":"e12059ae68bb45a3b888405e9c504d61"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"int","fieldName":"hash","metadataId":"9fcabb5603204e56b0c4059d76ef0ecb"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"ObjectStreamField[]","fieldName":"serialPersistentFields","metadataId":"acba1198500247d69682ac294e414204"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Comparator","fieldName":"CASE_INSENSITIVE_ORDER","metadataId":"8665a9b298264b4396c2d6b0c1f90eee"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"long","fieldName":"serialVersionUID","metadataId":"93cba957a2084a6e93020511ce41d353"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600658481155', N'guns', N'guns$role_view$role_index', N'应用管理首页', N'guns', N'RoleViewController', N'roleIndex', N'RoleView', N'角色管理界面', N'172.27.128.1', N'Y', N'/view/role', N'GET', N'Y', N'Y', NULL, N'[]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"char[]","fieldName":"value","metadataId":"1e9eef7ec46d4f9797d7f735774457e5"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Comparator","fieldName":"CASE_INSENSITIVE_ORDER","metadataId":"87b4b7fea9834fe1b4120c18333f89b2"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"int","fieldName":"hash","metadataId":"adf5c579c9be4bda98807771ee86f4d1"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"ObjectStreamField[]","fieldName":"serialPersistentFields","metadataId":"2d7cf2cb7e2b4eee86376a1535bfdd27"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"long","fieldName":"serialVersionUID","metadataId":"28e9cd296b7b4681b0071f9405e1b428"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600658481156', N'guns', N'guns$role_view$role_add', N'新增角色界面', N'guns', N'RoleViewController', N'roleAdd', N'RoleView', N'角色管理界面', N'172.27.128.1', N'Y', N'/view/role/add', N'GET', N'Y', N'Y', NULL, N'[]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"int","fieldName":"hash","metadataId":"eaf181b38fab438cb1c46d42a27b56a3"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"long","fieldName":"serialVersionUID","metadataId":"00776f89ddcd425092623b27d2e6a6e4"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"char[]","fieldName":"value","metadataId":"9a9ad997f91c42598174a8aff332dce5"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Comparator","fieldName":"CASE_INSENSITIVE_ORDER","metadataId":"702dff604702407ca69bbdaf638c3440"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"ObjectStreamField[]","fieldName":"serialPersistentFields","metadataId":"1b16092fd8c144dd848d8ff5bdeb022f"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600658481157', N'guns', N'guns$role_view$role_edit', N'编辑角色界面', N'guns', N'RoleViewController', N'roleEdit', N'RoleView', N'角色管理界面', N'172.27.128.1', N'Y', N'/view/role/edit', N'GET', N'Y', N'Y', NULL, N'[]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"ObjectStreamField[]","fieldName":"serialPersistentFields","metadataId":"120dd8b621414c638cd56b57de8c8d47"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"long","fieldName":"serialVersionUID","metadataId":"f038dc60268143d88661696f44a6d83e"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"char[]","fieldName":"value","metadataId":"7ad6d810e1d84958bffc5fd1c3618b06"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"int","fieldName":"hash","metadataId":"58811009f8f847fabafa09d1cbbef507"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Comparator","fieldName":"CASE_INSENSITIVE_ORDER","metadataId":"6a0050c7aa2845799a85b4c7378a90ea"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600658481158', N'guns', N'guns$role_view$role_edit_data_scope', N'修改数据范围界面', N'guns', N'RoleViewController', N'roleEditDataScope', N'RoleView', N'角色管理界面', N'172.27.128.1', N'Y', N'/view/role/editDataScope', N'GET', N'Y', N'Y', NULL, N'[]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"ObjectStreamField[]","fieldName":"serialPersistentFields","metadataId":"dd06d668ea0d498290c99a01f655e80e"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Comparator","fieldName":"CASE_INSENSITIVE_ORDER","metadataId":"1cc197de511d44d5b156639e1c157f6c"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"long","fieldName":"serialVersionUID","metadataId":"770627deada94751bde17d417007ba76"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"char[]","fieldName":"value","metadataId":"25f8ec66b52a4a24bd44566743c4d6bf"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"int","fieldName":"hash","metadataId":"c5d25aeabf89409bac51291d0b815d88"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600658481159', N'guns', N'guns$dashboard_view$platform', N'工作台', N'guns', N'DashboardViewController', N'platform', N'DashboardView', N'工作台和分析页面', N'172.27.128.1', N'Y', N'/view/dashboard/workplace', N'GET', N'Y', N'N', NULL, N'[]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"ObjectStreamField[]","fieldName":"serialPersistentFields","metadataId":"83c51d3a80bc40a889f78e006f515c76"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"long","fieldName":"serialVersionUID","metadataId":"663f56128e36460286b82ce0176021dc"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"char[]","fieldName":"value","metadataId":"c18bc6e1170d4aa7bbfcf477fc126171"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Comparator","fieldName":"CASE_INSENSITIVE_ORDER","metadataId":"1b91e7f3fd59433a8b1f8d801bada7f4"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"int","fieldName":"hash","metadataId":"dbf21ef7ccb644ab918d50fec69d39e4"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600666869761', N'guns', N'guns$dashboard_view$analyse', N'分析页面', N'guns', N'DashboardViewController', N'analyse', N'DashboardView', N'工作台和分析页面', N'172.27.128.1', N'Y', N'/view/dashboard/analysis', N'GET', N'Y', N'N', NULL, N'[]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"long","fieldName":"serialVersionUID","metadataId":"f5319f698e4f4125ade65960b8404250"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"ObjectStreamField[]","fieldName":"serialPersistentFields","metadataId":"4bb5f07d93fb4da0afc7d9c0d2e04a1f"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"int","fieldName":"hash","metadataId":"2d13f151bb564a2c8de8e319df62e483"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"char[]","fieldName":"value","metadataId":"da869bf3d7154142b64562c023ae9c59"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Comparator","fieldName":"CASE_INSENSITIVE_ORDER","metadataId":"249944f1753c495ebe63f7109ae87e90"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600666869762', N'guns', N'guns$log_view$detail_view', N'业务日志详情-视图', N'guns', N'LogViewController', N'detailView', N'LogView', N'操作日志管理相关的界面渲染', N'172.27.128.1', N'Y', N'/view/log/detailView', N'GET', N'Y', N'Y', NULL, N'[]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"long","fieldName":"serialVersionUID","metadataId":"1fe5737f38104bcbacf086603fceaa86"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"int","fieldName":"hash","metadataId":"8cb4eb638e18400db7bff040b988d46a"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"ObjectStreamField[]","fieldName":"serialPersistentFields","metadataId":"ebff39176874436ba178ede32373c86c"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Comparator","fieldName":"CASE_INSENSITIVE_ORDER","metadataId":"d28f306f1578447e942b25796e16339e"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"char[]","fieldName":"value","metadataId":"4ece75a7c68b44abbc06f3a927d9af97"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600666869763', N'guns', N'guns$log_view$index_view', N'操作日志管理列表', N'guns', N'LogViewController', N'indexView', N'LogView', N'操作日志管理相关的界面渲染', N'172.27.128.1', N'Y', N'/view/log', N'GET', N'Y', N'Y', NULL, N'[]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"int","fieldName":"hash","metadataId":"e754951a862f49ca9150932b747ec419"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"char[]","fieldName":"value","metadataId":"e31dfc7ef0444a16a73792f751e447d8"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"long","fieldName":"serialVersionUID","metadataId":"ed79a3546b2f432cac1f20f2e838d9a6"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"ObjectStreamField[]","fieldName":"serialPersistentFields","metadataId":"abc6b522ef8441dc92a5d2e04a24c965"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Comparator","fieldName":"CASE_INSENSITIVE_ORDER","metadataId":"ae7d2bd9e5c347eca0939c5c87d22e74"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600666869764', N'guns', N'guns$sys_app$detail', N'查看系统应用', N'guns', N'SysAppController', N'detail', N'SysApp', N'系统应用', N'172.27.128.1', N'N', N'/sysApp/detail', N'GET', N'Y', N'Y', N'Set["detail"]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"appId","groupValidationMessage":{"@type":"java.util.HashMap","updateActiveFlag":Set["appId不能为空"],"edit":Set["appId不能为空"],"updateStatus":Set["appId不能为空"],"detail":Set["appId不能为空"],"delete":Set["appId不能为空"]},"metadataId":"1d8de5bafc0a4f838a212a54658b3a68"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["TableUniqueValue","NotBlank"],"fieldClassType":"String","fieldName":"appCode","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["编码不能为空","编码存在重复"],"edit":Set["编码不能为空","编码存在重复"]},"metadataId":"05774da309dc4c3a98ba5f19263eb218"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["StatusValue","NotNull"],"fieldClassType":"Integer","fieldName":"statusFlag","groupValidationMessage":{"@type":"java.util.HashMap","updateStatus":Set["不正确的状态标识","状态为空"]},"metadataId":"6b96a58fb7b4483fa39ab37219bb1515"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["TableUniqueValue","NotBlank"],"fieldClassType":"String","fieldName":"appName","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["名称存在重复","名称不能为空"],"edit":Set["名称存在重复","名称不能为空"]},"metadataId":"8128eb0be7134f6587ff5d697a416b25"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"activeFlag","metadataId":"c78bcd9f25a04b32b0e45b3a70ed1d33"}]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"success","metadataId":"bd7f1364971f40feb822474d98a911e5"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Object","fieldName":"data","metadataId":"5d93b74f694a41508d6d978d181bff44"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"message","metadataId":"9c9c64e3f8dd429eaef74f789457fb62"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"code","metadataId":"ec024af7400a49049c284a3d87aaf728"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600671064065', N'guns', N'guns$sys_app$delete', N'删除系统应用', N'guns', N'SysAppController', N'delete', N'SysApp', N'系统应用', N'172.27.128.1', N'N', N'/sysApp/delete', N'POST', N'Y', N'Y', N'Set["delete"]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["TableUniqueValue","NotBlank"],"fieldClassType":"String","fieldName":"appName","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["名称存在重复","名称不能为空"],"edit":Set["名称存在重复","名称不能为空"]},"metadataId":"87dbea0180234723aa78257daf58674e"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["TableUniqueValue","NotBlank"],"fieldClassType":"String","fieldName":"appCode","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["编码不能为空","编码存在重复"],"edit":Set["编码不能为空","编码存在重复"]},"metadataId":"6c3c30de178a48b2a58f20b13a2e7a6c"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"activeFlag","metadataId":"155264a4430f4f6385b4b379052e3026"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["StatusValue","NotNull"],"fieldClassType":"Integer","fieldName":"statusFlag","groupValidationMessage":{"@type":"java.util.HashMap","updateStatus":Set["不正确的状态标识","状态为空"]},"metadataId":"0e84df2be3b24025ac4b18e7c1ac0d1a"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"appId","groupValidationMessage":{"@type":"java.util.HashMap","updateActiveFlag":Set["appId不能为空"],"edit":Set["appId不能为空"],"updateStatus":Set["appId不能为空"],"detail":Set["appId不能为空"],"delete":Set["appId不能为空"]},"metadataId":"0c6c4958d48347778a6503d642dc1ac2"}]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"message","metadataId":"c652ddfe9a354db884a4c3e448d5a8f7"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Object","fieldName":"data","metadataId":"7941a81227c642aba9970df2c012bd72"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"success","metadataId":"8d4689e43e694bc0a4de9cc53eb79d83"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"code","metadataId":"7bbeb5f8b4084bc1b66448432c3a6b56"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600671064066', N'guns', N'guns$sys_app$set_as_default', N'设为默认应用', N'guns', N'SysAppController', N'setAsDefault', N'SysApp', N'系统应用', N'172.27.128.1', N'N', N'/sysApp/updateActiveFlag', N'POST', N'Y', N'Y', N'Set["updateActiveFlag"]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"appId","groupValidationMessage":{"@type":"java.util.HashMap","updateActiveFlag":Set["appId不能为空"],"edit":Set["appId不能为空"],"updateStatus":Set["appId不能为空"],"detail":Set["appId不能为空"],"delete":Set["appId不能为空"]},"metadataId":"09ead2011a7e4e87991fb9d8d3e449e0"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"activeFlag","metadataId":"40cbc70647da404583489c78c5151d94"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["StatusValue","NotNull"],"fieldClassType":"Integer","fieldName":"statusFlag","groupValidationMessage":{"@type":"java.util.HashMap","updateStatus":Set["不正确的状态标识","状态为空"]},"metadataId":"5f13b56c77064be992543b157f963793"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["TableUniqueValue","NotBlank"],"fieldClassType":"String","fieldName":"appCode","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["编码不能为空","编码存在重复"],"edit":Set["编码不能为空","编码存在重复"]},"metadataId":"e94cbcb19fcb418fb476cd04266c71fc"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["TableUniqueValue","NotBlank"],"fieldClassType":"String","fieldName":"appName","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["名称存在重复","名称不能为空"],"edit":Set["名称存在重复","名称不能为空"]},"metadataId":"c86a5dc66df2400b8a20c75a29aaeb15"}]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"success","metadataId":"9c412cfed95b47d5960eaf98548876af"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"message","metadataId":"be5b02540da541f4be0c4b83fdfbddf3"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Object","fieldName":"data","metadataId":"1eb5a2c144924fcab393afeb77926619"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"code","metadataId":"ec3c7b668f744e679f1a8c25d931a8f4"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600671064067', N'guns', N'guns$sys_app$edit', N'编辑系统应用', N'guns', N'SysAppController', N'edit', N'SysApp', N'系统应用', N'172.27.128.1', N'N', N'/sysApp/edit', N'POST', N'Y', N'Y', N'Set["edit"]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["TableUniqueValue","NotBlank"],"fieldClassType":"String","fieldName":"appCode","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["编码不能为空","编码存在重复"],"edit":Set["编码不能为空","编码存在重复"]},"metadataId":"977fe1eeb8344750a4070b84c4cca44f"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"activeFlag","metadataId":"249f89606a374c75b2f890d03d89930c"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["TableUniqueValue","NotBlank"],"fieldClassType":"String","fieldName":"appName","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["名称存在重复","名称不能为空"],"edit":Set["名称存在重复","名称不能为空"]},"metadataId":"25ace0637bc24d81b78a6e9ef8d219b4"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"appId","groupValidationMessage":{"@type":"java.util.HashMap","updateActiveFlag":Set["appId不能为空"],"edit":Set["appId不能为空"],"updateStatus":Set["appId不能为空"],"detail":Set["appId不能为空"],"delete":Set["appId不能为空"]},"metadataId":"3bebc2b7af624ffb9a949ae70fc38d37"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["StatusValue","NotNull"],"fieldClassType":"Integer","fieldName":"statusFlag","groupValidationMessage":{"@type":"java.util.HashMap","updateStatus":Set["不正确的状态标识","状态为空"]},"metadataId":"5c51862a7a21404ca84ee52fbd102b5a"}]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"code","metadataId":"66cde9704db34d62a0a3050f3298c2bc"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"success","metadataId":"8d1e0c4bf9504f69a1b9873adbe09efc"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"message","metadataId":"098116caccea4e23ace044cefeb49563"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Object","fieldName":"data","metadataId":"9f66138e60494f018c4b7f72cc75c302"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600671064068', N'guns', N'guns$sys_app$add', N'添加系统应用', N'guns', N'SysAppController', N'add', N'SysApp', N'系统应用', N'172.27.128.1', N'N', N'/sysApp/add', N'POST', N'Y', N'Y', N'Set["add"]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["StatusValue","NotNull"],"fieldClassType":"Integer","fieldName":"statusFlag","groupValidationMessage":{"@type":"java.util.HashMap","updateStatus":Set["不正确的状态标识","状态为空"]},"metadataId":"afe332879e0d40a6a78e48c25d7e4732"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["TableUniqueValue","NotBlank"],"fieldClassType":"String","fieldName":"appName","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["名称存在重复","名称不能为空"],"edit":Set["名称存在重复","名称不能为空"]},"metadataId":"98722b4c128c4a5aadca363f4dcd1cb3"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"appId","groupValidationMessage":{"@type":"java.util.HashMap","updateActiveFlag":Set["appId不能为空"],"edit":Set["appId不能为空"],"updateStatus":Set["appId不能为空"],"detail":Set["appId不能为空"],"delete":Set["appId不能为空"]},"metadataId":"77f9de63550848869f0f69fe6d1f9e99"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["TableUniqueValue","NotBlank"],"fieldClassType":"String","fieldName":"appCode","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["编码不能为空","编码存在重复"],"edit":Set["编码不能为空","编码存在重复"]},"metadataId":"882e110fc04b4c2a9a9e8180ceda8ce6"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"activeFlag","metadataId":"7b3a6fb7bba34d829b125f26343f3e17"}]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"code","metadataId":"ed256435c4744e39849f8f755ad6abce"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"message","metadataId":"bbf5c662602d420686c2b540e160a8ac"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Object","fieldName":"data","metadataId":"e76890644a7e4032bcd382624be28ec1"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"success","metadataId":"c6a417b854364b048b65a61f83dc9ea6"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600671064069', N'guns', N'guns$sys_app$page', N'查询系统应用', N'guns', N'SysAppController', N'page', N'SysApp', N'系统应用', N'172.27.128.1', N'N', N'/sysApp/page', N'GET', N'Y', N'Y', NULL, N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"activeFlag","metadataId":"fcfcca1ecd4740788690eaf4e8315d3c"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["TableUniqueValue","NotBlank"],"fieldClassType":"String","fieldName":"appCode","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["编码不能为空","编码存在重复"],"edit":Set["编码不能为空","编码存在重复"]},"metadataId":"6815738bbe3649e2b873c9f65d740472"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["StatusValue","NotNull"],"fieldClassType":"Integer","fieldName":"statusFlag","groupValidationMessage":{"@type":"java.util.HashMap","updateStatus":Set["不正确的状态标识","状态为空"]},"metadataId":"15835b78d19c4da491f4987d5484335e"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"appId","groupValidationMessage":{"@type":"java.util.HashMap","updateActiveFlag":Set["appId不能为空"],"edit":Set["appId不能为空"],"updateStatus":Set["appId不能为空"],"detail":Set["appId不能为空"],"delete":Set["appId不能为空"]},"metadataId":"652ed65ea1464f7b9566029f9e9a8043"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["TableUniqueValue","NotBlank"],"fieldClassType":"String","fieldName":"appName","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["名称存在重复","名称不能为空"],"edit":Set["名称存在重复","名称不能为空"]},"metadataId":"cb17fb5875164d4591b20e709cd8ac64"}]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"code","metadataId":"06a145c19c3c45028473502f80f78093"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"message","metadataId":"d05c9f5d8f1d41548692844acacca4ce"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"success","metadataId":"5bbb545d4b9f4c69a4a1ac81483dd555"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Object","fieldName":"data","metadataId":"2524d37669b349e2b654b475ba1df41b"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600679452674', N'guns', N'guns$sys_app$update_status', N'修改应用状态', N'guns', N'SysAppController', N'updateStatus', N'SysApp', N'系统应用', N'172.27.128.1', N'N', N'/sysApp/updateStatus', N'POST', N'Y', N'Y', N'Set["updateStatus"]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["TableUniqueValue","NotBlank"],"fieldClassType":"String","fieldName":"appName","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["名称存在重复","名称不能为空"],"edit":Set["名称存在重复","名称不能为空"]},"metadataId":"c0d7609ba4424818ab387684b1e4d586"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["StatusValue","NotNull"],"fieldClassType":"Integer","fieldName":"statusFlag","groupValidationMessage":{"@type":"java.util.HashMap","updateStatus":Set["不正确的状态标识","状态为空"]},"metadataId":"a9815ed937f34691b8307a7d0c2dc0ea"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"activeFlag","metadataId":"ef49834529d842c885ef2b3fe8f7e71c"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"appId","groupValidationMessage":{"@type":"java.util.HashMap","updateActiveFlag":Set["appId不能为空"],"edit":Set["appId不能为空"],"updateStatus":Set["appId不能为空"],"detail":Set["appId不能为空"],"delete":Set["appId不能为空"]},"metadataId":"596fe3bea87c42d6b25073f6f85adc6f"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["TableUniqueValue","NotBlank"],"fieldClassType":"String","fieldName":"appCode","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["编码不能为空","编码存在重复"],"edit":Set["编码不能为空","编码存在重复"]},"metadataId":"3b11c4a91a35466d98e08a5e6710e1dd"}]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Object","fieldName":"data","metadataId":"5f5b5a13d53a446ea3473c1c78ad2761"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"success","metadataId":"9642fe77ed424516aeb9a1f59d83cd37"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"code","metadataId":"f00a104c2c5841148c766dabe83d8480"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"message","metadataId":"2278efee7da24c7696cd1d46190f2ad2"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600679452675', N'guns', N'guns$sys_app$list', N'系统应用列表', N'guns', N'SysAppController', N'list', N'SysApp', N'系统应用', N'172.27.128.1', N'N', N'/sysApp/list', N'GET', N'Y', N'Y', NULL, N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["TableUniqueValue","NotBlank"],"fieldClassType":"String","fieldName":"appCode","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["编码不能为空","编码存在重复"],"edit":Set["编码不能为空","编码存在重复"]},"metadataId":"fe5fe1c00d3c4a8ea3523e380720f9b4"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"activeFlag","metadataId":"919e79d1178046ba934c7fd95c7d5a25"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"appId","groupValidationMessage":{"@type":"java.util.HashMap","updateActiveFlag":Set["appId不能为空"],"edit":Set["appId不能为空"],"updateStatus":Set["appId不能为空"],"detail":Set["appId不能为空"],"delete":Set["appId不能为空"]},"metadataId":"1144a22a3e984520ab769ab43c2524c9"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["TableUniqueValue","NotBlank"],"fieldClassType":"String","fieldName":"appName","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["名称存在重复","名称不能为空"],"edit":Set["名称存在重复","名称不能为空"]},"metadataId":"964f39f024814b4d87642064f6289f09"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["StatusValue","NotNull"],"fieldClassType":"Integer","fieldName":"statusFlag","groupValidationMessage":{"@type":"java.util.HashMap","updateStatus":Set["不正确的状态标识","状态为空"]},"metadataId":"5cff13ec990c472f825677df620920a8"}]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"code","metadataId":"c7c63339e2a44898b0da731ae771d9af"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Object","fieldName":"data","metadataId":"ac9b51142cdc49a3a823e120a9fe05a8"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"success","metadataId":"c669114065b34f77b14987c0a6ba58f9"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"message","metadataId":"8a22f60d196845e3b29539d64b7770f8"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600679452676', N'guns', N'guns$sys_file_info$private_preview', N'私有文件预览', N'guns', N'SysFileInfoController', N'privatePreview', N'SysFileInfo', N'文件信息相关接口', N'172.27.128.1', N'N', N'/sysFileInfo/private/preview', N'GET', N'Y', N'N', N'Set["detail"]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"fileSuffix","metadataId":"748780819a924131bd1131340e7d33c7"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"fileBucket","groupValidationMessage":{"@type":"java.util.HashMap","previewByObjectName":Set["fileBucket不能为空"]},"metadataId":"5ef83c19bed244f088414f5fac38dc2b"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"filePath","metadataId":"6bb0d845868741b1a467477c85ef6c13"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"fileOriginName","metadataId":"bb3c2aa27e7642eaa04ca9893f9e4caf"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"token","metadataId":"2aa63bb0c37044098a82d9a978db9e22"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Long","fieldName":"fileSizeKb","metadataId":"7d915a86bdcd473ab8ea3d558491a479"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Integer","fieldName":"fileLocation","metadataId":"0955df9866644fe3bd96d63bd29dfc72"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"secretFlag","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["是否是机密文件不能为空"],"edit":Set["是否是机密文件不能为空"]},"metadataId":"89fedf18a5374b6da77a416176ac8d0e"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"fileObjectName","groupValidationMessage":{"@type":"java.util.HashMap","previewByObjectName":Set["fileObjectName不能为空"]},"metadataId":"5dfb7520f38d4678860e1c21ba5130df"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"fileId","groupValidationMessage":{"@type":"java.util.HashMap","versionBack":Set["fileId不能为空"],"detail":Set["fileId不能为空"]},"metadataId":"1518ba28fe764badb0a96d72049850ee"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"fileCode","groupValidationMessage":{"@type":"java.util.HashMap","edit":Set["fileCode不能为空"],"delete":Set["fileCode不能为空"]},"metadataId":"cfd71002e05f4723bf87cb1aa433dc29"}]', N'[]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600687841282', N'guns', N'guns$sys_file_info$public_preview', N'公有文件预览', N'guns', N'SysFileInfoController', N'publicPreview', N'SysFileInfo', N'文件信息相关接口', N'172.27.128.1', N'N', N'/sysFileInfo/public/preview', N'GET', N'N', N'N', N'Set["detail"]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"fileId","groupValidationMessage":{"@type":"java.util.HashMap","versionBack":Set["fileId不能为空"],"detail":Set["fileId不能为空"]},"metadataId":"164a6ca9148c462e88a1fa1cccc90239"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"fileCode","groupValidationMessage":{"@type":"java.util.HashMap","edit":Set["fileCode不能为空"],"delete":Set["fileCode不能为空"]},"metadataId":"b6248d8fcbbe4d0d971fda287ecd78d2"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"fileSuffix","metadataId":"061fb05fd63f4847864cf1fd761ea5c2"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Long","fieldName":"fileSizeKb","metadataId":"204639d001b14232ab0052c671e11556"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"secretFlag","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["是否是机密文件不能为空"],"edit":Set["是否是机密文件不能为空"]},"metadataId":"4768ad090d39458284979e1165444664"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"fileOriginName","metadataId":"b30a71dc7f7a4d328858879c75bc2aa1"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"filePath","metadataId":"326cd95fe8204352a52e71ebe5ef8e73"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"token","metadataId":"cfbf0c3e690b4c41a12e088ef26e3e4d"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"fileObjectName","groupValidationMessage":{"@type":"java.util.HashMap","previewByObjectName":Set["fileObjectName不能为空"]},"metadataId":"eb54a6130441456e94a26b6f3037fefe"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Integer","fieldName":"fileLocation","metadataId":"0e3b57281d5142e8bb3def8f2518d7ad"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"fileBucket","groupValidationMessage":{"@type":"java.util.HashMap","previewByObjectName":Set["fileBucket不能为空"]},"metadataId":"06542ab5b3e84f239b6010c61195bcb8"}]', N'[]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600687841283', N'guns', N'guns$sys_file_info$tinymce_upload', N'上传文件', N'guns', N'SysFileInfoController', N'tinymceUpload', N'SysFileInfo', N'文件信息相关接口', N'172.27.128.1', N'N', N'/sysFileInfo/tinymceUpload', N'POST', N'Y', N'N', NULL, N'[]', N'[]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600687841284', N'guns', N'guns$sys_file_info$public_packaging_download', N'公有打包下载文件', N'guns', N'SysFileInfoController', N'publicPackagingDownload', N'SysFileInfo', N'文件信息相关接口', N'172.27.128.1', N'N', N'/sysFileInfo/publicPackagingDownload', N'GET', N'N', N'N', NULL, N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"char[]","fieldName":"value","metadataId":"1f11665453ec42149b4609cfc35161d4"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Comparator","fieldName":"CASE_INSENSITIVE_ORDER","metadataId":"064b88eb233242548fb896ee985a57d3"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"int","fieldName":"hash","metadataId":"d057d023f26a413d9772bcdfc2cdd4d7"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"long","fieldName":"serialVersionUID","metadataId":"0affafd65c05410aa52bb8b18f4e8944"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"ObjectStreamField[]","fieldName":"serialPersistentFields","metadataId":"40998c36799a4b868459fd7b0b5af605"}]', N'[]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600687841285', N'guns', N'guns$sys_file_info$private_packaging_download', N'私有打包下载文件', N'guns', N'SysFileInfoController', N'privatePackagingDownload', N'SysFileInfo', N'文件信息相关接口', N'172.27.128.1', N'N', N'/sysFileInfo/privatePackagingDownload', N'GET', N'Y', N'N', NULL, N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"int","fieldName":"hash","metadataId":"39f15e7c5493426fa536a374a0b70af8"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Comparator","fieldName":"CASE_INSENSITIVE_ORDER","metadataId":"ff42d30d94a442959d4080c29d5a1449"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"char[]","fieldName":"value","metadataId":"d7159e1e209a4f779dc1ba5ce969c2f2"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"long","fieldName":"serialVersionUID","metadataId":"866a090e97104461b0b0b5675285f706"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"ObjectStreamField[]","fieldName":"serialPersistentFields","metadataId":"d10e6afe9cb14c689cfe8dea5f98ac0f"}]', N'[]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600687841286', N'guns', N'guns$sys_file_info$version_back', N'替换文件', N'guns', N'SysFileInfoController', N'versionBack', N'SysFileInfo', N'文件信息相关接口', N'172.27.128.1', N'N', N'/sysFileInfo/versionBack', N'POST', N'Y', N'N', N'Set["versionBack"]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"fileBucket","groupValidationMessage":{"@type":"java.util.HashMap","previewByObjectName":Set["fileBucket不能为空"]},"metadataId":"cde44e8381dd475d9ecfec20e9c0bb5d"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"fileId","groupValidationMessage":{"@type":"java.util.HashMap","versionBack":Set["fileId不能为空"],"detail":Set["fileId不能为空"]},"metadataId":"b35767d5491847249482a2b8e108d65a"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Integer","fieldName":"fileLocation","metadataId":"7a9967836cf94aa284d96abb1edde2e2"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"filePath","metadataId":"df78dd6c5e4f497d8680ee174cacf82b"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"fileCode","groupValidationMessage":{"@type":"java.util.HashMap","edit":Set["fileCode不能为空"],"delete":Set["fileCode不能为空"]},"metadataId":"e198a3e4f94845d6806fe9034f622e2b"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"fileObjectName","groupValidationMessage":{"@type":"java.util.HashMap","previewByObjectName":Set["fileObjectName不能为空"]},"metadataId":"4985156412b84e6fb60a90ca338f2629"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"token","metadataId":"919438e3fdd2425da78faaeeaf10dd70"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"fileSuffix","metadataId":"6e399e58ec7645c1a516459cae43adfa"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"secretFlag","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["是否是机密文件不能为空"],"edit":Set["是否是机密文件不能为空"]},"metadataId":"7e90ea45c01a4f6d874ca306411fd844"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"fileOriginName","metadataId":"8c1907fefa594c6c8eb438a83166c43a"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Long","fieldName":"fileSizeKb","metadataId":"fe08dc904e01490c8dc2d02ac76f97ce"}]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"code","metadataId":"8d40a0ffaf7d4b338c2c3d9ddafeadf9"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"message","metadataId":"101dfac48f4b48928bd265dafe38cba5"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Object","fieldName":"data","metadataId":"390162d8db384f09a01ff5812f3c7b44"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"success","metadataId":"9d49ad13d8bb460c976e177a0d58006e"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600696229890', N'guns', N'guns$sys_file_info$file_info_list_page', N'分页查询文件信息表', N'guns', N'SysFileInfoController', N'fileInfoListPage', N'SysFileInfo', N'文件信息相关接口', N'172.27.128.1', N'N', N'/sysFileInfo/fileInfoListPage', N'GET', N'Y', N'N', NULL, N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"token","metadataId":"0aa55bd2ff604cd899059eae412037d4"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"fileOriginName","metadataId":"de5ca395bee44a828669bb549223ac3b"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"fileSuffix","metadataId":"b28aeabee079446e97d14d36f5753631"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Long","fieldName":"fileSizeKb","metadataId":"f3828c56a2334bd592eefe9552d6957e"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"secretFlag","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["是否是机密文件不能为空"],"edit":Set["是否是机密文件不能为空"]},"metadataId":"5be41bad2dbc41c1be4c5459b334de5d"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Integer","fieldName":"fileLocation","metadataId":"400a259e565040a096f8455c651b5a62"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"fileBucket","groupValidationMessage":{"@type":"java.util.HashMap","previewByObjectName":Set["fileBucket不能为空"]},"metadataId":"0f743e94e5c8490ea5d67d1366fd1920"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"fileObjectName","groupValidationMessage":{"@type":"java.util.HashMap","previewByObjectName":Set["fileObjectName不能为空"]},"metadataId":"c4785cceede944cc901080b5db5be441"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"filePath","metadataId":"e62a6450cebd49dd8b064cff7e4530d1"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"fileCode","groupValidationMessage":{"@type":"java.util.HashMap","edit":Set["fileCode不能为空"],"delete":Set["fileCode不能为空"]},"metadataId":"c72b817b1a4e419e8afa838c1e1f7448"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"fileId","groupValidationMessage":{"@type":"java.util.HashMap","versionBack":Set["fileId不能为空"],"detail":Set["fileId不能为空"]},"metadataId":"333baf66064543d9ad5053771cd890b5"}]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Object","fieldName":"data","metadataId":"eec5328c1aa94216825dc9e22d31ebcb"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"code","metadataId":"4b222338569a4c88ba5fac94f867a76a"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"message","metadataId":"25b0b7f20c5b4fbc82db2ac0fd99bc2f"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"success","metadataId":"24434183ce264e0f83aabc939ababf06"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600696229891', N'guns', N'guns$sys_file_info$preview_by_bucket_name_object_name', N'文件预览，通过bucketName和objectName', N'guns', N'SysFileInfoController', N'previewByBucketNameObjectName', N'SysFileInfo', N'文件信息相关接口', N'172.27.128.1', N'N', N'/sysFileInfo/previewByObjectName', N'GET', N'Y', N'N', N'Set["previewByObjectName"]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"fileSuffix","metadataId":"3bd1bc3ac4834e8ea5f1a4e2c1f1d14a"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"fileOriginName","metadataId":"9d9d41724c3e45fabdd3a134c2f28707"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"token","metadataId":"3dca42037d6a4a81ab5d3d549b5ee258"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"fileObjectName","groupValidationMessage":{"@type":"java.util.HashMap","previewByObjectName":Set["fileObjectName不能为空"]},"metadataId":"884982f44f364063b480ac99c4b1b4f3"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"fileId","groupValidationMessage":{"@type":"java.util.HashMap","versionBack":Set["fileId不能为空"],"detail":Set["fileId不能为空"]},"metadataId":"56aa0a35e9c240438171fda2fdc026e3"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"fileCode","groupValidationMessage":{"@type":"java.util.HashMap","edit":Set["fileCode不能为空"],"delete":Set["fileCode不能为空"]},"metadataId":"f538aa2710b64a9a8dc8decbc2cea9e8"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Integer","fieldName":"fileLocation","metadataId":"6e9dc3914bac413fac74104901eaf1ef"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"fileBucket","groupValidationMessage":{"@type":"java.util.HashMap","previewByObjectName":Set["fileBucket不能为空"]},"metadataId":"d951c6591a6f447395810ce911195db0"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"filePath","metadataId":"1d218e7ef51c4522bed18b68a59800f7"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"secretFlag","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["是否是机密文件不能为空"],"edit":Set["是否是机密文件不能为空"]},"metadataId":"96075e21d7b64d8585b7e5c85860c96f"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Long","fieldName":"fileSizeKb","metadataId":"9e7bed2378e54037809d1109ac7b1348"}]', N'[]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600700424194', N'guns', N'guns$sys_file_info$confirm_replace_file', N'确认替换附件', N'guns', N'SysFileInfoController', N'confirmReplaceFile', N'SysFileInfo', N'文件信息相关接口', N'172.27.128.1', N'N', N'/sysFileInfo/confirmReplaceFile', N'POST', N'Y', N'N', NULL, N'[]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"success","metadataId":"84fae231998e4a0b9c8d24e6b6c28ade"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"message","metadataId":"9744561442ff4e56bf4bc6ac0bc98b03"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Object","fieldName":"data","metadataId":"2154bc5e200a430597abdf4d21162b4a"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"code","metadataId":"7b2680d922f74464bfcd81d8a598a2f9"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600700424195', N'guns', N'guns$sys_file_info$get_file_info_list_by_file_ids', N'根据附件IDS查询附件信息', N'guns', N'SysFileInfoController', N'getFileInfoListByFileIds', N'SysFileInfo', N'文件信息相关接口', N'172.27.128.1', N'N', N'/sysFileInfo/getFileInfoListByFileIds', N'GET', N'Y', N'N', NULL, N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"ObjectStreamField[]","fieldName":"serialPersistentFields","metadataId":"73ff19fbbd2c4791843eec9e09ea3130"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"int","fieldName":"hash","metadataId":"8fc1c2edd5794db5983d943406a8007b"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"long","fieldName":"serialVersionUID","metadataId":"875fd8ac498b43c190c81d9e700eea55"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"char[]","fieldName":"value","metadataId":"cda7ebcf60e44797bffa576403d15e97"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Comparator","fieldName":"CASE_INSENSITIVE_ORDER","metadataId":"6ac9ba40d0f04cf7be17364fbda2535b"}]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Object","fieldName":"data","metadataId":"7ee77d5fe6ba4453a0b2ddb7317afff5"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"success","metadataId":"71e28f6c927c4168993dc718fa540224"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"message","metadataId":"923bdef3630148d7ba65970c3de30fcb"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"code","metadataId":"400ea4ec7c7249bf8bcddf846749fe56"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600700424196', N'guns', N'guns$sys_file_info$detail', N'查看详情文件信息表', N'guns', N'SysFileInfoController', N'detail', N'SysFileInfo', N'文件信息相关接口', N'172.27.128.1', N'N', N'/sysFileInfo/detail', N'GET', N'Y', N'N', N'Set["detail"]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Integer","fieldName":"fileLocation","metadataId":"85089c58a6354b15a18e0c2e8e61e349"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"secretFlag","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["是否是机密文件不能为空"],"edit":Set["是否是机密文件不能为空"]},"metadataId":"9af3b0ac5b9a4fab99ba18323bfba38b"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"filePath","metadataId":"b3a95d0184b944429b6aed411d8ff009"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"fileId","groupValidationMessage":{"@type":"java.util.HashMap","versionBack":Set["fileId不能为空"],"detail":Set["fileId不能为空"]},"metadataId":"e160590e26fc43ba8d6207b0947900d9"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"fileOriginName","metadataId":"9cee6151b72e41b3ab5cfe9709a9bbf7"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"fileBucket","groupValidationMessage":{"@type":"java.util.HashMap","previewByObjectName":Set["fileBucket不能为空"]},"metadataId":"ad3ccdeeb3b047cdbe32597119a30e65"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"fileCode","groupValidationMessage":{"@type":"java.util.HashMap","edit":Set["fileCode不能为空"],"delete":Set["fileCode不能为空"]},"metadataId":"7291d897c2e441e3bdb67f334bf3dc1c"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Long","fieldName":"fileSizeKb","metadataId":"dd499e9d837742b3a30f299036d51084"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"fileSuffix","metadataId":"40a44a29319049f5bb2e2340c15f6176"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"fileObjectName","groupValidationMessage":{"@type":"java.util.HashMap","previewByObjectName":Set["fileObjectName不能为空"]},"metadataId":"f83fcf501c5944ccb006a54fa64e26b0"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"token","metadataId":"69e66122e9244a409fb15e4c485d2bbe"}]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Object","fieldName":"data","metadataId":"292f8ed6d9554a6489b43887bf5e0406"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"message","metadataId":"9e734884b81f47aebd6a83b14be47160"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"success","metadataId":"6bd3b47e8dc04e6f98270b5c759e288d"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"code","metadataId":"56f642c024a74c858ce314278b65e582"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600708812802', N'guns', N'guns$sys_file_info$update', N'替换文件', N'guns', N'SysFileInfoController', N'update', N'SysFileInfo', N'文件信息相关接口', N'172.27.128.1', N'N', N'/sysFileInfo/update', N'POST', N'Y', N'N', NULL, N'[]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"success","metadataId":"61d720df0b6f4391bd5f959a0cccb370"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"message","metadataId":"9351e53948724c0e9b1ca85a664b0156"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"code","metadataId":"ef9032eff3b84b6f9498065de3ed89c1"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Object","fieldName":"data","metadataId":"76288000262e4023ba0ce0a4524ba57b"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600708812803', N'guns', N'guns$sys_file_info$private_download', N'私有文件下载', N'guns', N'SysFileInfoController', N'privateDownload', N'SysFileInfo', N'文件信息相关接口', N'172.27.128.1', N'N', N'/sysFileInfo/privateDownload', N'GET', N'Y', N'N', N'Set["detail"]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Integer","fieldName":"fileLocation","metadataId":"320972c5bb8a471098013be249334136"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"fileCode","groupValidationMessage":{"@type":"java.util.HashMap","edit":Set["fileCode不能为空"],"delete":Set["fileCode不能为空"]},"metadataId":"1ce7ba9e907d4286ac8ddf22628b670b"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"fileBucket","groupValidationMessage":{"@type":"java.util.HashMap","previewByObjectName":Set["fileBucket不能为空"]},"metadataId":"bf5e55c9121f4592b97f2de4e859c94c"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"filePath","metadataId":"d44e61062912422885dbb0068bf8a103"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"fileId","groupValidationMessage":{"@type":"java.util.HashMap","versionBack":Set["fileId不能为空"],"detail":Set["fileId不能为空"]},"metadataId":"35dd4821f5e24559ad7cc3b714c3b26f"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"fileObjectName","groupValidationMessage":{"@type":"java.util.HashMap","previewByObjectName":Set["fileObjectName不能为空"]},"metadataId":"ce0fdba0ee0942309be8f0f884f9c3f1"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"secretFlag","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["是否是机密文件不能为空"],"edit":Set["是否是机密文件不能为空"]},"metadataId":"ab93e550cbd1423ebdb256001a37cb51"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"fileOriginName","metadataId":"129672c6255044c9bf4184708d6b62e9"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"token","metadataId":"696457290fda46b7b79116bda62a1061"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Long","fieldName":"fileSizeKb","metadataId":"3b1c969332904af5a7080e8d39d12012"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"fileSuffix","metadataId":"5a7a02dfde8a4e56928f44486d9c267c"}]', N'[]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600708812804', N'guns', N'guns$sys_file_info$upload', N'上传文件', N'guns', N'SysFileInfoController', N'upload', N'SysFileInfo', N'文件信息相关接口', N'172.27.128.1', N'N', N'/sysFileInfo/upload', N'POST', N'Y', N'N', NULL, N'[]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"code","metadataId":"77680966143b4937860e26d3ac1851fb"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"message","metadataId":"4d288bb8b1e14582bfd6250912f58dae"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Object","fieldName":"data","metadataId":"ff16d1e4a5d148348ab112898d30d8a4"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"success","metadataId":"6a218d20f0c44e17917057ee2fd849b9"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600708812805', N'guns', N'guns$sys_file_info$public_download', N'公有文件下载', N'guns', N'SysFileInfoController', N'publicDownload', N'SysFileInfo', N'文件信息相关接口', N'172.27.128.1', N'N', N'/sysFileInfo/publicDownload', N'GET', N'N', N'N', N'Set["detail"]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Long","fieldName":"fileSizeKb","metadataId":"669b04e632ad417da3ef212bcae0bf2c"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"token","metadataId":"5473b1f2c6014bff8f71e69fe1494b6e"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"fileObjectName","groupValidationMessage":{"@type":"java.util.HashMap","previewByObjectName":Set["fileObjectName不能为空"]},"metadataId":"b3238c259f064f959d9d16deefc462db"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"fileId","groupValidationMessage":{"@type":"java.util.HashMap","versionBack":Set["fileId不能为空"],"detail":Set["fileId不能为空"]},"metadataId":"6c3ab787cf1740179a35a588fc35194e"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"fileCode","groupValidationMessage":{"@type":"java.util.HashMap","edit":Set["fileCode不能为空"],"delete":Set["fileCode不能为空"]},"metadataId":"e15c97374cdb4dbcbaabc0f4cb06fbf7"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"fileOriginName","metadataId":"5d317679c5de4c7caa4fed10bba64ba1"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"secretFlag","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["是否是机密文件不能为空"],"edit":Set["是否是机密文件不能为空"]},"metadataId":"56643723ef964861a280a69ef9c6b9de"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Integer","fieldName":"fileLocation","metadataId":"95cf0eb030a24dbcbe04d1f9b1164523"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"fileSuffix","metadataId":"b30c55aaf9d946558be6ba83dabbc573"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"filePath","metadataId":"c088f596644c4939a73d8dcf88e64afa"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"fileBucket","groupValidationMessage":{"@type":"java.util.HashMap","previewByObjectName":Set["fileBucket不能为空"]},"metadataId":"d193aa2502314d658f3f40658fb5d3bd"}]', N'[]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600717201410', N'guns', N'guns$sys_file_info$delete_really', N'删除文件信息（真删除文件信息）', N'guns', N'SysFileInfoController', N'deleteReally', N'SysFileInfo', N'文件信息相关接口', N'172.27.128.1', N'N', N'/sysFileInfo/deleteReally', N'POST', N'Y', N'N', N'Set["delete"]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"token","metadataId":"26f7ed39c7804955b81c38452baf9759"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"fileOriginName","metadataId":"7fb0d5de4ea54bc9bd53415dd945d932"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"fileBucket","groupValidationMessage":{"@type":"java.util.HashMap","previewByObjectName":Set["fileBucket不能为空"]},"metadataId":"201e162c5fa84bdd911a1ad91daca585"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"filePath","metadataId":"815243ecb76d48a98fb2a746813ae9de"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"fileObjectName","groupValidationMessage":{"@type":"java.util.HashMap","previewByObjectName":Set["fileObjectName不能为空"]},"metadataId":"ca5ca4a3d27044bc83b29926300f7833"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"secretFlag","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["是否是机密文件不能为空"],"edit":Set["是否是机密文件不能为空"]},"metadataId":"387f5097d61a47abbc5f9249d84f83f1"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Long","fieldName":"fileSizeKb","metadataId":"04bfe885ad0c43efa798274d0be1632e"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Integer","fieldName":"fileLocation","metadataId":"23625061886f45cfb90a10658cde4dce"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"fileId","groupValidationMessage":{"@type":"java.util.HashMap","versionBack":Set["fileId不能为空"],"detail":Set["fileId不能为空"]},"metadataId":"98b473db4fcc48a28be42509800196ad"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"fileSuffix","metadataId":"e6c67881c28a4f25972b766f4a997e2c"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"fileCode","groupValidationMessage":{"@type":"java.util.HashMap","edit":Set["fileCode不能为空"],"delete":Set["fileCode不能为空"]},"metadataId":"6d87bfef802547e2b3a9279606c07dc0"}]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"success","metadataId":"5c43d8a61b86468a826851ef0ae63b26"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"code","metadataId":"95663f03c4844967a2ce550f19b7bf2f"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Object","fieldName":"data","metadataId":"20716527bb184620b78d842a966e3a31"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"message","metadataId":"2b57f62d4cc546edab54aeb0e64e6265"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600717201411', N'guns', N'guns$test_single_tran$test_fail', N'测试单数据源事务失败', N'guns', N'TestSingleTranController', N'testFail', N'TestSingleTran', N'测试单数据源', N'172.27.128.1', N'N', N'/tran/single/fail', N'GET', N'Y', N'Y', NULL, N'[]', N'[]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600721395713', N'guns', N'guns$test_single_tran$test_success', N'测试单数据源事务成功', N'guns', N'TestSingleTranController', N'testSuccess', N'TestSingleTran', N'测试单数据源', N'172.27.128.1', N'N', N'/tran/single/success', N'GET', N'Y', N'Y', NULL, N'[]', N'[]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600721395714', N'guns', N'guns$login$get_current_login_user_info', N'获取当前用户的用户信息', N'guns', N'LoginController', N'getCurrentLoginUserInfo', N'Login', N'登陆登出管理', N'172.27.128.1', N'N', N'/getCurrentLoginUserInfo', N'GET', N'Y', N'N', NULL, N'[]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"message","metadataId":"20a352471656498fbdb4b158cab234ab"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"success","metadataId":"37390f61172542548670a3aa8fc39b47"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"code","metadataId":"8a75d583d83443e6bd09476c062d0290"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Object","fieldName":"data","metadataId":"348247c15eb94cf0ab87d2748ab2940e"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600721395715', N'guns', N'guns$login$login', N'登陆', N'guns', N'LoginController', N'login', N'Login', N'登陆登出管理', N'172.27.128.1', N'N', N'/login', N'POST', N'N', N'N', NULL, N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"account","groupValidationMessage":{"@type":"java.util.HashMap"},"metadataId":"5f392eb470594f12a0beca8f77a8a860"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"verKey","metadataId":"ed900895a707482086f676dc0887867c"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"rememberMe","metadataId":"22e3da61666d4ea2889b242e66689352"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"verCode","metadataId":"ab4d228792084cb39890881eeb520dd6"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"password","groupValidationMessage":{"@type":"java.util.HashMap"},"metadataId":"f38ebc755b2a48e48009ba32e28187dd"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"createCookie","metadataId":"025328b7762546fa92adca70f44e8e6f"}]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"message","metadataId":"5a4be5fe3fc744f79815154756936ffa"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"success","metadataId":"21859b5af8f14d7696f94b441a10b9c1"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"code","metadataId":"66ff09ac8ce24fd7b76bad9a11aab45a"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Object","fieldName":"data","metadataId":"5bdb463e6d4941448de6559983bf0d93"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600721395716', N'guns', N'guns$login$login_api', N'登陆（分离版）', N'guns', N'LoginController', N'loginApi', N'Login', N'登陆登出管理', N'172.27.128.1', N'N', N'/loginApi', N'POST', N'N', N'N', NULL, N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"createCookie","metadataId":"3d621cc18bc640e5a3340716483db8a5"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"verCode","metadataId":"701826454526496f82c07d7b9c4393da"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"password","groupValidationMessage":{"@type":"java.util.HashMap"},"metadataId":"91ad35a1c3fc46eeb22f3362ebdd1aa5"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"account","groupValidationMessage":{"@type":"java.util.HashMap"},"metadataId":"c1698f6170cb440cb3c2d206cfdc8baa"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"verKey","metadataId":"ba507ca1486a41f8adfb91e3f9a48f3a"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"rememberMe","metadataId":"5449b5a7d0cb43ef9e6cf07be9d49390"}]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"success","metadataId":"9f4519f9df7a43dab1b811a41a5bd543"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"code","metadataId":"2948cdb7c1764ec99caa23707801d2ed"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"message","metadataId":"5623d3505ded4c25beac5cb9be6a7de7"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Object","fieldName":"data","metadataId":"5dcbabed64fa47e5bf3e41978b35d206"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600721395717', N'guns', N'guns$login$logout_page', N'登出', N'guns', N'LoginController', N'logoutPage', N'Login', N'登陆登出管理', N'172.27.128.1', N'N', N'/logout', N'GET,POST', N'Y', N'N', NULL, N'[]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"code","metadataId":"2a35deb3054944748abc2fdd029a54c8"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Object","fieldName":"data","metadataId":"0e06d1b6dd844d7185b778ff03ed7528"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"success","metadataId":"3100a4cda4b04ead8664374d9b1d34bc"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"message","metadataId":"ed6ef5aa95d0477bbdac7ab7941741f3"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600721395718', N'guns', N'guns$demo$encode', N'示例加密方法', N'guns', N'DemoController', N'encode', N'Demo', N'示例', N'172.27.128.1', N'N', N'/encode', N'POST', N'N', N'N', NULL, N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"long","fieldName":"serialVersionUID","metadataId":"f718bf0c18274b369a832b3e99c3f50d"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"float","fieldName":"DEFAULT_LOAD_FACTOR","metadataId":"08b45e04a6f7466fbef2f9cd3a90dee2"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"int","fieldName":"DEFAULT_INITIAL_CAPACITY","metadataId":"4ec31f54b82845a089dee367757cbe2c"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"boolean","fieldName":"caseInsensitive","metadataId":"1eba6b3beb1a4ffc88b02968165a0c00"}]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"message","metadataId":"61fe39e3ab4843b98d4c425387b22d8d"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"code","metadataId":"bb6609cf32c04b86ba47431d2fa9397b"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"success","metadataId":"cc4b9ad5a0564ee09d75e7bfa1bc244f"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Object","fieldName":"data","metadataId":"0197500407bb4a28bd84d7f123135e47"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600729784321', N'guns', N'guns$demo$render_success', N'示例方法', N'guns', N'DemoController', N'renderSuccess', N'Demo', N'示例', N'172.27.128.1', N'N', N'/json/success', N'GET', N'Y', N'Y', NULL, N'[]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Object","fieldName":"data","metadataId":"6aeb79a9388e4515a9553e18396daad4"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"success","metadataId":"b6826f8d3bda498ea420c9fc337f7f39"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"code","metadataId":"c30052e80fd344918c1a1244c1c8a59e"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"message","metadataId":"5ba66ff790ae4591823842a1afb042f7"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600729784322', N'guns', N'guns$online_user_view$online_user', N'在线用户查看界面', N'guns', N'OnlineUserViewController', N'onlineUser', N'OnlineUserView', N'在线用户查看界面', N'172.27.128.1', N'Y', N'/view/onlineUser', N'GET', N'Y', N'Y', NULL, N'[]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"int","fieldName":"hash","metadataId":"daa44d81e2fc4abdb3615b903d1924e5"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"ObjectStreamField[]","fieldName":"serialPersistentFields","metadataId":"cca8adf5a057415a89589f3781ac30ab"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"char[]","fieldName":"value","metadataId":"18cba2e72c0847e0a42da62f9a6703cf"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"long","fieldName":"serialVersionUID","metadataId":"9ab0bc2f6bdb43ecac8678ddde80ee55"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Comparator","fieldName":"CASE_INSENSITIVE_ORDER","metadataId":"478f6f88f7864579b0bcd829aa3dfb7e"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600729784323', N'guns', N'guns$resource_view$resource_index', N'资源管理首页', N'guns', N'ResourceViewController', N'resourceIndex', N'ResourceView', N'资源管理界面', N'172.27.128.1', N'Y', N'/view/resource', N'GET', N'Y', N'Y', NULL, N'[]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Comparator","fieldName":"CASE_INSENSITIVE_ORDER","metadataId":"8f6171a54c6a497898812512d91e751c"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"char[]","fieldName":"value","metadataId":"d597ad7c286d424581db015c32bd32e3"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"int","fieldName":"hash","metadataId":"df266471aaed4e0ea15d307bb69564a0"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"long","fieldName":"serialVersionUID","metadataId":"f1bb4f0a700a4de895bf63e5ce17a646"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"ObjectStreamField[]","fieldName":"serialPersistentFields","metadataId":"d3ff820380dd43b8bb59ad85e69cbd64"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600729784324', N'guns', N'guns$resource_view$resource_detail', N'资源管理详情', N'guns', N'ResourceViewController', N'resourceDetail', N'ResourceView', N'资源管理界面', N'172.27.128.1', N'Y', N'/view/resource/detail', N'GET', N'Y', N'Y', NULL, N'[]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"ObjectStreamField[]","fieldName":"serialPersistentFields","metadataId":"c47d84a5ad044ac2856d8a3716b58d4c"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"long","fieldName":"serialVersionUID","metadataId":"352c218776b840998c0c714978e84ef2"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"char[]","fieldName":"value","metadataId":"ac5c11dfbcfa455fbe904f1b23244ce0"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"int","fieldName":"hash","metadataId":"feb96c37c2ea4220adb52557e47dd3e7"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Comparator","fieldName":"CASE_INSENSITIVE_ORDER","metadataId":"cf9c4960074843ceb3c042bdafc1fff5"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600733978626', N'guns', N'guns$personal_info$update_avatar', N'个人信息_修改头像', N'guns', N'PersonalInfoController', N'updateAvatar', N'PersonalInfo', N'个人信息', N'172.27.128.1', N'N', N'/sysUser/updateAvatar', N'POST', N'Y', N'N', N'Set["updateAvatar"]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["PhoneValue"],"fieldClassType":"String","fieldName":"phone","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["手机号码格式错误"],"edit":Set["手机号码格式错误"],"reg":Set["手机号码格式错误"]},"metadataId":"40fa299a6f9f4c31baaf91618b2061d6"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"password","groupValidationMessage":{"@type":"java.util.HashMap","updatePwd":Set["原密码不能为空"],"reg":Set["原密码不能为空"]},"metadataId":"aa4142dec56f49bb9138c1d838e5990d"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"avatar","groupValidationMessage":{"@type":"java.util.HashMap","updateAvatar":Set["头像不能为空"]},"metadataId":"1856e6aa2fda47f9b4dd7b61402973dd"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["Email"],"fieldClassType":"String","fieldName":"email","groupValidationMessage":{"@type":"java.util.HashMap","updateInfo":Set["邮箱格式错误"],"reg":Set["邮箱格式错误"]},"metadataId":"493ce2f9fb634107a57aad6124ec4d2c"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"List","fieldName":"grantRoleIdList","groupValidationMessage":{"@type":"java.util.HashMap","grantRole":Set["授权角色不能为空"]},"metadataId":"4fd0e96ff5a8449d832a3f486726585c"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["StatusValue","NotNull"],"fieldClassType":"Integer","fieldName":"statusFlag","groupValidationMessage":{"@type":"java.util.HashMap","updateStatus":Set["状态不能为空","状态不正确"]},"metadataId":"8aaae1bd87ee4de694a7c0a0de6deb64"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["DateValue"],"fieldClassType":"String","fieldName":"birthday","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["生日格式不正确"],"edit":Set["生日格式不正确"]},"metadataId":"13df2b243a0b4d9eb34c06887a0e400d"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"userId","groupValidationMessage":{"@type":"java.util.HashMap","resetPwd":Set["userId不能为空"],"edit":Set["userId不能为空"],"grantData":Set["userId不能为空"],"changeStatus":Set["userId不能为空"],"detail":Set["userId不能为空"],"grantRole":Set["userId不能为空"],"delete":Set["userId不能为空"]},"metadataId":"7a48b3980b8040cfa65d691adf51cd58"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"newPassword","groupValidationMessage":{"@type":"java.util.HashMap","updatePwd":Set["新密码不能为空"]},"metadataId":"044214bd9250407fbefc25ce93cccac1"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"nickName","metadataId":"6e75d0e3e53543089a4fecda106702d7"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotEmpty"],"fieldClassType":"List","fieldName":"userIds","groupValidationMessage":{"@type":"java.util.HashMap","batchDelete":Set["用户id集合不能为空"]},"metadataId":"85c83cec60df492e940bdb976ffd366b"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"realName","metadataId":"d9e96ad63f6743a1b75479278f630f41"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"List","fieldName":"grantOrgIdList","groupValidationMessage":{"@type":"java.util.HashMap","grantData":Set["授权数据不能为空"]},"metadataId":"09cd881aaf01454e968a0c462e6f1c0a"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"orgId","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["用户所属机构不能为空"],"edit":Set["用户所属机构不能为空"]},"metadataId":"930d17ca0ee347c183c835ca47f69a07"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"String","fieldName":"sex","groupValidationMessage":{"@type":"java.util.HashMap","updateInfo":Set["性别不能为空"]},"metadataId":"bb2d7a5786ab4771bab68f5340640011"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Long","fieldName":"positionId","metadataId":"d644dc4f9b754eb29e775d2941ddc97d"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"tel","metadataId":"619aeb966a744a21a3cd2308719ec442"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["TableUniqueValue","NotBlank"],"fieldClassType":"String","fieldName":"account","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["账号不能为空","账号存在重复"],"edit":Set["账号不能为空","账号存在重复"],"reg":Set["账号不能为空","账号存在重复"]},"metadataId":"4b7725a7b4e04756a02ad1a73c5a1866"}]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"code","metadataId":"1f84cdc3afb04e04bd5f5f819c23c793"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"message","metadataId":"ce7dfa6c9ca14935b6cceeb25442855d"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Object","fieldName":"data","metadataId":"d615589a68ab4c4c87450dba5d657b3e"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"success","metadataId":"a45119b3caf343b9b1fccb7d43f09444"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600733978627', N'guns', N'guns$personal_info$update_pwd', N'个人信息_修改密码', N'guns', N'PersonalInfoController', N'updatePwd', N'PersonalInfo', N'个人信息', N'172.27.128.1', N'N', N'/sysUser/updatePassword', N'POST', N'Y', N'N', N'Set["updatePwd"]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["TableUniqueValue","NotBlank"],"fieldClassType":"String","fieldName":"account","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["账号不能为空","账号存在重复"],"edit":Set["账号不能为空","账号存在重复"],"reg":Set["账号不能为空","账号存在重复"]},"metadataId":"01a3fcefcbbd48ca9878eabb3b6005f4"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotEmpty"],"fieldClassType":"List","fieldName":"userIds","groupValidationMessage":{"@type":"java.util.HashMap","batchDelete":Set["用户id集合不能为空"]},"metadataId":"98607282cb4b4eab8982f092a22e4f93"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Long","fieldName":"positionId","metadataId":"5c9cb3f53add4c089ecbcdea97e50218"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"avatar","groupValidationMessage":{"@type":"java.util.HashMap","updateAvatar":Set["头像不能为空"]},"metadataId":"99218a28029f4f79b838f8bf7a92a7a3"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["Email"],"fieldClassType":"String","fieldName":"email","groupValidationMessage":{"@type":"java.util.HashMap","updateInfo":Set["邮箱格式错误"],"reg":Set["邮箱格式错误"]},"metadataId":"77a8a14a9c1a4ef691527638ad8e175f"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["PhoneValue"],"fieldClassType":"String","fieldName":"phone","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["手机号码格式错误"],"edit":Set["手机号码格式错误"],"reg":Set["手机号码格式错误"]},"metadataId":"1665d24e82014788ad7ac092dcbfc2aa"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["DateValue"],"fieldClassType":"String","fieldName":"birthday","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["生日格式不正确"],"edit":Set["生日格式不正确"]},"metadataId":"97988c608f2c4719b9e1da20766b9c43"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"List","fieldName":"grantOrgIdList","groupValidationMessage":{"@type":"java.util.HashMap","grantData":Set["授权数据不能为空"]},"metadataId":"4eb1657d9ef540cba35c808600988f43"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"nickName","metadataId":"701e0f1ec3c546da864a1841ea6d9e7b"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"realName","metadataId":"8cff03a6691c45ea8a23c152f3f003bc"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"userId","groupValidationMessage":{"@type":"java.util.HashMap","resetPwd":Set["userId不能为空"],"edit":Set["userId不能为空"],"grantData":Set["userId不能为空"],"changeStatus":Set["userId不能为空"],"detail":Set["userId不能为空"],"grantRole":Set["userId不能为空"],"delete":Set["userId不能为空"]},"metadataId":"dc10db3441ef4ccfb188fc2b44b47ae8"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"orgId","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["用户所属机构不能为空"],"edit":Set["用户所属机构不能为空"]},"metadataId":"9481018de8b34011913e01b72a83fb5e"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["StatusValue","NotNull"],"fieldClassType":"Integer","fieldName":"statusFlag","groupValidationMessage":{"@type":"java.util.HashMap","updateStatus":Set["状态不能为空","状态不正确"]},"metadataId":"e6f0ad03249748d9a32f38086cc99624"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"String","fieldName":"sex","groupValidationMessage":{"@type":"java.util.HashMap","updateInfo":Set["性别不能为空"]},"metadataId":"48889584075347559a73e64de141ecdc"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"password","groupValidationMessage":{"@type":"java.util.HashMap","updatePwd":Set["原密码不能为空"],"reg":Set["原密码不能为空"]},"metadataId":"b1ba53134b3145099ef15c64788452ac"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"newPassword","groupValidationMessage":{"@type":"java.util.HashMap","updatePwd":Set["新密码不能为空"]},"metadataId":"8ee064c4f7e84a1998e03ce890b35e25"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"tel","metadataId":"486d94284f6e42f8ad9f7670c16f052a"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"List","fieldName":"grantRoleIdList","groupValidationMessage":{"@type":"java.util.HashMap","grantRole":Set["授权角色不能为空"]},"metadataId":"19affd8f8a2b4434919cf32563df4da9"}]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"code","metadataId":"e4bd1981836346d4ad449140be914342"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"success","metadataId":"b930c1309e4e4d84ac9028d746e32526"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"message","metadataId":"8a0a7189c82a436d8e15d1987dfe9db0"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Object","fieldName":"data","metadataId":"14381af6a89d42f8a586ba93173d3cc1"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600733978628', N'guns', N'guns$personal_info$update_info', N'个人信息_更新个人信息', N'guns', N'PersonalInfoController', N'updateInfo', N'PersonalInfo', N'个人信息', N'172.27.128.1', N'N', N'/sysUser/updateInfo', N'POST', N'Y', N'N', N'Set["updateInfo"]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"newPassword","groupValidationMessage":{"@type":"java.util.HashMap","updatePwd":Set["新密码不能为空"]},"metadataId":"c508871453654d76bc823cd642dcdcb1"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["Email"],"fieldClassType":"String","fieldName":"email","groupValidationMessage":{"@type":"java.util.HashMap","updateInfo":Set["邮箱格式错误"],"reg":Set["邮箱格式错误"]},"metadataId":"0d7142e9b6cf464dbc027f38a46b3978"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Long","fieldName":"positionId","metadataId":"34abfcd5feb349b492f412e5ce3b4a32"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["TableUniqueValue","NotBlank"],"fieldClassType":"String","fieldName":"account","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["账号不能为空","账号存在重复"],"edit":Set["账号不能为空","账号存在重复"],"reg":Set["账号不能为空","账号存在重复"]},"metadataId":"efde318405f349b9aba25342b660012f"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"avatar","groupValidationMessage":{"@type":"java.util.HashMap","updateAvatar":Set["头像不能为空"]},"metadataId":"a4d825b76cc64cb894ad0b464ede7ccf"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"List","fieldName":"grantOrgIdList","groupValidationMessage":{"@type":"java.util.HashMap","grantData":Set["授权数据不能为空"]},"metadataId":"33b4d4c08f0148faa2b6c89e8973c1a9"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"List","fieldName":"grantRoleIdList","groupValidationMessage":{"@type":"java.util.HashMap","grantRole":Set["授权角色不能为空"]},"metadataId":"d82bd5d5ee914a6c9fd70f3051b61f91"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["DateValue"],"fieldClassType":"String","fieldName":"birthday","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["生日格式不正确"],"edit":Set["生日格式不正确"]},"metadataId":"b3c4e447ab1d4229bcf44fc7f3c61b40"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"nickName","metadataId":"a6920cb10f4941b6b265620c142a50d7"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"orgId","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["用户所属机构不能为空"],"edit":Set["用户所属机构不能为空"]},"metadataId":"f677a80b3b7e44dfbef5e9b713492c6c"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"tel","metadataId":"7c5f2440a59543e092d837485ea86951"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"password","groupValidationMessage":{"@type":"java.util.HashMap","updatePwd":Set["原密码不能为空"],"reg":Set["原密码不能为空"]},"metadataId":"8f875b3c9e7944449171db8a49d38ffe"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"realName","metadataId":"3271bea00e0e4cd68a846f587d7d28aa"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"String","fieldName":"sex","groupValidationMessage":{"@type":"java.util.HashMap","updateInfo":Set["性别不能为空"]},"metadataId":"a541ba8359a64167977d6be14657358f"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotEmpty"],"fieldClassType":"List","fieldName":"userIds","groupValidationMessage":{"@type":"java.util.HashMap","batchDelete":Set["用户id集合不能为空"]},"metadataId":"a5d679fc15324f9287d0a6efc415590a"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["StatusValue","NotNull"],"fieldClassType":"Integer","fieldName":"statusFlag","groupValidationMessage":{"@type":"java.util.HashMap","updateStatus":Set["状态不能为空","状态不正确"]},"metadataId":"e9babc9b205b4bdaba0cea75a15cb70a"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["PhoneValue"],"fieldClassType":"String","fieldName":"phone","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["手机号码格式错误"],"edit":Set["手机号码格式错误"],"reg":Set["手机号码格式错误"]},"metadataId":"16eecb69cf074deca010dd831fd6d6eb"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"userId","groupValidationMessage":{"@type":"java.util.HashMap","resetPwd":Set["userId不能为空"],"edit":Set["userId不能为空"],"grantData":Set["userId不能为空"],"changeStatus":Set["userId不能为空"],"detail":Set["userId不能为空"],"grantRole":Set["userId不能为空"],"delete":Set["userId不能为空"]},"metadataId":"e5f192526789466a9d43ed47c3aa8512"}]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"success","metadataId":"4e02b6f70e8a482bb6cd16f8227df2a1"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Object","fieldName":"data","metadataId":"44039ef7dde74ca18204cc7e08dc887f"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"code","metadataId":"a65cf1b8a4de4983a057227122dc5e43"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"message","metadataId":"5b8628568bc64a779af53844d0c97680"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600733978629', N'guns', N'guns$sys_user$grant_role', N'系统用户_授权角色', N'guns', N'SysUserController', N'grantRole', N'SysUser', N'用户管理', N'172.27.128.1', N'N', N'/sysUser/grantRole', N'POST', N'Y', N'Y', N'Set["grantRole"]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotEmpty"],"fieldClassType":"List","fieldName":"userIds","groupValidationMessage":{"@type":"java.util.HashMap","batchDelete":Set["用户id集合不能为空"]},"metadataId":"a4449fe5f3304b46a6ed2443384082c5"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"nickName","metadataId":"baea35bbb6264de28cee257209735e2f"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"List","fieldName":"grantRoleIdList","groupValidationMessage":{"@type":"java.util.HashMap","grantRole":Set["授权角色不能为空"]},"metadataId":"8f1f902788474465a9bf4d1510951724"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"List","fieldName":"grantOrgIdList","groupValidationMessage":{"@type":"java.util.HashMap","grantData":Set["授权数据不能为空"]},"metadataId":"aa577fa57b1844cab9fa5d86cdacd473"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["DateValue"],"fieldClassType":"String","fieldName":"birthday","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["生日格式不正确"],"edit":Set["生日格式不正确"]},"metadataId":"1016499ed23444e48630f5f372d5460b"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["Email"],"fieldClassType":"String","fieldName":"email","groupValidationMessage":{"@type":"java.util.HashMap","updateInfo":Set["邮箱格式错误"],"reg":Set["邮箱格式错误"]},"metadataId":"dba4c8f10a694a4c9a2aba534624e295"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Long","fieldName":"positionId","metadataId":"25eef562919c44e6bb56d0e99a409c14"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"tel","metadataId":"f9a2cc24b84b4b9d8f44cc34493240e2"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"orgId","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["用户所属机构不能为空"],"edit":Set["用户所属机构不能为空"]},"metadataId":"be5cb0e40ad54a4182f61a0ab8853e34"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["PhoneValue"],"fieldClassType":"String","fieldName":"phone","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["手机号码格式错误"],"edit":Set["手机号码格式错误"],"reg":Set["手机号码格式错误"]},"metadataId":"1496b6dd6d0e40c182149c09aa12a203"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"userId","groupValidationMessage":{"@type":"java.util.HashMap","resetPwd":Set["userId不能为空"],"edit":Set["userId不能为空"],"grantData":Set["userId不能为空"],"changeStatus":Set["userId不能为空"],"detail":Set["userId不能为空"],"grantRole":Set["userId不能为空"],"delete":Set["userId不能为空"]},"metadataId":"99afe804811d4d20a4726c42306292a7"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"realName","metadataId":"0fb84faa6c7241969ccd3a3ac1f8a590"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"password","groupValidationMessage":{"@type":"java.util.HashMap","updatePwd":Set["原密码不能为空"],"reg":Set["原密码不能为空"]},"metadataId":"74fc207ba01141e7b4a9f566f4b03326"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"avatar","groupValidationMessage":{"@type":"java.util.HashMap","updateAvatar":Set["头像不能为空"]},"metadataId":"8ebc8176158c4dc99da7965405aaea13"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["TableUniqueValue","NotBlank"],"fieldClassType":"String","fieldName":"account","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["账号不能为空","账号存在重复"],"edit":Set["账号不能为空","账号存在重复"],"reg":Set["账号不能为空","账号存在重复"]},"metadataId":"85096b2d1d944cf6a5ae0e3437dc0085"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"String","fieldName":"sex","groupValidationMessage":{"@type":"java.util.HashMap","updateInfo":Set["性别不能为空"]},"metadataId":"a2dc278923084c6b82042ffef6d1e1b3"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["StatusValue","NotNull"],"fieldClassType":"Integer","fieldName":"statusFlag","groupValidationMessage":{"@type":"java.util.HashMap","updateStatus":Set["状态不能为空","状态不正确"]},"metadataId":"a20285187be3401580d0470b53a5f1af"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"newPassword","groupValidationMessage":{"@type":"java.util.HashMap","updatePwd":Set["新密码不能为空"]},"metadataId":"475176a404054dd397c2e36b362a2228"}]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Object","fieldName":"data","metadataId":"b8587242b34f4be8a87ef00418a448e5"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"success","metadataId":"198c405184b344b7a858b8722823980d"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"code","metadataId":"48a67f9910dc449fbe2832a09a025def"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"message","metadataId":"6a7dd2eae89e4cb38bc74b3ed50b30db"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600742367234', N'guns', N'guns$sys_user$add', N'系统用户_增加', N'guns', N'SysUserController', N'add', N'SysUser', N'用户管理', N'172.27.128.1', N'N', N'/sysUser/add', N'POST', N'Y', N'Y', N'Set["add"]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["TableUniqueValue","NotBlank"],"fieldClassType":"String","fieldName":"account","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["账号不能为空","账号存在重复"],"edit":Set["账号不能为空","账号存在重复"],"reg":Set["账号不能为空","账号存在重复"]},"metadataId":"ade37982488649a3877eb2b2a4814d5f"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"tel","metadataId":"ad1395e1631a4742949b21cdf86ff26f"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"password","groupValidationMessage":{"@type":"java.util.HashMap","updatePwd":Set["原密码不能为空"],"reg":Set["原密码不能为空"]},"metadataId":"b55040b5b5d040df9d837032d41a1450"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"nickName","metadataId":"bd1f2f847ec14cda9d77b00012babc98"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["DateValue"],"fieldClassType":"String","fieldName":"birthday","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["生日格式不正确"],"edit":Set["生日格式不正确"]},"metadataId":"aa0104ebe41d4d75956563c1b11ba916"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"List","fieldName":"grantOrgIdList","groupValidationMessage":{"@type":"java.util.HashMap","grantData":Set["授权数据不能为空"]},"metadataId":"62154822002640efa67382f2cea7d300"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["StatusValue","NotNull"],"fieldClassType":"Integer","fieldName":"statusFlag","groupValidationMessage":{"@type":"java.util.HashMap","updateStatus":Set["状态不能为空","状态不正确"]},"metadataId":"d102ad16894c4978a7128e82d0f7d9e3"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Long","fieldName":"positionId","metadataId":"2d5723a4701540b8b5cea83cacf11850"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotEmpty"],"fieldClassType":"List","fieldName":"userIds","groupValidationMessage":{"@type":"java.util.HashMap","batchDelete":Set["用户id集合不能为空"]},"metadataId":"07236e7536224208b069daae5822a498"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"avatar","groupValidationMessage":{"@type":"java.util.HashMap","updateAvatar":Set["头像不能为空"]},"metadataId":"9a9cdb51afbd48569a865d71e2e62870"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"newPassword","groupValidationMessage":{"@type":"java.util.HashMap","updatePwd":Set["新密码不能为空"]},"metadataId":"902db00403c840348d25eb41c0c99e5e"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"List","fieldName":"grantRoleIdList","groupValidationMessage":{"@type":"java.util.HashMap","grantRole":Set["授权角色不能为空"]},"metadataId":"9b2550f0d9624e5cb480f588fbfbbc6c"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"String","fieldName":"sex","groupValidationMessage":{"@type":"java.util.HashMap","updateInfo":Set["性别不能为空"]},"metadataId":"03b8aa0010f84dfe973ec3ee6a2a9f38"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"userId","groupValidationMessage":{"@type":"java.util.HashMap","resetPwd":Set["userId不能为空"],"edit":Set["userId不能为空"],"grantData":Set["userId不能为空"],"changeStatus":Set["userId不能为空"],"detail":Set["userId不能为空"],"grantRole":Set["userId不能为空"],"delete":Set["userId不能为空"]},"metadataId":"09ee0a861713444bb127c48ab960beef"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["Email"],"fieldClassType":"String","fieldName":"email","groupValidationMessage":{"@type":"java.util.HashMap","updateInfo":Set["邮箱格式错误"],"reg":Set["邮箱格式错误"]},"metadataId":"52f58d0c9b2d425d802e6c3607db975d"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["PhoneValue"],"fieldClassType":"String","fieldName":"phone","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["手机号码格式错误"],"edit":Set["手机号码格式错误"],"reg":Set["手机号码格式错误"]},"metadataId":"794f0b0cb48045b1a47db0aa9a2f7f8b"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"orgId","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["用户所属机构不能为空"],"edit":Set["用户所属机构不能为空"]},"metadataId":"8cda2e5bd5c94a46af12565c8c174960"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"realName","metadataId":"c814366598dc4950841dbbb100684396"}]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"success","metadataId":"1a54cef69a6a471c944198b21f35ce77"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Object","fieldName":"data","metadataId":"cde829f2a1024c208a51b039474b5da7"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"code","metadataId":"387bcd48a9b64c44bbbd03a002664259"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"message","metadataId":"59ade600b6cc406c891e491362f5fe51"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600742367235', N'guns', N'guns$sys_user$selector', N'系统用户_选择器', N'guns', N'SysUserController', N'selector', N'SysUser', N'用户管理', N'172.27.128.1', N'N', N'/sysUser/selector', N'GET', N'Y', N'Y', NULL, N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"newPassword","groupValidationMessage":{"@type":"java.util.HashMap","updatePwd":Set["新密码不能为空"]},"metadataId":"84dc021a2dc54b34b4808e56c025d885"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"avatar","groupValidationMessage":{"@type":"java.util.HashMap","updateAvatar":Set["头像不能为空"]},"metadataId":"c94490c5e4524b6e81007858b26b28fb"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Long","fieldName":"positionId","metadataId":"ca350138f40647f98cc24a2ecbebfff9"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"orgId","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["用户所属机构不能为空"],"edit":Set["用户所属机构不能为空"]},"metadataId":"5f7a40a43817482a82a31134764a4844"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["DateValue"],"fieldClassType":"String","fieldName":"birthday","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["生日格式不正确"],"edit":Set["生日格式不正确"]},"metadataId":"b39c2ad32431412aa666141baacb67df"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"String","fieldName":"sex","groupValidationMessage":{"@type":"java.util.HashMap","updateInfo":Set["性别不能为空"]},"metadataId":"c67bb8749ea4427ab8ecde0cb5cc85cf"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"List","fieldName":"grantOrgIdList","groupValidationMessage":{"@type":"java.util.HashMap","grantData":Set["授权数据不能为空"]},"metadataId":"3b0a135c77ac451b84fe281fd9a51d52"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"password","groupValidationMessage":{"@type":"java.util.HashMap","updatePwd":Set["原密码不能为空"],"reg":Set["原密码不能为空"]},"metadataId":"e028394d7cca4d14b3a0857227811202"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["TableUniqueValue","NotBlank"],"fieldClassType":"String","fieldName":"account","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["账号不能为空","账号存在重复"],"edit":Set["账号不能为空","账号存在重复"],"reg":Set["账号不能为空","账号存在重复"]},"metadataId":"529698481640462591021ec35a403063"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"userId","groupValidationMessage":{"@type":"java.util.HashMap","resetPwd":Set["userId不能为空"],"edit":Set["userId不能为空"],"grantData":Set["userId不能为空"],"changeStatus":Set["userId不能为空"],"detail":Set["userId不能为空"],"grantRole":Set["userId不能为空"],"delete":Set["userId不能为空"]},"metadataId":"214b3f55dc314200b425153bd39ed7d2"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["Email"],"fieldClassType":"String","fieldName":"email","groupValidationMessage":{"@type":"java.util.HashMap","updateInfo":Set["邮箱格式错误"],"reg":Set["邮箱格式错误"]},"metadataId":"5d40356055ce4278b57bda9561d9f5fd"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"realName","metadataId":"567895a79970409ab5bcf4873123a49c"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotEmpty"],"fieldClassType":"List","fieldName":"userIds","groupValidationMessage":{"@type":"java.util.HashMap","batchDelete":Set["用户id集合不能为空"]},"metadataId":"c83d73e10df14d7aaca9d841c74b0120"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["PhoneValue"],"fieldClassType":"String","fieldName":"phone","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["手机号码格式错误"],"edit":Set["手机号码格式错误"],"reg":Set["手机号码格式错误"]},"metadataId":"8f5ad4138ed44f6c8759e3f332ebdcf5"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"nickName","metadataId":"8c6822f1221849b3a1bb59f77eeab480"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["StatusValue","NotNull"],"fieldClassType":"Integer","fieldName":"statusFlag","groupValidationMessage":{"@type":"java.util.HashMap","updateStatus":Set["状态不能为空","状态不正确"]},"metadataId":"078746967d2c454e803aae4b2ccdb994"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"tel","metadataId":"77a951d38c2a45aea144a54ea855a8ee"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"List","fieldName":"grantRoleIdList","groupValidationMessage":{"@type":"java.util.HashMap","grantRole":Set["授权角色不能为空"]},"metadataId":"71241506dc40497d9288064bca2b5acb"}]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"success","metadataId":"3b4eba0dc96a47198d1dedbdc86c0b62"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"code","metadataId":"db8dafcbe62a464a820280ae8e272b63"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"message","metadataId":"5ede7a0248bb4f1a8145e213096fcd45"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Object","fieldName":"data","metadataId":"fd3714ce3be14e23ac270ca1297b6735"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600746561537', N'guns', N'guns$sys_user$own_data', N'系统用户_获取用户数据范围列表', N'guns', N'SysUserController', N'ownData', N'SysUser', N'用户管理', N'172.27.128.1', N'N', N'/sysUser/getUserDataScope', N'GET', N'Y', N'Y', N'Set["detail"]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["PhoneValue"],"fieldClassType":"String","fieldName":"phone","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["手机号码格式错误"],"edit":Set["手机号码格式错误"],"reg":Set["手机号码格式错误"]},"metadataId":"94e5e2286d7844dfb79823e733048e6c"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["TableUniqueValue","NotBlank"],"fieldClassType":"String","fieldName":"account","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["账号不能为空","账号存在重复"],"edit":Set["账号不能为空","账号存在重复"],"reg":Set["账号不能为空","账号存在重复"]},"metadataId":"866c7efa521a42c8b0f9e5913c637dc3"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"avatar","groupValidationMessage":{"@type":"java.util.HashMap","updateAvatar":Set["头像不能为空"]},"metadataId":"a084518c70ed486a9fad58bed43b7d76"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"String","fieldName":"sex","groupValidationMessage":{"@type":"java.util.HashMap","updateInfo":Set["性别不能为空"]},"metadataId":"777816f4782345748b67a4588a27c8cd"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"newPassword","groupValidationMessage":{"@type":"java.util.HashMap","updatePwd":Set["新密码不能为空"]},"metadataId":"1cc607b5042e4ab8a4d20ddac764f195"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["DateValue"],"fieldClassType":"String","fieldName":"birthday","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["生日格式不正确"],"edit":Set["生日格式不正确"]},"metadataId":"ac4ef62ee01f4e61a838298d5bb4f46d"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"List","fieldName":"grantOrgIdList","groupValidationMessage":{"@type":"java.util.HashMap","grantData":Set["授权数据不能为空"]},"metadataId":"910c77a38c594993aa994466bd2765ba"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"tel","metadataId":"a9a1260ac2424004a8529593077f1397"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"orgId","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["用户所属机构不能为空"],"edit":Set["用户所属机构不能为空"]},"metadataId":"6eaca090e1b24d5ab6174275c5a57094"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"userId","groupValidationMessage":{"@type":"java.util.HashMap","resetPwd":Set["userId不能为空"],"edit":Set["userId不能为空"],"grantData":Set["userId不能为空"],"changeStatus":Set["userId不能为空"],"detail":Set["userId不能为空"],"grantRole":Set["userId不能为空"],"delete":Set["userId不能为空"]},"metadataId":"91a808120f7f4ac5ab0ac4c3cb232ca0"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"password","groupValidationMessage":{"@type":"java.util.HashMap","updatePwd":Set["原密码不能为空"],"reg":Set["原密码不能为空"]},"metadataId":"dbf6a4efb93447718a47b7debb2560d0"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Long","fieldName":"positionId","metadataId":"52aca6fdda28474ebfa5024944ae55cf"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["Email"],"fieldClassType":"String","fieldName":"email","groupValidationMessage":{"@type":"java.util.HashMap","updateInfo":Set["邮箱格式错误"],"reg":Set["邮箱格式错误"]},"metadataId":"48419d9f365b4ed38fddfc2a9b6da677"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["StatusValue","NotNull"],"fieldClassType":"Integer","fieldName":"statusFlag","groupValidationMessage":{"@type":"java.util.HashMap","updateStatus":Set["状态不能为空","状态不正确"]},"metadataId":"11d75b73141c450088f00f0a058fbc16"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotEmpty"],"fieldClassType":"List","fieldName":"userIds","groupValidationMessage":{"@type":"java.util.HashMap","batchDelete":Set["用户id集合不能为空"]},"metadataId":"d48eab4571834b2597420af3ebcebf75"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"nickName","metadataId":"39de6a1c4c7247df8f21ca6e8a47cb4a"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"realName","metadataId":"fdcd10d28ce44b4a8abfb94308e1de9b"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"List","fieldName":"grantRoleIdList","groupValidationMessage":{"@type":"java.util.HashMap","grantRole":Set["授权角色不能为空"]},"metadataId":"a2b91e425f8b404d9f26ee168cc2ac15"}]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Object","fieldName":"data","metadataId":"ce8f3261486e4f8ca892b8a12d91b653"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"code","metadataId":"541e73f790164872947061ebcfa65411"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"message","metadataId":"f900b02a2d0a4a969203a8ba8c5014b8"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"success","metadataId":"452a6112d3764fdcb1f1eb3638c32aa1"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600746561538', N'guns', N'guns$sys_user$edit', N'系统用户_编辑', N'guns', N'SysUserController', N'edit', N'SysUser', N'用户管理', N'172.27.128.1', N'N', N'/sysUser/edit', N'POST', N'Y', N'Y', N'Set["edit"]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"userId","groupValidationMessage":{"@type":"java.util.HashMap","resetPwd":Set["userId不能为空"],"edit":Set["userId不能为空"],"grantData":Set["userId不能为空"],"changeStatus":Set["userId不能为空"],"detail":Set["userId不能为空"],"grantRole":Set["userId不能为空"],"delete":Set["userId不能为空"]},"metadataId":"1fc111fc226c4fd4b7a60aca97d6b9a8"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"password","groupValidationMessage":{"@type":"java.util.HashMap","updatePwd":Set["原密码不能为空"],"reg":Set["原密码不能为空"]},"metadataId":"6761bcfcfe04447a931e9a32a3745dca"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"nickName","metadataId":"f564480b487046a4a02a482a45f93d1e"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"String","fieldName":"sex","groupValidationMessage":{"@type":"java.util.HashMap","updateInfo":Set["性别不能为空"]},"metadataId":"8b3f312f7ed447bc9ea59ff8449016b0"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"List","fieldName":"grantRoleIdList","groupValidationMessage":{"@type":"java.util.HashMap","grantRole":Set["授权角色不能为空"]},"metadataId":"f74f150f089c4d968cc05fb713de7a11"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["StatusValue","NotNull"],"fieldClassType":"Integer","fieldName":"statusFlag","groupValidationMessage":{"@type":"java.util.HashMap","updateStatus":Set["状态不能为空","状态不正确"]},"metadataId":"151f8f7424dc4445b71dd823ca1dd366"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["PhoneValue"],"fieldClassType":"String","fieldName":"phone","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["手机号码格式错误"],"edit":Set["手机号码格式错误"],"reg":Set["手机号码格式错误"]},"metadataId":"41e2fbf90c8b42eea7d755223d228db1"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"avatar","groupValidationMessage":{"@type":"java.util.HashMap","updateAvatar":Set["头像不能为空"]},"metadataId":"eaae417981c34751b5ea13d70549ad9d"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["TableUniqueValue","NotBlank"],"fieldClassType":"String","fieldName":"account","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["账号不能为空","账号存在重复"],"edit":Set["账号不能为空","账号存在重复"],"reg":Set["账号不能为空","账号存在重复"]},"metadataId":"7c34182f4790439bbe1fcaf004954b99"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"realName","metadataId":"86b1b9ed22df4d6fb4f2408a4d8369b4"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["DateValue"],"fieldClassType":"String","fieldName":"birthday","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["生日格式不正确"],"edit":Set["生日格式不正确"]},"metadataId":"ce100babef374a048bc3b4f31e191ca8"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["Email"],"fieldClassType":"String","fieldName":"email","groupValidationMessage":{"@type":"java.util.HashMap","updateInfo":Set["邮箱格式错误"],"reg":Set["邮箱格式错误"]},"metadataId":"88c64733d3f746758d7c5e26e63d3602"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"orgId","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["用户所属机构不能为空"],"edit":Set["用户所属机构不能为空"]},"metadataId":"6b9466f743074d3c9c237c2a5f1fe66d"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Long","fieldName":"positionId","metadataId":"0048c3c0334d4086a4a0e3b8b5fe2c86"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"tel","metadataId":"0788ae73412546329f9c94fab8076dff"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"newPassword","groupValidationMessage":{"@type":"java.util.HashMap","updatePwd":Set["新密码不能为空"]},"metadataId":"3f315e50bdbe4412b620993d7a203bfc"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotEmpty"],"fieldClassType":"List","fieldName":"userIds","groupValidationMessage":{"@type":"java.util.HashMap","batchDelete":Set["用户id集合不能为空"]},"metadataId":"c7d714882edb4759b9e8c6459d1438b2"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"List","fieldName":"grantOrgIdList","groupValidationMessage":{"@type":"java.util.HashMap","grantData":Set["授权数据不能为空"]},"metadataId":"14db24a76ab04163bad1b03997b72146"}]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"message","metadataId":"09c77a8dd9824da5b5d05e7211f7a1c8"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Object","fieldName":"data","metadataId":"e963dfeaa8ab4be0b48de103d1f72620"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"code","metadataId":"cf9ec560d3c94577b018165758463a25"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"success","metadataId":"3946e62a5416475fb48a935fd42bc9ed"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600750755841', N'guns', N'guns$sys_user$change_status', N'系统用户_修改状态', N'guns', N'SysUserController', N'changeStatus', N'SysUser', N'用户管理', N'172.27.128.1', N'N', N'/sysUser/changeStatus', N'POST', N'Y', N'Y', N'Set["changeStatus"]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"nickName","metadataId":"dd255c59b8454faaac959cb8699092dc"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"password","groupValidationMessage":{"@type":"java.util.HashMap","updatePwd":Set["原密码不能为空"],"reg":Set["原密码不能为空"]},"metadataId":"b3d1b0d8a4284c58b54f5cb2d04374eb"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["StatusValue","NotNull"],"fieldClassType":"Integer","fieldName":"statusFlag","groupValidationMessage":{"@type":"java.util.HashMap","updateStatus":Set["状态不能为空","状态不正确"]},"metadataId":"749bb456a9a34f67b379a07972eb7086"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotEmpty"],"fieldClassType":"List","fieldName":"userIds","groupValidationMessage":{"@type":"java.util.HashMap","batchDelete":Set["用户id集合不能为空"]},"metadataId":"4fb83c0ba2b34f9fb490b71ad4093bb3"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["TableUniqueValue","NotBlank"],"fieldClassType":"String","fieldName":"account","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["账号不能为空","账号存在重复"],"edit":Set["账号不能为空","账号存在重复"],"reg":Set["账号不能为空","账号存在重复"]},"metadataId":"0c72811af6114e67b5c46343f9163e3e"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"realName","metadataId":"94926a45ac8543eca012cae9e5cd85cb"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Long","fieldName":"positionId","metadataId":"63c065c8ee3c45279124859afabd1d32"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["PhoneValue"],"fieldClassType":"String","fieldName":"phone","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["手机号码格式错误"],"edit":Set["手机号码格式错误"],"reg":Set["手机号码格式错误"]},"metadataId":"880351295c014a14bea218de136ce3c8"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["DateValue"],"fieldClassType":"String","fieldName":"birthday","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["生日格式不正确"],"edit":Set["生日格式不正确"]},"metadataId":"27c5d3a47fab43dd9d52e3630ce16648"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"tel","metadataId":"a15bb6b7da164524a1836671a80d3937"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"List","fieldName":"grantRoleIdList","groupValidationMessage":{"@type":"java.util.HashMap","grantRole":Set["授权角色不能为空"]},"metadataId":"fe903db5ce804bafbc326b8013578906"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"avatar","groupValidationMessage":{"@type":"java.util.HashMap","updateAvatar":Set["头像不能为空"]},"metadataId":"e0dc3fbf46fd457a826692f94ec65358"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["Email"],"fieldClassType":"String","fieldName":"email","groupValidationMessage":{"@type":"java.util.HashMap","updateInfo":Set["邮箱格式错误"],"reg":Set["邮箱格式错误"]},"metadataId":"9cac63530e2449b1a663387f7aa0c9d7"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"String","fieldName":"sex","groupValidationMessage":{"@type":"java.util.HashMap","updateInfo":Set["性别不能为空"]},"metadataId":"946893865f6a4ced8d6aa13cb70a59ca"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"orgId","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["用户所属机构不能为空"],"edit":Set["用户所属机构不能为空"]},"metadataId":"f21f34dcbfad4cbb81e9144032c7fddd"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"userId","groupValidationMessage":{"@type":"java.util.HashMap","resetPwd":Set["userId不能为空"],"edit":Set["userId不能为空"],"grantData":Set["userId不能为空"],"changeStatus":Set["userId不能为空"],"detail":Set["userId不能为空"],"grantRole":Set["userId不能为空"],"delete":Set["userId不能为空"]},"metadataId":"b01c105571814d47b0fc76176a6bcd5a"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"List","fieldName":"grantOrgIdList","groupValidationMessage":{"@type":"java.util.HashMap","grantData":Set["授权数据不能为空"]},"metadataId":"48125d3a36794a9aa086349edb9105b6"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"newPassword","groupValidationMessage":{"@type":"java.util.HashMap","updatePwd":Set["新密码不能为空"]},"metadataId":"84196531333b4b5ba7bcf34369cb3074"}]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"code","metadataId":"e425b0c78f564c3f91121ebb50542a0f"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"success","metadataId":"e8a21365c6334d2dbafadb913b1d68f5"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"message","metadataId":"701db3b8003145b79a62d89dd00322a0"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Object","fieldName":"data","metadataId":"a442a3e175c648d38118ef005bdf2f9d"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600750755842', N'guns', N'guns$sys_user$page', N'系统用户_查询', N'guns', N'SysUserController', N'page', N'SysUser', N'用户管理', N'172.27.128.1', N'N', N'/sysUser/page', N'GET', N'Y', N'Y', NULL, N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"List","fieldName":"grantRoleIdList","groupValidationMessage":{"@type":"java.util.HashMap","grantRole":Set["授权角色不能为空"]},"metadataId":"bdc97fb1614240d9bd09480bab4404fe"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["DateValue"],"fieldClassType":"String","fieldName":"birthday","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["生日格式不正确"],"edit":Set["生日格式不正确"]},"metadataId":"963c227121034af5b8eedac81b5e987d"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["TableUniqueValue","NotBlank"],"fieldClassType":"String","fieldName":"account","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["账号不能为空","账号存在重复"],"edit":Set["账号不能为空","账号存在重复"],"reg":Set["账号不能为空","账号存在重复"]},"metadataId":"61db9d55cb344c2d8d00d964a75061c2"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"nickName","metadataId":"bfed7342d714476293e688773bc049d2"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"List","fieldName":"grantOrgIdList","groupValidationMessage":{"@type":"java.util.HashMap","grantData":Set["授权数据不能为空"]},"metadataId":"890f67e0c7424cb291a1dc91378021f5"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Long","fieldName":"positionId","metadataId":"dfa848b1b1534aca8d71a27324ab6b11"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["PhoneValue"],"fieldClassType":"String","fieldName":"phone","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["手机号码格式错误"],"edit":Set["手机号码格式错误"],"reg":Set["手机号码格式错误"]},"metadataId":"589f6ec920874576a65f1f13b47d8d38"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"orgId","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["用户所属机构不能为空"],"edit":Set["用户所属机构不能为空"]},"metadataId":"37ed7e30d10f4e89ac51f1d4e1a00c7a"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"password","groupValidationMessage":{"@type":"java.util.HashMap","updatePwd":Set["原密码不能为空"],"reg":Set["原密码不能为空"]},"metadataId":"b33fd80560c34a5c87ec47308d1e8f90"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"avatar","groupValidationMessage":{"@type":"java.util.HashMap","updateAvatar":Set["头像不能为空"]},"metadataId":"4a5cd2b301534926811db93e0cd54f45"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"String","fieldName":"sex","groupValidationMessage":{"@type":"java.util.HashMap","updateInfo":Set["性别不能为空"]},"metadataId":"eb75a0d5f1f44834b538c965f9ad3bd8"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["Email"],"fieldClassType":"String","fieldName":"email","groupValidationMessage":{"@type":"java.util.HashMap","updateInfo":Set["邮箱格式错误"],"reg":Set["邮箱格式错误"]},"metadataId":"1d1914698dbb48cea1e315fbc61944ef"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"newPassword","groupValidationMessage":{"@type":"java.util.HashMap","updatePwd":Set["新密码不能为空"]},"metadataId":"fa5a66b9183b46e780703af5add3ad4d"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"realName","metadataId":"dbc3b7eb72224a8e8c584fa573b8c659"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"userId","groupValidationMessage":{"@type":"java.util.HashMap","resetPwd":Set["userId不能为空"],"edit":Set["userId不能为空"],"grantData":Set["userId不能为空"],"changeStatus":Set["userId不能为空"],"detail":Set["userId不能为空"],"grantRole":Set["userId不能为空"],"delete":Set["userId不能为空"]},"metadataId":"b832140d6f574077bded6bf5713bd62d"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["StatusValue","NotNull"],"fieldClassType":"Integer","fieldName":"statusFlag","groupValidationMessage":{"@type":"java.util.HashMap","updateStatus":Set["状态不能为空","状态不正确"]},"metadataId":"43c954b848cc47f7b8277f9bfe18396e"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"tel","metadataId":"8ad66b9a117540be93f026cb5e9b3f9e"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotEmpty"],"fieldClassType":"List","fieldName":"userIds","groupValidationMessage":{"@type":"java.util.HashMap","batchDelete":Set["用户id集合不能为空"]},"metadataId":"8a87cf8eafc7427b963a11723ec53ff6"}]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"code","metadataId":"2963fdc18cc647d5aa9302cbd506a589"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"message","metadataId":"abe7dfd8589f414899ed6dc7b121ba20"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Object","fieldName":"data","metadataId":"986235c67d0e429ca3b898ce9d9b626a"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"success","metadataId":"6fd69f8be9ac4da19daaf67adf9e01b7"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600750755843', N'guns', N'guns$sys_user$grant_data', N'系统用户_授权数据', N'guns', N'SysUserController', N'grantData', N'SysUser', N'用户管理', N'172.27.128.1', N'N', N'/sysUser/grantData', N'POST', N'Y', N'Y', N'Set["grantData"]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"newPassword","groupValidationMessage":{"@type":"java.util.HashMap","updatePwd":Set["新密码不能为空"]},"metadataId":"33719e8646b740f5b09bcd15766b7929"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["DateValue"],"fieldClassType":"String","fieldName":"birthday","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["生日格式不正确"],"edit":Set["生日格式不正确"]},"metadataId":"12b81ec9f3ec4ba0b61d31cbd610f41f"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"nickName","metadataId":"0dbba12f6b2e4609acb623afc6cdada6"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["PhoneValue"],"fieldClassType":"String","fieldName":"phone","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["手机号码格式错误"],"edit":Set["手机号码格式错误"],"reg":Set["手机号码格式错误"]},"metadataId":"2eb722ab546e4925904f4019355e354a"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"orgId","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["用户所属机构不能为空"],"edit":Set["用户所属机构不能为空"]},"metadataId":"250221bfe07f4516a69d8dd5be449c44"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["Email"],"fieldClassType":"String","fieldName":"email","groupValidationMessage":{"@type":"java.util.HashMap","updateInfo":Set["邮箱格式错误"],"reg":Set["邮箱格式错误"]},"metadataId":"92a26fc9f1304cabbfcc361c2f337126"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"tel","metadataId":"7e7f5de2844c49dd87a30f2e2e96f430"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"List","fieldName":"grantRoleIdList","groupValidationMessage":{"@type":"java.util.HashMap","grantRole":Set["授权角色不能为空"]},"metadataId":"a1e6e3adba3e4783b91990404895be4e"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"String","fieldName":"sex","groupValidationMessage":{"@type":"java.util.HashMap","updateInfo":Set["性别不能为空"]},"metadataId":"0712ffead0d943a6b1e8d9b96e870323"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"List","fieldName":"grantOrgIdList","groupValidationMessage":{"@type":"java.util.HashMap","grantData":Set["授权数据不能为空"]},"metadataId":"723e73603d26487bb6e23013526c1fe2"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Long","fieldName":"positionId","metadataId":"92e1817ed75747c384f6c2590faddefc"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"userId","groupValidationMessage":{"@type":"java.util.HashMap","resetPwd":Set["userId不能为空"],"edit":Set["userId不能为空"],"grantData":Set["userId不能为空"],"changeStatus":Set["userId不能为空"],"detail":Set["userId不能为空"],"grantRole":Set["userId不能为空"],"delete":Set["userId不能为空"]},"metadataId":"14e680be89114a2298c517a6616cca85"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["StatusValue","NotNull"],"fieldClassType":"Integer","fieldName":"statusFlag","groupValidationMessage":{"@type":"java.util.HashMap","updateStatus":Set["状态不能为空","状态不正确"]},"metadataId":"5f8d3b6067694806bfb4f265982899b6"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"password","groupValidationMessage":{"@type":"java.util.HashMap","updatePwd":Set["原密码不能为空"],"reg":Set["原密码不能为空"]},"metadataId":"6838ed0e0441476aa43f7fe5847dff4d"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotEmpty"],"fieldClassType":"List","fieldName":"userIds","groupValidationMessage":{"@type":"java.util.HashMap","batchDelete":Set["用户id集合不能为空"]},"metadataId":"e63944e26e3e47bf9440a75854953bc5"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["TableUniqueValue","NotBlank"],"fieldClassType":"String","fieldName":"account","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["账号不能为空","账号存在重复"],"edit":Set["账号不能为空","账号存在重复"],"reg":Set["账号不能为空","账号存在重复"]},"metadataId":"43c018385e3941d0ac902986c19c18ad"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"realName","metadataId":"bb1ee496cbe54efabaa3542b1ce5b871"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"avatar","groupValidationMessage":{"@type":"java.util.HashMap","updateAvatar":Set["头像不能为空"]},"metadataId":"750f6f18c6f348a28bbef299acaa4d93"}]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"code","metadataId":"e883286cb57f4d38b4b9c6a68019ea68"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"message","metadataId":"04072f84d59042128dad45fbf882dab2"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"success","metadataId":"73960fe0cbc142b6ac6e7050c0d2dae2"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Object","fieldName":"data","metadataId":"d004e1449ddf44f08c7657ec42fcc06d"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600750755844', N'guns', N'guns$sys_user$reset_pwd', N'系统用户_重置密码', N'guns', N'SysUserController', N'resetPwd', N'SysUser', N'用户管理', N'172.27.128.1', N'N', N'/sysUser/resetPwd', N'POST', N'Y', N'Y', N'Set["resetPwd"]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["TableUniqueValue","NotBlank"],"fieldClassType":"String","fieldName":"account","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["账号不能为空","账号存在重复"],"edit":Set["账号不能为空","账号存在重复"],"reg":Set["账号不能为空","账号存在重复"]},"metadataId":"871a8cd8845146b08007d32936dcfe92"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"List","fieldName":"grantRoleIdList","groupValidationMessage":{"@type":"java.util.HashMap","grantRole":Set["授权角色不能为空"]},"metadataId":"fb0e73794fcc4026b6a163513bcef7f9"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"password","groupValidationMessage":{"@type":"java.util.HashMap","updatePwd":Set["原密码不能为空"],"reg":Set["原密码不能为空"]},"metadataId":"6c5869ed0348490894af85ffb2f711bd"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["StatusValue","NotNull"],"fieldClassType":"Integer","fieldName":"statusFlag","groupValidationMessage":{"@type":"java.util.HashMap","updateStatus":Set["状态不能为空","状态不正确"]},"metadataId":"aa8ffec7f58449b092af29c4ca100b2f"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"userId","groupValidationMessage":{"@type":"java.util.HashMap","resetPwd":Set["userId不能为空"],"edit":Set["userId不能为空"],"grantData":Set["userId不能为空"],"changeStatus":Set["userId不能为空"],"detail":Set["userId不能为空"],"grantRole":Set["userId不能为空"],"delete":Set["userId不能为空"]},"metadataId":"aca529bee8df4b77bcf1c7cd055d6a8c"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"String","fieldName":"sex","groupValidationMessage":{"@type":"java.util.HashMap","updateInfo":Set["性别不能为空"]},"metadataId":"8287b2595a224dbc91e632d2b7f0646d"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["DateValue"],"fieldClassType":"String","fieldName":"birthday","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["生日格式不正确"],"edit":Set["生日格式不正确"]},"metadataId":"0b74db0028d04adbaaa7672acb0d8140"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotEmpty"],"fieldClassType":"List","fieldName":"userIds","groupValidationMessage":{"@type":"java.util.HashMap","batchDelete":Set["用户id集合不能为空"]},"metadataId":"531776ec0ef94226b1fc949516a73e2f"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"avatar","groupValidationMessage":{"@type":"java.util.HashMap","updateAvatar":Set["头像不能为空"]},"metadataId":"72c745d420344f8c85ca855ba41ee62a"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["Email"],"fieldClassType":"String","fieldName":"email","groupValidationMessage":{"@type":"java.util.HashMap","updateInfo":Set["邮箱格式错误"],"reg":Set["邮箱格式错误"]},"metadataId":"00e69eae95c5420db147d004856d84d5"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Long","fieldName":"positionId","metadataId":"8ab73529439c40ec835099d544baaf83"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"newPassword","groupValidationMessage":{"@type":"java.util.HashMap","updatePwd":Set["新密码不能为空"]},"metadataId":"fce3faac94f942cdbdc63ecde2cc70f9"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"orgId","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["用户所属机构不能为空"],"edit":Set["用户所属机构不能为空"]},"metadataId":"d5ef4bd9128347979fcf7ea894d581d8"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["PhoneValue"],"fieldClassType":"String","fieldName":"phone","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["手机号码格式错误"],"edit":Set["手机号码格式错误"],"reg":Set["手机号码格式错误"]},"metadataId":"a8afeb64add54025a5cbec9c88ac3f22"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"List","fieldName":"grantOrgIdList","groupValidationMessage":{"@type":"java.util.HashMap","grantData":Set["授权数据不能为空"]},"metadataId":"9fd3438c6aa24d5fb0749ff14bcfd115"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"tel","metadataId":"dc852c064ac14e2ba8f6fccff8a7bb85"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"realName","metadataId":"3cd8e64f02114cffad06aa96454e71ca"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"nickName","metadataId":"f38f1b3182034c07b5d5eccdc4f26556"}]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"success","metadataId":"10242b72c51a4560b89ca0706a96a885"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Object","fieldName":"data","metadataId":"2f611e06645f45b39d9dde64733732ec"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"code","metadataId":"ea58b0b70d4f4d0a87e505cb59793fef"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"message","metadataId":"a034bec596ad48d5bcf9910d76be6bf8"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600759144449', N'guns', N'guns$sys_user$batch_delete', N'系统用户_批量删除系统用户', N'guns', N'SysUserController', N'batchDelete', N'SysUser', N'用户管理', N'172.27.128.1', N'N', N'/sysUser/batchDelete', N'POST', N'Y', N'Y', N'Set["batchDelete"]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"tel","metadataId":"daee374fca54408db33d0af4c3956be0"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Long","fieldName":"positionId","metadataId":"b05dbc3a03bb4d3f8fdb8ee88761e0cf"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["PhoneValue"],"fieldClassType":"String","fieldName":"phone","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["手机号码格式错误"],"edit":Set["手机号码格式错误"],"reg":Set["手机号码格式错误"]},"metadataId":"e5c44dbf470740edbf1d49129d8bf4de"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotEmpty"],"fieldClassType":"List","fieldName":"userIds","groupValidationMessage":{"@type":"java.util.HashMap","batchDelete":Set["用户id集合不能为空"]},"metadataId":"6e8cb77514b743438f1deec166db077d"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["TableUniqueValue","NotBlank"],"fieldClassType":"String","fieldName":"account","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["账号不能为空","账号存在重复"],"edit":Set["账号不能为空","账号存在重复"],"reg":Set["账号不能为空","账号存在重复"]},"metadataId":"58e0e0fca53e40b59a99fd0ab9f0c0c1"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["DateValue"],"fieldClassType":"String","fieldName":"birthday","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["生日格式不正确"],"edit":Set["生日格式不正确"]},"metadataId":"33c5a2b721a94dfdaf07af0b1ed23d74"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"orgId","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["用户所属机构不能为空"],"edit":Set["用户所属机构不能为空"]},"metadataId":"5ec32549553d4adb94b0867cf6587c50"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"realName","metadataId":"84ec982b8bd744d7958c390a52d2788f"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["Email"],"fieldClassType":"String","fieldName":"email","groupValidationMessage":{"@type":"java.util.HashMap","updateInfo":Set["邮箱格式错误"],"reg":Set["邮箱格式错误"]},"metadataId":"a37e86ff87ca435493f08a544b094cb7"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["StatusValue","NotNull"],"fieldClassType":"Integer","fieldName":"statusFlag","groupValidationMessage":{"@type":"java.util.HashMap","updateStatus":Set["状态不能为空","状态不正确"]},"metadataId":"9c968684dac64468b769e8aabd5d1237"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"newPassword","groupValidationMessage":{"@type":"java.util.HashMap","updatePwd":Set["新密码不能为空"]},"metadataId":"0a1d3aa110cb45808822e9d0fda7e3da"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"List","fieldName":"grantRoleIdList","groupValidationMessage":{"@type":"java.util.HashMap","grantRole":Set["授权角色不能为空"]},"metadataId":"ea625fb5d4cb451f9df88525aa57d93f"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"avatar","groupValidationMessage":{"@type":"java.util.HashMap","updateAvatar":Set["头像不能为空"]},"metadataId":"ed81f9dfa7124cfb9f0e6aaba9c318fb"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"userId","groupValidationMessage":{"@type":"java.util.HashMap","resetPwd":Set["userId不能为空"],"edit":Set["userId不能为空"],"grantData":Set["userId不能为空"],"changeStatus":Set["userId不能为空"],"detail":Set["userId不能为空"],"grantRole":Set["userId不能为空"],"delete":Set["userId不能为空"]},"metadataId":"c6c1db25d15443b4bdb79161d4983569"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"password","groupValidationMessage":{"@type":"java.util.HashMap","updatePwd":Set["原密码不能为空"],"reg":Set["原密码不能为空"]},"metadataId":"13ffaaad99764bef924809172829b5cb"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"nickName","metadataId":"aceb3d029e984d27a607818bb2cee41e"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"String","fieldName":"sex","groupValidationMessage":{"@type":"java.util.HashMap","updateInfo":Set["性别不能为空"]},"metadataId":"1be0b695614f4ed2b32b8f61a184a47b"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"List","fieldName":"grantOrgIdList","groupValidationMessage":{"@type":"java.util.HashMap","grantData":Set["授权数据不能为空"]},"metadataId":"1878fbeed7284ec1a01622594c2e6af6"}]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"code","metadataId":"2a551171432045a4b6a7dc8ba648455f"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Object","fieldName":"data","metadataId":"b7d7038671074f3c8a2ddbd1cd9bed9b"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"message","metadataId":"86ed43a938bd4e5fb59e55a8ad74997b"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"success","metadataId":"e40a9469556f4cfbaf3fbee6d31ad71b"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600759144450', N'guns', N'guns$sys_user$current_user_info', N'获取当前登录用户的信息', N'guns', N'SysUserController', N'currentUserInfo', N'SysUser', N'用户管理', N'172.27.128.1', N'N', N'/sysUser/currentUserInfo', N'GET', N'Y', N'N', NULL, N'[]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Object","fieldName":"data","metadataId":"07bda53417804bc292a122fc81732e59"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"code","metadataId":"3129fd18fa2c481495fcb56994f8a48d"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"success","metadataId":"805a9a657b3041aa8096b8c7669e571e"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"message","metadataId":"a9af6cb39d7d414ebb2109caf8c00291"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600759144451', N'guns', N'guns$sys_user$get_user_tree', N'获取用户选择树数据（用在系统通知，选择发送人的时候）', N'guns', N'SysUserController', N'getUserTree', N'SysUser', N'用户管理', N'172.27.128.1', N'N', N'/sysUser/getUserSelectTree', N'GET', N'Y', N'Y', NULL, N'[]', N'[]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600759144452', N'guns', N'guns$sys_user$export', N'系统用户_导出', N'guns', N'SysUserController', N'export', N'SysUser', N'用户管理', N'172.27.128.1', N'N', N'/sysUser/export', N'GET', N'Y', N'Y', NULL, N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"int","fieldName":"SC_USE_PROXY","metadataId":"5f95ef53f8034ebb97ca3af61185af1d"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"int","fieldName":"SC_REQUESTED_RANGE_NOT_SATISFIABLE","metadataId":"d20f448ce86f4e279c1f280b21b7fad1"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"int","fieldName":"SC_INTERNAL_SERVER_ERROR","metadataId":"a3cd09d24ca347f686c29112a72cdc38"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"int","fieldName":"SC_PAYMENT_REQUIRED","metadataId":"a348c2ae41f74b94a826f783c1f1b842"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"int","fieldName":"SC_CREATED","metadataId":"4815d81340ca4dc8b66941a9f6b26d09"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"int","fieldName":"SC_REQUEST_URI_TOO_LONG","metadataId":"ee26363e06fe472893327a082ac2a749"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"int","fieldName":"SC_BAD_GATEWAY","metadataId":"203a04dc5da04561aada0ca353a0b976"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"int","fieldName":"SC_METHOD_NOT_ALLOWED","metadataId":"30b1d276b1ad4bd897790e2afb19e863"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"int","fieldName":"SC_UNSUPPORTED_MEDIA_TYPE","metadataId":"cf2f41df6bbd470eb8fc4d47bfad87b0"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"int","fieldName":"SC_MOVED_PERMANENTLY","metadataId":"8aadee477aa04207a3e17fb05614292f"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"int","fieldName":"SC_FOUND","metadataId":"992b174191834d76b05bd9b1c05f48ed"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"int","fieldName":"SC_NOT_MODIFIED","metadataId":"9343da73a035468fbf322d6a2a411883"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"int","fieldName":"SC_OK","metadataId":"4a3010f2ce6e4b35be67695765fe37b6"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"int","fieldName":"SC_GONE","metadataId":"933682c53dc9453082168b80545d7589"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"int","fieldName":"SC_EXPECTATION_FAILED","metadataId":"b6f380476ee843abbe036b7b9c724799"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"int","fieldName":"SC_MOVED_TEMPORARILY","metadataId":"8fbc4483c57d40ed8ffee80363e0d582"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"int","fieldName":"SC_REQUEST_ENTITY_TOO_LARGE","metadataId":"d50b045d6bb04130923051bda11434eb"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"int","fieldName":"SC_SERVICE_UNAVAILABLE","metadataId":"24ebc21457f84fedba37b15621228a1c"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"int","fieldName":"SC_GATEWAY_TIMEOUT","metadataId":"6c44833a06194d3a94617b25dab2f3e5"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"int","fieldName":"SC_HTTP_VERSION_NOT_SUPPORTED","metadataId":"1efc89c80f714f969333335336f24c33"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"int","fieldName":"SC_CONTINUE","metadataId":"34c27470cb064b888d117b11594a3f4d"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"int","fieldName":"SC_UNAUTHORIZED","metadataId":"baff0da3d6ff413abbd6ea3be9b6619b"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"int","fieldName":"SC_FORBIDDEN","metadataId":"d5484c90abbf4b7ba3ed3fa3c2966131"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"int","fieldName":"SC_PRECONDITION_FAILED","metadataId":"3068c6422f404f5d9fdf85408e17dc64"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"int","fieldName":"SC_NON_AUTHORITATIVE_INFORMATION","metadataId":"daca6e6cbe8d404e8758b170f215eaa8"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"int","fieldName":"SC_TEMPORARY_REDIRECT","metadataId":"19681a34ce2d43b49eb0e5c44daab04d"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"int","fieldName":"SC_NO_CONTENT","metadataId":"9a2a9dc207a34e2e84a9763017844594"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"int","fieldName":"SC_PARTIAL_CONTENT","metadataId":"0fc562f88fbc45d4ad1eded56297af3c"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"int","fieldName":"SC_MULTIPLE_CHOICES","metadataId":"165071ebef3a4725a092b3c13be3e411"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"int","fieldName":"SC_NOT_ACCEPTABLE","metadataId":"fbfc6a47d30c47d7b2a1ce11f2ae3491"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"int","fieldName":"SC_PROXY_AUTHENTICATION_REQUIRED","metadataId":"ea0a2ed6e0fc4411bae344a3ebc5d57e"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"int","fieldName":"SC_NOT_IMPLEMENTED","metadataId":"bd32c3b3e3554d13aba5eb4d6015b6fe"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"int","fieldName":"SC_CONFLICT","metadataId":"b91df1b0373a4f12a366e383f6c475a1"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"int","fieldName":"SC_BAD_REQUEST","metadataId":"de25933728fd4417a7cf3d9469c80c55"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"int","fieldName":"SC_REQUEST_TIMEOUT","metadataId":"dbb09856605344149bd120b2eb0901cd"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"int","fieldName":"SC_LENGTH_REQUIRED","metadataId":"c5684fe730e749839df64c4eb1601d21"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"int","fieldName":"SC_ACCEPTED","metadataId":"e49235fabe864562a76b313d7493f890"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"int","fieldName":"SC_SWITCHING_PROTOCOLS","metadataId":"711ffe67ab6e4b4991312c4dd4a89023"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"int","fieldName":"SC_SEE_OTHER","metadataId":"5b70e1300f97408ca000f26b6e6df855"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"int","fieldName":"SC_NOT_FOUND","metadataId":"c5ca970337a647988d8513fe31443e3a"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"int","fieldName":"SC_RESET_CONTENT","metadataId":"f3c5379704ae4912b25ecbd4e2f84074"}]', N'[]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600767533057', N'guns', N'guns$sys_user$detail', N'系统用户_查看', N'guns', N'SysUserController', N'detail', N'SysUser', N'用户管理', N'172.27.128.1', N'N', N'/sysUser/detail', N'GET', N'Y', N'Y', N'Set["detail"]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"userId","groupValidationMessage":{"@type":"java.util.HashMap","resetPwd":Set["userId不能为空"],"edit":Set["userId不能为空"],"grantData":Set["userId不能为空"],"changeStatus":Set["userId不能为空"],"detail":Set["userId不能为空"],"grantRole":Set["userId不能为空"],"delete":Set["userId不能为空"]},"metadataId":"0ba0ba481cb44799844dc684fcc758af"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"realName","metadataId":"e8ce1b19c7af438aa7f447689277bbbb"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"tel","metadataId":"c8e8be6cedb64e3ea26cf171aae2d71c"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"nickName","metadataId":"38062bdc797f4a77bb5f91086c6a23c0"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"String","fieldName":"sex","groupValidationMessage":{"@type":"java.util.HashMap","updateInfo":Set["性别不能为空"]},"metadataId":"053036aaf8fc4f5fa24028418eb9bb4f"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"orgId","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["用户所属机构不能为空"],"edit":Set["用户所属机构不能为空"]},"metadataId":"9d36fb5a3b464800b154635abc849e64"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"avatar","groupValidationMessage":{"@type":"java.util.HashMap","updateAvatar":Set["头像不能为空"]},"metadataId":"acc71a4107314db69795102a7b03b0a8"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"newPassword","groupValidationMessage":{"@type":"java.util.HashMap","updatePwd":Set["新密码不能为空"]},"metadataId":"b000cc637af946fda83d4dc5d83f894a"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"List","fieldName":"grantOrgIdList","groupValidationMessage":{"@type":"java.util.HashMap","grantData":Set["授权数据不能为空"]},"metadataId":"cf85dcad07774121ab33f30fa0f3e093"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["TableUniqueValue","NotBlank"],"fieldClassType":"String","fieldName":"account","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["账号不能为空","账号存在重复"],"edit":Set["账号不能为空","账号存在重复"],"reg":Set["账号不能为空","账号存在重复"]},"metadataId":"3b6d810e48f74b06adc31e04d6d6ebfa"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Long","fieldName":"positionId","metadataId":"64a2401c7d874c72a4e334a7fc0b4371"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotEmpty"],"fieldClassType":"List","fieldName":"userIds","groupValidationMessage":{"@type":"java.util.HashMap","batchDelete":Set["用户id集合不能为空"]},"metadataId":"58e9c4d8d5224f078042e49d1c40ddf8"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["DateValue"],"fieldClassType":"String","fieldName":"birthday","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["生日格式不正确"],"edit":Set["生日格式不正确"]},"metadataId":"3e4798dd851a49a3923bacbda2cfe833"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"List","fieldName":"grantRoleIdList","groupValidationMessage":{"@type":"java.util.HashMap","grantRole":Set["授权角色不能为空"]},"metadataId":"2a3fc3f855d24aebac6f3efd64a15736"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["PhoneValue"],"fieldClassType":"String","fieldName":"phone","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["手机号码格式错误"],"edit":Set["手机号码格式错误"],"reg":Set["手机号码格式错误"]},"metadataId":"606449affa2a45aa8c1360df3aa8e033"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"password","groupValidationMessage":{"@type":"java.util.HashMap","updatePwd":Set["原密码不能为空"],"reg":Set["原密码不能为空"]},"metadataId":"ab5615d3719241108dc9971e700ce8bd"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["Email"],"fieldClassType":"String","fieldName":"email","groupValidationMessage":{"@type":"java.util.HashMap","updateInfo":Set["邮箱格式错误"],"reg":Set["邮箱格式错误"]},"metadataId":"ca0e106e6a444b4e910917e4a3aa2149"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["StatusValue","NotNull"],"fieldClassType":"Integer","fieldName":"statusFlag","groupValidationMessage":{"@type":"java.util.HashMap","updateStatus":Set["状态不能为空","状态不正确"]},"metadataId":"3e557292defd4f61bb3555b352c86e55"}]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"success","metadataId":"803ef08ed2c44fa68d38dcb7fa4ed32d"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Object","fieldName":"data","metadataId":"27f2c98e05104db08160e081d8f10ba1"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"message","metadataId":"d55440f3de574f61af452dacf141c851"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"code","metadataId":"41b05b2e0aec4021a0c67b9ddd9ac3f0"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600767533058', N'guns', N'guns$sys_user$delete', N'系统用户_删除', N'guns', N'SysUserController', N'delete', N'SysUser', N'用户管理', N'172.27.128.1', N'N', N'/sysUser/delete', N'POST', N'Y', N'Y', N'Set["delete"]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"tel","metadataId":"8ac492a21ed54e02810912d76e0291f6"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["Email"],"fieldClassType":"String","fieldName":"email","groupValidationMessage":{"@type":"java.util.HashMap","updateInfo":Set["邮箱格式错误"],"reg":Set["邮箱格式错误"]},"metadataId":"96d607b4e51743ed9288d56ae6965282"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"realName","metadataId":"ea0e634cbcf64a4e9a30fd876f9b4b12"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"password","groupValidationMessage":{"@type":"java.util.HashMap","updatePwd":Set["原密码不能为空"],"reg":Set["原密码不能为空"]},"metadataId":"97292f6d2cb0404396f470d03b757aef"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"nickName","metadataId":"ea244780d84e423c959e0586351856d9"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"String","fieldName":"sex","groupValidationMessage":{"@type":"java.util.HashMap","updateInfo":Set["性别不能为空"]},"metadataId":"ca747a4a0e98422bb8dd1699787fa267"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"avatar","groupValidationMessage":{"@type":"java.util.HashMap","updateAvatar":Set["头像不能为空"]},"metadataId":"c674126a8f704f22a84fa298d17ea989"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"userId","groupValidationMessage":{"@type":"java.util.HashMap","resetPwd":Set["userId不能为空"],"edit":Set["userId不能为空"],"grantData":Set["userId不能为空"],"changeStatus":Set["userId不能为空"],"detail":Set["userId不能为空"],"grantRole":Set["userId不能为空"],"delete":Set["userId不能为空"]},"metadataId":"d5a8ebc110ad4dbe8c63cc11d6b2403d"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"List","fieldName":"grantOrgIdList","groupValidationMessage":{"@type":"java.util.HashMap","grantData":Set["授权数据不能为空"]},"metadataId":"9211dca80e2a430cacd19e52168de3b4"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Long","fieldName":"positionId","metadataId":"33d0c447faac47f3b9c79e6d94736be4"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"List","fieldName":"grantRoleIdList","groupValidationMessage":{"@type":"java.util.HashMap","grantRole":Set["授权角色不能为空"]},"metadataId":"4c18d4ec07dc4dbbaccef9e7f9e40661"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["StatusValue","NotNull"],"fieldClassType":"Integer","fieldName":"statusFlag","groupValidationMessage":{"@type":"java.util.HashMap","updateStatus":Set["状态不能为空","状态不正确"]},"metadataId":"5c20296e0e1344fa80383ad4560d1d83"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["PhoneValue"],"fieldClassType":"String","fieldName":"phone","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["手机号码格式错误"],"edit":Set["手机号码格式错误"],"reg":Set["手机号码格式错误"]},"metadataId":"ffd9bbe0fd5c4a5983f0c270e87cff00"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotEmpty"],"fieldClassType":"List","fieldName":"userIds","groupValidationMessage":{"@type":"java.util.HashMap","batchDelete":Set["用户id集合不能为空"]},"metadataId":"4347b779a54c4cfb96788161c3f7847a"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["DateValue"],"fieldClassType":"String","fieldName":"birthday","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["生日格式不正确"],"edit":Set["生日格式不正确"]},"metadataId":"54e140f13aa449f9b7b6fa6813194283"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"orgId","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["用户所属机构不能为空"],"edit":Set["用户所属机构不能为空"]},"metadataId":"b30bb356900046c89ea01a4dcdc1a17f"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["TableUniqueValue","NotBlank"],"fieldClassType":"String","fieldName":"account","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["账号不能为空","账号存在重复"],"edit":Set["账号不能为空","账号存在重复"],"reg":Set["账号不能为空","账号存在重复"]},"metadataId":"fa5b2af8ac2743cd8fc44c36701f7127"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"newPassword","groupValidationMessage":{"@type":"java.util.HashMap","updatePwd":Set["新密码不能为空"]},"metadataId":"505eb506cd694ec2b3d1a4ed796c3455"}]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"message","metadataId":"466c2a4ef4694b1cbd8b22ce4d7a8aa1"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"success","metadataId":"d9c5a82bd2184f3197e57ee0bfeee5e9"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Object","fieldName":"data","metadataId":"6f91e18a70d64170973ddf522e565b36"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"code","metadataId":"877a79f98f174dd493aaeeb6a7585f3e"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600771727361', N'guns', N'guns$sys_user$own_role', N'系统用户_获取用户的角色列表', N'guns', N'SysUserController', N'ownRole', N'SysUser', N'用户管理', N'172.27.128.1', N'N', N'/sysUser/getUserRoles', N'GET', N'Y', N'Y', N'Set["detail"]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"avatar","groupValidationMessage":{"@type":"java.util.HashMap","updateAvatar":Set["头像不能为空"]},"metadataId":"e96ce07773dd43a480df3f9e42495a1b"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"String","fieldName":"sex","groupValidationMessage":{"@type":"java.util.HashMap","updateInfo":Set["性别不能为空"]},"metadataId":"bb765b5bfa2543b8b88d8f82c62a2c0d"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["StatusValue","NotNull"],"fieldClassType":"Integer","fieldName":"statusFlag","groupValidationMessage":{"@type":"java.util.HashMap","updateStatus":Set["状态不能为空","状态不正确"]},"metadataId":"46edb336ed6d496fb31f2eece0586b51"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotEmpty"],"fieldClassType":"List","fieldName":"userIds","groupValidationMessage":{"@type":"java.util.HashMap","batchDelete":Set["用户id集合不能为空"]},"metadataId":"da0b655216dd448fbac76130c8be4d59"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"realName","metadataId":"7ad26b7f2b3b4939bbdc78f892c659e0"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["PhoneValue"],"fieldClassType":"String","fieldName":"phone","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["手机号码格式错误"],"edit":Set["手机号码格式错误"],"reg":Set["手机号码格式错误"]},"metadataId":"670ae92229cd4ca8b3be9b27dd8dc0a0"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Long","fieldName":"positionId","metadataId":"072a179d1b394f41b6aff06e77e2e104"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"List","fieldName":"grantRoleIdList","groupValidationMessage":{"@type":"java.util.HashMap","grantRole":Set["授权角色不能为空"]},"metadataId":"66fb4501ac5c4814bc89c2bd7d4298db"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["TableUniqueValue","NotBlank"],"fieldClassType":"String","fieldName":"account","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["账号不能为空","账号存在重复"],"edit":Set["账号不能为空","账号存在重复"],"reg":Set["账号不能为空","账号存在重复"]},"metadataId":"d647140757de4deb80be7b7f3308b638"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"orgId","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["用户所属机构不能为空"],"edit":Set["用户所属机构不能为空"]},"metadataId":"ddfb45f4ecfd44e5918d895227362030"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"newPassword","groupValidationMessage":{"@type":"java.util.HashMap","updatePwd":Set["新密码不能为空"]},"metadataId":"ab2aacf513854504bcdb0008934bd10c"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["DateValue"],"fieldClassType":"String","fieldName":"birthday","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["生日格式不正确"],"edit":Set["生日格式不正确"]},"metadataId":"357bc2c5f2564c899e213a1e59f209a8"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"nickName","metadataId":"b1bccef1e0b747d69dbf027db8ee58c9"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"List","fieldName":"grantOrgIdList","groupValidationMessage":{"@type":"java.util.HashMap","grantData":Set["授权数据不能为空"]},"metadataId":"d4ab38a6e563450484523e69888c01de"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"password","groupValidationMessage":{"@type":"java.util.HashMap","updatePwd":Set["原密码不能为空"],"reg":Set["原密码不能为空"]},"metadataId":"8a51b2cc38f345618c4251eb2aa6e0d4"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["Email"],"fieldClassType":"String","fieldName":"email","groupValidationMessage":{"@type":"java.util.HashMap","updateInfo":Set["邮箱格式错误"],"reg":Set["邮箱格式错误"]},"metadataId":"50bd4454ddad4221a71845afbc026397"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"tel","metadataId":"7984c379c59149d3bfe2393e81a2ed14"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"userId","groupValidationMessage":{"@type":"java.util.HashMap","resetPwd":Set["userId不能为空"],"edit":Set["userId不能为空"],"grantData":Set["userId不能为空"],"changeStatus":Set["userId不能为空"],"detail":Set["userId不能为空"],"grantRole":Set["userId不能为空"],"delete":Set["userId不能为空"]},"metadataId":"fd8452b1a0a84e6b8d62ae9c1b970235"}]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"code","metadataId":"800a880b5686446aac5f9b0a1534857f"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"message","metadataId":"ffcac1dabe674279ab517363538e05b6"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"success","metadataId":"273e759b3b1b41cd8dcc668d9eaebf8f"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Object","fieldName":"data","metadataId":"cb59545720c44786a6c13083be8156e6"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600771727362', N'guns', N'guns$sys_user$register', N'系统用户_注册', N'guns', N'SysUserController', N'register', N'SysUser', N'用户管理', N'172.27.128.1', N'N', N'/sysUser/register', N'POST', N'N', N'N', N'Set["reg"]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"List","fieldName":"grantRoleIdList","groupValidationMessage":{"@type":"java.util.HashMap","grantRole":Set["授权角色不能为空"]},"metadataId":"1b0d04c087ae4331b8b56d251e9f731c"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["PhoneValue"],"fieldClassType":"String","fieldName":"phone","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["手机号码格式错误"],"edit":Set["手机号码格式错误"],"reg":Set["手机号码格式错误"]},"metadataId":"59ba3fda59c24f8192edc5f3b5944b05"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Long","fieldName":"positionId","metadataId":"fc9ce5e673734bc69540c0511048b0e7"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["Email"],"fieldClassType":"String","fieldName":"email","groupValidationMessage":{"@type":"java.util.HashMap","updateInfo":Set["邮箱格式错误"],"reg":Set["邮箱格式错误"]},"metadataId":"103e0900b9514ff9ab51b42b48a3b1c7"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"orgId","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["用户所属机构不能为空"],"edit":Set["用户所属机构不能为空"]},"metadataId":"d8e5c9be413240c1998ab42c150669b4"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"String","fieldName":"sex","groupValidationMessage":{"@type":"java.util.HashMap","updateInfo":Set["性别不能为空"]},"metadataId":"d0913e8b19044535bfeaac4452e58a17"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"password","groupValidationMessage":{"@type":"java.util.HashMap","updatePwd":Set["原密码不能为空"],"reg":Set["原密码不能为空"]},"metadataId":"ac7c91e519744fc08e73c8904aeda134"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"avatar","groupValidationMessage":{"@type":"java.util.HashMap","updateAvatar":Set["头像不能为空"]},"metadataId":"fd87f3575b354b19a0a023b36b578a89"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"tel","metadataId":"3ef708321e7448b8899ba56bbcdeca9e"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotEmpty"],"fieldClassType":"List","fieldName":"userIds","groupValidationMessage":{"@type":"java.util.HashMap","batchDelete":Set["用户id集合不能为空"]},"metadataId":"88f44031ad974068aa42249068a82f39"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"newPassword","groupValidationMessage":{"@type":"java.util.HashMap","updatePwd":Set["新密码不能为空"]},"metadataId":"9ae5a82f1bb44716a80a42735e9c8f3a"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"realName","metadataId":"0dc98e0144f44a27a714280667ef34ee"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["StatusValue","NotNull"],"fieldClassType":"Integer","fieldName":"statusFlag","groupValidationMessage":{"@type":"java.util.HashMap","updateStatus":Set["状态不能为空","状态不正确"]},"metadataId":"76d1e377bcc34e38aec41acdede5e66e"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["DateValue"],"fieldClassType":"String","fieldName":"birthday","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["生日格式不正确"],"edit":Set["生日格式不正确"]},"metadataId":"cd278ce635ef4296a3389e85fa9d1f16"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"nickName","metadataId":"040b97bf09bf46f7b492ccf2e58e3c39"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"userId","groupValidationMessage":{"@type":"java.util.HashMap","resetPwd":Set["userId不能为空"],"edit":Set["userId不能为空"],"grantData":Set["userId不能为空"],"changeStatus":Set["userId不能为空"],"detail":Set["userId不能为空"],"grantRole":Set["userId不能为空"],"delete":Set["userId不能为空"]},"metadataId":"fade6796c56443dbbec7e2e42dc575c8"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["TableUniqueValue","NotBlank"],"fieldClassType":"String","fieldName":"account","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["账号不能为空","账号存在重复"],"edit":Set["账号不能为空","账号存在重复"],"reg":Set["账号不能为空","账号存在重复"]},"metadataId":"20212ce2e0e946cd850782fd5931013c"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"List","fieldName":"grantOrgIdList","groupValidationMessage":{"@type":"java.util.HashMap","grantData":Set["授权数据不能为空"]},"metadataId":"e790fbb885fb4656bc39416a9139b3fe"}]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"success","metadataId":"b59a8db08043474a9747724f56624d0b"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"code","metadataId":"29df89b1787c4efdb0548dd562f09b8d"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Object","fieldName":"data","metadataId":"796b4597a496413b82fad4dbec44feb3"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"message","metadataId":"8c3fe7be3c8242ba9c8b46762c129f6c"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600771727363', N'guns', N'guns$sys_config$delete', N'删除系统参数配置', N'guns', N'SysConfigController', N'delete', N'SysConfig', N'参数配置控制器', N'172.27.128.1', N'N', N'/sysConfig/delete', N'POST', N'Y', N'Y', N'Set["delete"]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"groupCode","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["量所属分类的编码不能为空"],"edit":Set["量所属分类的编码不能为空"]},"metadataId":"cb833645ce47480f8bd7d74539e0cfd6"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"configId","groupValidationMessage":{"@type":"java.util.HashMap","edit":Set["configId不能为空"],"detail":Set["configId不能为空"],"delete":Set["configId不能为空"]},"metadataId":"1400fdf4272f40b78f4d0219d076121f"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Integer","fieldName":"statusFlag","metadataId":"22e239b9c4fb4a2bb138fab4d841bbcd"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"configName","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["名称不能为空"],"edit":Set["名称不能为空"]},"metadataId":"68e22d537430407a9a18b36a7c3106c1"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"configValue","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["配置值不能为空"],"edit":Set["配置值不能为空"]},"metadataId":"773c441ff4ac48bf848ee8f6e08d1936"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank","FlagValue"],"fieldClassType":"String","fieldName":"sysFlag","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["是否是系统参数不能为空","是否是系统参数格式错误，正确格式应该Y或者N"],"edit":Set["是否是系统参数不能为空","是否是系统参数格式错误，正确格式应该Y或者N"]},"metadataId":"4515c274031145ae93c654de7e4f241a"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"configCode","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["编码不能为空"],"edit":Set["编码不能为空"]},"metadataId":"061ab439ffd14859b9b7120df43a0808"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"remark","metadataId":"6138137d206046cba0f91225d5e0e4b9"}]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"code","metadataId":"17d9681331eb4bcaaf77137acc90471c"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Object","fieldName":"data","metadataId":"266f17cdf081431d9bc33150ebd6da0c"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"success","metadataId":"e0c57b2532e943dbadcbd539f57c9466"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"message","metadataId":"9fbcd29d44954b67b57f641c0d908979"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600775921665', N'guns', N'guns$sys_config$edit', N'编辑系统参数配置', N'guns', N'SysConfigController', N'edit', N'SysConfig', N'参数配置控制器', N'172.27.128.1', N'N', N'/sysConfig/edit', N'POST', N'Y', N'Y', N'Set["edit"]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank","FlagValue"],"fieldClassType":"String","fieldName":"sysFlag","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["是否是系统参数不能为空","是否是系统参数格式错误，正确格式应该Y或者N"],"edit":Set["是否是系统参数不能为空","是否是系统参数格式错误，正确格式应该Y或者N"]},"metadataId":"300e4736a6274fc29260de0690b8baf5"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"configId","groupValidationMessage":{"@type":"java.util.HashMap","edit":Set["configId不能为空"],"detail":Set["configId不能为空"],"delete":Set["configId不能为空"]},"metadataId":"ddfdd74dc2974dbba05ade71ca93b9bf"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"configCode","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["编码不能为空"],"edit":Set["编码不能为空"]},"metadataId":"5c24234e9b3f44e398e1c5941686e8ad"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"remark","metadataId":"04f3120ef76f465abf0c28a0a7625e0d"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"groupCode","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["量所属分类的编码不能为空"],"edit":Set["量所属分类的编码不能为空"]},"metadataId":"d664f227e8a349bdab489d2963190643"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"configValue","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["配置值不能为空"],"edit":Set["配置值不能为空"]},"metadataId":"bbba3b1a01ac432e9ca7bc80fbc4c685"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"configName","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["名称不能为空"],"edit":Set["名称不能为空"]},"metadataId":"e6533cbc1b0944269f95f7ca4f56fee4"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Integer","fieldName":"statusFlag","metadataId":"5e41870bd134444b8f99df90b08e8590"}]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"success","metadataId":"728bccba9a764c21805a31540c6180b2"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Object","fieldName":"data","metadataId":"f252070ea21545be9ddcb5b24737009d"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"code","metadataId":"36dded63d85e4d00ad8f741a9636b32d"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"message","metadataId":"6d3f41c8309040289ed46712d1753c5c"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600775921666', N'guns', N'guns$sys_config$page', N'分页查询配置列表', N'guns', N'SysConfigController', N'page', N'SysConfig', N'参数配置控制器', N'172.27.128.1', N'N', N'/sysConfig/page', N'GET', N'Y', N'Y', NULL, N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"configId","groupValidationMessage":{"@type":"java.util.HashMap","edit":Set["configId不能为空"],"detail":Set["configId不能为空"],"delete":Set["configId不能为空"]},"metadataId":"84e730a5f1e743e3ab7ada0bd8dd2e19"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank","FlagValue"],"fieldClassType":"String","fieldName":"sysFlag","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["是否是系统参数不能为空","是否是系统参数格式错误，正确格式应该Y或者N"],"edit":Set["是否是系统参数不能为空","是否是系统参数格式错误，正确格式应该Y或者N"]},"metadataId":"e938dfbec50c4c088b5f8a5426141439"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"groupCode","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["量所属分类的编码不能为空"],"edit":Set["量所属分类的编码不能为空"]},"metadataId":"9416f66139534dfb9a7ee0671ccc3b90"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"configName","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["名称不能为空"],"edit":Set["名称不能为空"]},"metadataId":"77ba2fe0848748f7810f33b6f9f1a10d"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"configValue","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["配置值不能为空"],"edit":Set["配置值不能为空"]},"metadataId":"fe33029cecbb4aaa9a7d5cf8c05b7c78"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"remark","metadataId":"4703b1ea35e14d849b87b25116aecc24"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Integer","fieldName":"statusFlag","metadataId":"c07a57f27502425e8caa23a345eeb3fd"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"configCode","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["编码不能为空"],"edit":Set["编码不能为空"]},"metadataId":"5bdf86e6f55246e29624d1c69df4a2d3"}]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"code","metadataId":"f2402a09e6f8486f8d38d64f6bbd5e55"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"success","metadataId":"54791a0e17b04f99847b0623c3366dd3"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"message","metadataId":"239ce97010e1408fac570adfde165fd3"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Object","fieldName":"data","metadataId":"8c84d0c9880845d0aae85e2bd6a62e5a"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600780115969', N'guns', N'guns$sys_config$detail', N'查看系统参数配置', N'guns', N'SysConfigController', N'detail', N'SysConfig', N'参数配置控制器', N'172.27.128.1', N'N', N'/sysConfig/detail', N'GET', N'Y', N'Y', N'Set["detail"]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"configName","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["名称不能为空"],"edit":Set["名称不能为空"]},"metadataId":"6ccf8aa8f45a4c9f8118d2a958eb157a"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"configCode","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["编码不能为空"],"edit":Set["编码不能为空"]},"metadataId":"c15cb189b97c4d4caf938e7ec569446c"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"groupCode","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["量所属分类的编码不能为空"],"edit":Set["量所属分类的编码不能为空"]},"metadataId":"e45a78796555416fb4a65d18e0d31346"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank","FlagValue"],"fieldClassType":"String","fieldName":"sysFlag","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["是否是系统参数不能为空","是否是系统参数格式错误，正确格式应该Y或者N"],"edit":Set["是否是系统参数不能为空","是否是系统参数格式错误，正确格式应该Y或者N"]},"metadataId":"6a602f324bfd4f7abe39532c9d45a4e9"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"configValue","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["配置值不能为空"],"edit":Set["配置值不能为空"]},"metadataId":"1280c999ce0e4a8191d4f00c53a7309c"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Integer","fieldName":"statusFlag","metadataId":"6cd135e6d19e4d25b4864aeb1d0629f7"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"remark","metadataId":"bb64b471d15a4b83a28d33b56d911aac"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"configId","groupValidationMessage":{"@type":"java.util.HashMap","edit":Set["configId不能为空"],"detail":Set["configId不能为空"],"delete":Set["configId不能为空"]},"metadataId":"c45d6d7c16ad4db7b60e7e56eab4d692"}]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Object","fieldName":"data","metadataId":"e04c2c89ce624d4c8f2a828282018df0"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"code","metadataId":"13929b2b8e624fec9ff8c04cdb5ad3aa"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"success","metadataId":"3f0e0e9ff33f4b1eb6ab0484d2311321"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"message","metadataId":"e40e71058aab4d32aebf4e5b18638b2d"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600780115970', N'guns', N'guns$sys_config$add', N'添加系统参数配置', N'guns', N'SysConfigController', N'add', N'SysConfig', N'参数配置控制器', N'172.27.128.1', N'N', N'/sysConfig/add', N'POST', N'Y', N'Y', N'Set["add"]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Integer","fieldName":"statusFlag","metadataId":"78fd10834e044d08874eb323a659c53f"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"configValue","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["配置值不能为空"],"edit":Set["配置值不能为空"]},"metadataId":"f2f3db9b285340d8a1393eff0ef921eb"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank","FlagValue"],"fieldClassType":"String","fieldName":"sysFlag","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["是否是系统参数不能为空","是否是系统参数格式错误，正确格式应该Y或者N"],"edit":Set["是否是系统参数不能为空","是否是系统参数格式错误，正确格式应该Y或者N"]},"metadataId":"8c3bcac7d8bb40319f2216d88988385d"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"remark","metadataId":"74387a90d91d4a71b3d07ac587a4ff91"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"groupCode","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["量所属分类的编码不能为空"],"edit":Set["量所属分类的编码不能为空"]},"metadataId":"5569ab1073f747b88d24305a1a799277"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"configName","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["名称不能为空"],"edit":Set["名称不能为空"]},"metadataId":"06909512c70b4939875b440d950ac002"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"configCode","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["编码不能为空"],"edit":Set["编码不能为空"]},"metadataId":"cc8032829bf94f10a9eb3a2e7f5d6243"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"configId","groupValidationMessage":{"@type":"java.util.HashMap","edit":Set["configId不能为空"],"detail":Set["configId不能为空"],"delete":Set["configId不能为空"]},"metadataId":"8fcb0752c7c5407fbee84c83430005dd"}]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"success","metadataId":"eff56cd5493940da97653d1787742e32"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"message","metadataId":"eb1cdca9be44427f98235288a4e1c71e"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"code","metadataId":"c891063648cd42b2ab86961f309a32ae"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Object","fieldName":"data","metadataId":"61f2a00961944847906e1a49b5241738"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600788504578', N'guns', N'guns$sys_config$list', N'系统参数配置列表', N'guns', N'SysConfigController', N'list', N'SysConfig', N'参数配置控制器', N'172.27.128.1', N'N', N'/sysConfig/list', N'GET', N'Y', N'Y', NULL, N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"configCode","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["编码不能为空"],"edit":Set["编码不能为空"]},"metadataId":"6f3afa07dd044536a9ddf86a49d072ab"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"configValue","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["配置值不能为空"],"edit":Set["配置值不能为空"]},"metadataId":"3165f2e6689e4823b818d39cdbd94dae"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"remark","metadataId":"644fb7eb97904618a803881fdc499f07"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"groupCode","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["量所属分类的编码不能为空"],"edit":Set["量所属分类的编码不能为空"]},"metadataId":"fa8cac69499541a2ba7578fd937ccaad"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"configId","groupValidationMessage":{"@type":"java.util.HashMap","edit":Set["configId不能为空"],"detail":Set["configId不能为空"],"delete":Set["configId不能为空"]},"metadataId":"2c717d27ae0c446ab2ff55fa6a9f168a"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Integer","fieldName":"statusFlag","metadataId":"a35ddaf6fa6c48a39ee29cb16ddd9c89"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank","FlagValue"],"fieldClassType":"String","fieldName":"sysFlag","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["是否是系统参数不能为空","是否是系统参数格式错误，正确格式应该Y或者N"],"edit":Set["是否是系统参数不能为空","是否是系统参数格式错误，正确格式应该Y或者N"]},"metadataId":"3f568e45b3d349ae96a859c11ff32066"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"configName","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["名称不能为空"],"edit":Set["名称不能为空"]},"metadataId":"e83791a278814e46b00daaafa7968e9c"}]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"success","metadataId":"68e8e48d24984b05bb9656c49894896b"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"code","metadataId":"11f9c07db3fd4599a26236c7dfbacf14"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"message","metadataId":"2b3ed84e2aa34ab495ba10b140a3843e"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Object","fieldName":"data","metadataId":"06043a3c6b8d4d4b80b9d4a82be75d21"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600788504579', N'guns', N'guns$sys_timers$start', N'启动定时任务', N'guns', N'SysTimersController', N'start', N'SysTimers', N'定时任务管理', N'172.27.128.1', N'N', N'/sysTimers/start', N'POST', N'Y', N'Y', N'Set["startTimer"]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"actionClass","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["任务的class的类名不能为空"],"edit":Set["任务的class的类名不能为空"]},"metadataId":"e2cf6309ac4f47a8b6d7525b4032beb2"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Integer","fieldName":"jobStatus","groupValidationMessage":{"@type":"java.util.HashMap","edit":Set["任务状态不能为空"]},"metadataId":"1092ec68c98542cb8f08039d84f447b8"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"timerName","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["任务名称不能为空"],"edit":Set["任务名称不能为空"]},"metadataId":"df6fad86d5cd4d53b74ea40b59dec891"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"cron","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["定时任务表达式不能为空"],"edit":Set["定时任务表达式不能为空"]},"metadataId":"b38f5175d9cc4844b9f4168ef18cac9d"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"remark","metadataId":"1a3dd23d696d4d06929c70a949713876"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"params","metadataId":"cc20a5e694584fd79fc2c00e3f5e4a45"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"timerId","groupValidationMessage":{"@type":"java.util.HashMap","edit":Set["主键timerId不能为空"],"startTimer":Set["主键timerId不能为空"],"stopTimer":Set["主键timerId不能为空"],"detail":Set["主键timerId不能为空"],"delete":Set["主键timerId不能为空"]},"metadataId":"0d28c083b54a4acba6848b3b266465aa"}]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"success","metadataId":"cf9f7d58f3aa429d9d60b31ac0523f39"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"code","metadataId":"ace6f916590541bfae937d6af644af67"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Object","fieldName":"data","metadataId":"cbfa2248cb4c4f1cb94b70ab894233a8"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"message","metadataId":"1ed981fe927548ca8822dad716b832e8"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600788504580', N'guns', N'guns$sys_timers$list', N'获取全部定时任务', N'guns', N'SysTimersController', N'list', N'SysTimers', N'定时任务管理', N'172.27.128.1', N'N', N'/sysTimers/list', N'GET', N'Y', N'Y', NULL, N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"remark","metadataId":"e6af22464d4f4750aaa6c5acfe5a62f3"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"cron","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["定时任务表达式不能为空"],"edit":Set["定时任务表达式不能为空"]},"metadataId":"8089d09abd874445a2b15f6627378f8e"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"timerId","groupValidationMessage":{"@type":"java.util.HashMap","edit":Set["主键timerId不能为空"],"startTimer":Set["主键timerId不能为空"],"stopTimer":Set["主键timerId不能为空"],"detail":Set["主键timerId不能为空"],"delete":Set["主键timerId不能为空"]},"metadataId":"1c0535c964d8416983b3a49ccd9c19d4"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"actionClass","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["任务的class的类名不能为空"],"edit":Set["任务的class的类名不能为空"]},"metadataId":"dfe53a71707f472cafa6fd3b19383475"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Integer","fieldName":"jobStatus","groupValidationMessage":{"@type":"java.util.HashMap","edit":Set["任务状态不能为空"]},"metadataId":"f54c10d884e445c09f83ca0332651c2a"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"timerName","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["任务名称不能为空"],"edit":Set["任务名称不能为空"]},"metadataId":"aa376eb6c66f402b84cbf1a4ac18b461"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"params","metadataId":"27631f302e18443c96a40b95cd8b2dd5"}]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"message","metadataId":"079e1d8cd16d455bb221c9a9947cf8db"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Object","fieldName":"data","metadataId":"dcb613fc72524291add1d870addb6bc5"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"code","metadataId":"dac4c963851d423e97deaa760dfa2c22"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"success","metadataId":"571336e0fa824199855c1299916e24ed"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600788504581', N'guns', N'guns$sys_timers$get_action_classes', N'获取系统的所有任务列表', N'guns', N'SysTimersController', N'getActionClasses', N'SysTimers', N'定时任务管理', N'172.27.128.1', N'N', N'/sysTimers/getActionClasses', N'POST', N'Y', N'Y', NULL, N'[]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"code","metadataId":"8ea44d9e6c2843f0b6a06aa29c11586e"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"success","metadataId":"5da29183b9f8400885551e88b1a0c141"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"message","metadataId":"88cf7568bada40cbbe6d1d79fcbea778"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Object","fieldName":"data","metadataId":"78612dddd09e4affbc6fe46da87abd82"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600788504582', N'guns', N'guns$sys_timers$detail', N'查看详情定时任务', N'guns', N'SysTimersController', N'detail', N'SysTimers', N'定时任务管理', N'172.27.128.1', N'N', N'/sysTimers/detail', N'GET', N'Y', N'Y', N'Set["detail"]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Integer","fieldName":"jobStatus","groupValidationMessage":{"@type":"java.util.HashMap","edit":Set["任务状态不能为空"]},"metadataId":"ff741b7dc13c45588717b51e85708010"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"actionClass","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["任务的class的类名不能为空"],"edit":Set["任务的class的类名不能为空"]},"metadataId":"ac89ddf7a6c549a09ea21d73ee056079"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"cron","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["定时任务表达式不能为空"],"edit":Set["定时任务表达式不能为空"]},"metadataId":"64a895e2443740159a11f0cadbcdca8d"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"params","metadataId":"b7ff0bba24434a25a35bf00605a2928d"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"timerId","groupValidationMessage":{"@type":"java.util.HashMap","edit":Set["主键timerId不能为空"],"startTimer":Set["主键timerId不能为空"],"stopTimer":Set["主键timerId不能为空"],"detail":Set["主键timerId不能为空"],"delete":Set["主键timerId不能为空"]},"metadataId":"aab7bf967f6d42a493ce96752666ab3f"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"timerName","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["任务名称不能为空"],"edit":Set["任务名称不能为空"]},"metadataId":"f9f91158480a4e1fb3e8189302068bb2"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"remark","metadataId":"56ef78c3420a46d59d844f00ebc3b515"}]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Object","fieldName":"data","metadataId":"b179f292cbe0402a927cd431656b2a54"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"code","metadataId":"16a89c11ce9d4496b84870f0115f6d37"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"message","metadataId":"a28e26a3794d44cd83b9b8a17498bf73"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"success","metadataId":"57a136711f6f487a9c71859864109829"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600796893186', N'guns', N'guns$sys_timers$del', N'删除定时任务', N'guns', N'SysTimersController', N'del', N'SysTimers', N'定时任务管理', N'172.27.128.1', N'N', N'/sysTimers/delete', N'POST', N'Y', N'Y', N'Set["delete"]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"params","metadataId":"a230fdc5e0d74131a395cebfdead7274"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"cron","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["定时任务表达式不能为空"],"edit":Set["定时任务表达式不能为空"]},"metadataId":"1f8788732e7f42819c69376d52df1424"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Integer","fieldName":"jobStatus","groupValidationMessage":{"@type":"java.util.HashMap","edit":Set["任务状态不能为空"]},"metadataId":"5f21dc17be724cb08a69280ce921ab0c"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"remark","metadataId":"2deb62cc41274c84aa4d8acfaf11eed8"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"timerName","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["任务名称不能为空"],"edit":Set["任务名称不能为空"]},"metadataId":"c7a81de6ba7c480b9cbcc5ebfe7a2547"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"timerId","groupValidationMessage":{"@type":"java.util.HashMap","edit":Set["主键timerId不能为空"],"startTimer":Set["主键timerId不能为空"],"stopTimer":Set["主键timerId不能为空"],"detail":Set["主键timerId不能为空"],"delete":Set["主键timerId不能为空"]},"metadataId":"55d6e6635f7a44b9b532349a67ed99c2"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"actionClass","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["任务的class的类名不能为空"],"edit":Set["任务的class的类名不能为空"]},"metadataId":"47c2ae2eec8d484ebd71359e5fda168a"}]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"success","metadataId":"47704fcb1be54c9892840606885c2069"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"code","metadataId":"8304c326fa664285b922644b71ee1fc6"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Object","fieldName":"data","metadataId":"f2a8231dc66a4ab494c3d6e24cb1c10b"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"message","metadataId":"e49ae49f9cf6428fbbcd960d315ad2c3"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600796893187', N'guns', N'guns$sys_timers$page', N'分页查询定时任务', N'guns', N'SysTimersController', N'page', N'SysTimers', N'定时任务管理', N'172.27.128.1', N'N', N'/sysTimers/page', N'GET', N'Y', N'Y', NULL, N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"timerName","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["任务名称不能为空"],"edit":Set["任务名称不能为空"]},"metadataId":"f0830b59ebae4ad49898b2211cba1101"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"timerId","groupValidationMessage":{"@type":"java.util.HashMap","edit":Set["主键timerId不能为空"],"startTimer":Set["主键timerId不能为空"],"stopTimer":Set["主键timerId不能为空"],"detail":Set["主键timerId不能为空"],"delete":Set["主键timerId不能为空"]},"metadataId":"fd7db21e01984398a72e47cd73c20543"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"remark","metadataId":"8a419b34a9f842208073b011a4b1b760"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"actionClass","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["任务的class的类名不能为空"],"edit":Set["任务的class的类名不能为空"]},"metadataId":"31cbf4d8174b4e67a3d7eae09dc748cf"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Integer","fieldName":"jobStatus","groupValidationMessage":{"@type":"java.util.HashMap","edit":Set["任务状态不能为空"]},"metadataId":"b29c16f5a4b44978a8c79cd26e6c92b7"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"params","metadataId":"2614bc8ef20c40dab41ec4d3a0a764ba"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"cron","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["定时任务表达式不能为空"],"edit":Set["定时任务表达式不能为空"]},"metadataId":"12a74c5d28d24e27a1ae74c6e08798c8"}]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"message","metadataId":"c1ccc245a92142f3a62b2740995eafb0"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"code","metadataId":"ad1861754feb434ea968c5319134ef9a"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"success","metadataId":"b6599f369469471fb48e58148816afe8"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Object","fieldName":"data","metadataId":"3e34cd8adbc841ed9c45b5180b63fe38"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600796893188', N'guns', N'guns$sys_timers$stop', N'停止定时任务', N'guns', N'SysTimersController', N'stop', N'SysTimers', N'定时任务管理', N'172.27.128.1', N'N', N'/sysTimers/stop', N'POST', N'Y', N'Y', N'Set["stopTimer"]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"timerId","groupValidationMessage":{"@type":"java.util.HashMap","edit":Set["主键timerId不能为空"],"startTimer":Set["主键timerId不能为空"],"stopTimer":Set["主键timerId不能为空"],"detail":Set["主键timerId不能为空"],"delete":Set["主键timerId不能为空"]},"metadataId":"8f2059cd93c9439aba83f212dfd3a404"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"cron","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["定时任务表达式不能为空"],"edit":Set["定时任务表达式不能为空"]},"metadataId":"b24e5543dfed47d9b9a845249eaca1be"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"actionClass","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["任务的class的类名不能为空"],"edit":Set["任务的class的类名不能为空"]},"metadataId":"b50b09239b204572bcd51fc7c0b4230e"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Integer","fieldName":"jobStatus","groupValidationMessage":{"@type":"java.util.HashMap","edit":Set["任务状态不能为空"]},"metadataId":"80c500dc46ef40aeb6bd3c3ae64aef4f"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"timerName","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["任务名称不能为空"],"edit":Set["任务名称不能为空"]},"metadataId":"1d868b903dbf41739aa13c15226f880d"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"params","metadataId":"5fa5dbb3468b4d48859d5bd88f0bc406"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"remark","metadataId":"18e068151a7848bab0f7a7804bc3bf42"}]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"code","metadataId":"866ad1196d8d4b2dbcb8cb4376831699"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Object","fieldName":"data","metadataId":"13c45a1f1e324492a58cc5f160955317"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"message","metadataId":"d12440ecd149465e8d8d1005a917aa37"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"success","metadataId":"3783adb4d6814cd78082e88b87b88789"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600796893189', N'guns', N'guns$sys_timers$edit', N'编辑定时任务', N'guns', N'SysTimersController', N'edit', N'SysTimers', N'定时任务管理', N'172.27.128.1', N'N', N'/sysTimers/edit', N'POST', N'Y', N'Y', N'Set["edit"]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"timerId","groupValidationMessage":{"@type":"java.util.HashMap","edit":Set["主键timerId不能为空"],"startTimer":Set["主键timerId不能为空"],"stopTimer":Set["主键timerId不能为空"],"detail":Set["主键timerId不能为空"],"delete":Set["主键timerId不能为空"]},"metadataId":"edac26c8b8b642668168effe16bc35bd"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"actionClass","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["任务的class的类名不能为空"],"edit":Set["任务的class的类名不能为空"]},"metadataId":"02ac41c2f52c46ecae0ba498643531fa"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"timerName","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["任务名称不能为空"],"edit":Set["任务名称不能为空"]},"metadataId":"52bbc502e7b84ffca3a2db9f101ac9f8"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Integer","fieldName":"jobStatus","groupValidationMessage":{"@type":"java.util.HashMap","edit":Set["任务状态不能为空"]},"metadataId":"e7887068e3714c1892e110b3990b8fe8"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"remark","metadataId":"69ba39224abf456da3fdb5f3b72ed79a"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"cron","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["定时任务表达式不能为空"],"edit":Set["定时任务表达式不能为空"]},"metadataId":"c7aaf492ea8c409faeccdf2c061c6241"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"params","metadataId":"8ab44a3c5c92478c96be3d06cc851ea9"}]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"success","metadataId":"b18b8407a74f4784804ab7437b667a72"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"code","metadataId":"7e29ec24684f4f1abc2597750003aa70"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Object","fieldName":"data","metadataId":"ade8ea5e6a1545bea93e0f90a5fa2784"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"message","metadataId":"3dcb535107654293ae0e1a3a2101df49"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600805281793', N'guns', N'guns$sys_timers$add', N'添加定时任务', N'guns', N'SysTimersController', N'add', N'SysTimers', N'定时任务管理', N'172.27.128.1', N'N', N'/sysTimers/add', N'POST', N'Y', N'Y', N'Set["add"]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"remark","metadataId":"cc6b64fe01564ca894aad3015f8f34ab"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"actionClass","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["任务的class的类名不能为空"],"edit":Set["任务的class的类名不能为空"]},"metadataId":"899cd30d6c8341e280acfe2312117d15"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"cron","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["定时任务表达式不能为空"],"edit":Set["定时任务表达式不能为空"]},"metadataId":"f23aa60d8a9f418bbdee2fb4e0584000"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"timerName","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["任务名称不能为空"],"edit":Set["任务名称不能为空"]},"metadataId":"d72cbffe6e73414d9ecf80819217119d"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Integer","fieldName":"jobStatus","groupValidationMessage":{"@type":"java.util.HashMap","edit":Set["任务状态不能为空"]},"metadataId":"52c439ec4c504bf4b1ff82631f063ed1"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"params","metadataId":"9e745a92d148475885c7498b598fcdc9"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"timerId","groupValidationMessage":{"@type":"java.util.HashMap","edit":Set["主键timerId不能为空"],"startTimer":Set["主键timerId不能为空"],"stopTimer":Set["主键timerId不能为空"],"detail":Set["主键timerId不能为空"],"delete":Set["主键timerId不能为空"]},"metadataId":"aea5e3977bcc4f91afea9bfe78bf95b2"}]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Object","fieldName":"data","metadataId":"6ee92587e9534f5789955ae4854a0620"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"code","metadataId":"331579ccf2b94b88a9cdd5f082e5cb57"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"success","metadataId":"62228bef813449929f545784bacf730a"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"message","metadataId":"16041cb8109445eeb761e5ab39364f10"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600805281794', N'guns', N'guns$menu_button_view$menu_index', N'菜单管理首页', N'guns', N'MenuButtonViewController', N'menuIndex', N'MenuButtonView', N'菜单按钮管理界面', N'172.27.128.1', N'Y', N'/view/menuButton', N'GET', N'Y', N'Y', NULL, N'[]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"int","fieldName":"hash","metadataId":"b004e33d5d7e4257a11316951e37da2c"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"ObjectStreamField[]","fieldName":"serialPersistentFields","metadataId":"1f1049fd00ea4bffb72c05a0c73a4ab4"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"long","fieldName":"serialVersionUID","metadataId":"bc2f4b20b35546b8afdf10f90b0def99"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"char[]","fieldName":"value","metadataId":"03aa0904a05f4c5d83e5c73972733ee3"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Comparator","fieldName":"CASE_INSENSITIVE_ORDER","metadataId":"4262bd5a7afd4d088fbad070e2c04b6f"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600805281795', N'guns', N'guns$menu_button_view$menu_edit', N'修改菜单按钮界面', N'guns', N'MenuButtonViewController', N'menuEdit', N'MenuButtonView', N'菜单按钮管理界面', N'172.27.128.1', N'Y', N'/view/menuButton/edit', N'GET', N'Y', N'Y', NULL, N'[]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"ObjectStreamField[]","fieldName":"serialPersistentFields","metadataId":"255432bf20d44fb991fe85242e543dcb"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"int","fieldName":"hash","metadataId":"075021f1d8a440268eeb28eb2b9a55b1"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"long","fieldName":"serialVersionUID","metadataId":"2c63ece7841c4365acbb054e11bfa377"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Comparator","fieldName":"CASE_INSENSITIVE_ORDER","metadataId":"68a084c98cb942cb9f29de117f7b9d25"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"char[]","fieldName":"value","metadataId":"0fc5783a71fd4e6289522b742d5ea682"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600805281796', N'guns', N'guns$menu_button_view$menu_add', N'新增菜单按钮界面', N'guns', N'MenuButtonViewController', N'menuAdd', N'MenuButtonView', N'菜单按钮管理界面', N'172.27.128.1', N'Y', N'/view/menuButton/add', N'GET', N'Y', N'Y', NULL, N'[]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Comparator","fieldName":"CASE_INSENSITIVE_ORDER","metadataId":"0478db33c395468dbba1eb77d2f5521e"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"ObjectStreamField[]","fieldName":"serialPersistentFields","metadataId":"81e35190c0e8428388facbbb44e4a32d"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"char[]","fieldName":"value","metadataId":"027b24ccbf5641d4a368e8db43db2401"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"int","fieldName":"hash","metadataId":"2b597d465b1e43a688822dcde32ca02a"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"long","fieldName":"serialVersionUID","metadataId":"3a022be41ffb464db4cdc758ff5ed3fc"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600805281797', N'guns', N'guns$database_info$find_page', N'查询数据源列表（带分页）', N'guns', N'DatabaseInfoController', N'findPage', N'DatabaseInfo', N'数据源信息管理', N'172.27.128.1', N'N', N'/databaseInfo/page', N'GET', N'Y', N'Y', NULL, N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["TableUniqueValue","NotBlank"],"fieldClassType":"String","fieldName":"dbName","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["数据库名称不能为空","数据库名称存在重复"],"edit":Set["数据库名称不能为空","数据库名称存在重复"]},"metadataId":"9f6bc52833d945b89c18432def9ccbaa"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"jdbcDriver","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["jdbc的驱动类型为空"],"edit":Set["jdbc的驱动类型为空"]},"metadataId":"e18e461e86364d68af63c393c6265969"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"password","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["数据库连接密码"],"edit":Set["数据库连接密码"]},"metadataId":"336fd6ab7c704432be52a85ede72bb21"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"remarks","metadataId":"f4e4056e30214b8c9fc639f42accbf81"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"username","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["数据库连接的账号"],"edit":Set["数据库连接的账号"]},"metadataId":"f6472ec7c35a4b79a254ce09003fb436"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"dbId","groupValidationMessage":{"@type":"java.util.HashMap","edit":Set["dbId不能为空"],"detail":Set["dbId不能为空"],"delete":Set["dbId不能为空"]},"metadataId":"c8f41ac7b164480ba32243048f4f6b0d"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"long","fieldName":"serialVersionUID","metadataId":"bf47d93457814353973e859a5f11a704"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"jdbcUrl","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["jdbc的url"],"edit":Set["jdbc的url"]},"metadataId":"1ad74d76ea1248fba129c355ca340fda"}]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"code","metadataId":"569e94b1d7ca4edea8d3a80ace49ea3f"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"success","metadataId":"1d5e349adfd547a9bee16936bcf58161"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Object","fieldName":"data","metadataId":"489c05ce1207489c83e32add8b78ab66"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"message","metadataId":"f4ba71d00a8442e984feb58fca5d8dd6"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600805281798', N'guns', N'guns$database_info$del', N'删除数据源', N'guns', N'DatabaseInfoController', N'del', N'DatabaseInfo', N'数据源信息管理', N'172.27.128.1', N'N', N'/databaseInfo/delete', N'POST', N'Y', N'Y', N'Set["delete"]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"jdbcUrl","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["jdbc的url"],"edit":Set["jdbc的url"]},"metadataId":"5b42b8bff7174b1fa28733aae63f062a"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"dbId","groupValidationMessage":{"@type":"java.util.HashMap","edit":Set["dbId不能为空"],"detail":Set["dbId不能为空"],"delete":Set["dbId不能为空"]},"metadataId":"87eccd0e5928414eba1f2c358f952eaf"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"username","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["数据库连接的账号"],"edit":Set["数据库连接的账号"]},"metadataId":"ad2202bc0a2f413f87f7591144ec12eb"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"password","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["数据库连接密码"],"edit":Set["数据库连接密码"]},"metadataId":"ca5a3bf2e14d489db792359cb6c35c18"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"long","fieldName":"serialVersionUID","metadataId":"0b0e2764afdc414c846241772c513c03"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"remarks","metadataId":"a7c52291a1e447a6898caa1ef005efd3"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["TableUniqueValue","NotBlank"],"fieldClassType":"String","fieldName":"dbName","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["数据库名称不能为空","数据库名称存在重复"],"edit":Set["数据库名称不能为空","数据库名称存在重复"]},"metadataId":"f7674deba9ba4b0f9e2331489011081c"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"jdbcDriver","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["jdbc的驱动类型为空"],"edit":Set["jdbc的驱动类型为空"]},"metadataId":"2b1ef7ec6351437dbb44dc869002dd2f"}]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Object","fieldName":"data","metadataId":"46b95ff125fa4ea3a52649a699154ce8"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"code","metadataId":"6f3bec06e3514ab5832decbbb7f1f6e4"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"success","metadataId":"fa3b4a00d5e944d9a673740a1be598f5"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"message","metadataId":"d88a0c6addd048f5ab94e2df37dfa698"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600813670401', N'guns', N'guns$database_info$add', N'新增数据源', N'guns', N'DatabaseInfoController', N'add', N'DatabaseInfo', N'数据源信息管理', N'172.27.128.1', N'N', N'/databaseInfo/add', N'POST', N'Y', N'Y', N'Set["add"]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["TableUniqueValue","NotBlank"],"fieldClassType":"String","fieldName":"dbName","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["数据库名称不能为空","数据库名称存在重复"],"edit":Set["数据库名称不能为空","数据库名称存在重复"]},"metadataId":"733c219936b84f4a8d22a9184e45f9bd"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"jdbcUrl","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["jdbc的url"],"edit":Set["jdbc的url"]},"metadataId":"c9dcc0664e1a49c4851478c0a5bf9bf2"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"remarks","metadataId":"3c16a6b7b7c44e9892a7893aa61778b2"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"long","fieldName":"serialVersionUID","metadataId":"44b118ade09f431688a0c15f1072bf85"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"username","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["数据库连接的账号"],"edit":Set["数据库连接的账号"]},"metadataId":"c3e0e69c969b49c88c0d817e0b778419"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"jdbcDriver","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["jdbc的驱动类型为空"],"edit":Set["jdbc的驱动类型为空"]},"metadataId":"f1fb3c1b766c430d990672569238da1f"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"password","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["数据库连接密码"],"edit":Set["数据库连接密码"]},"metadataId":"cd0cb9e61b5043e68b7229e425f43ef2"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"dbId","groupValidationMessage":{"@type":"java.util.HashMap","edit":Set["dbId不能为空"],"detail":Set["dbId不能为空"],"delete":Set["dbId不能为空"]},"metadataId":"77480c57a98e43f2b115abc957374837"}]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Object","fieldName":"data","metadataId":"f2f3dd264f7e4d6282d1a49a3390cdda"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"code","metadataId":"8b15f77efa5b4f93b0be81f2c14a4ae0"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"message","metadataId":"67b37a3414704fb196559900221b1aee"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"success","metadataId":"46d268c14f7f46da93263a8bdfacc1a7"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600813670402', N'guns', N'guns$database_info$detail', N'查询数据源详情', N'guns', N'DatabaseInfoController', N'detail', N'DatabaseInfo', N'数据源信息管理', N'172.27.128.1', N'N', N'/databaseInfo/detail', N'GET', N'Y', N'Y', N'Set["detail"]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"username","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["数据库连接的账号"],"edit":Set["数据库连接的账号"]},"metadataId":"2fdf9a5960ff43a1ad925e71cb01b69e"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"jdbcUrl","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["jdbc的url"],"edit":Set["jdbc的url"]},"metadataId":"91c6ee81216e4597bfffce2b1aad179d"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"remarks","metadataId":"a54f80d7ca55408aaa3083a1259f4e1d"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["TableUniqueValue","NotBlank"],"fieldClassType":"String","fieldName":"dbName","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["数据库名称不能为空","数据库名称存在重复"],"edit":Set["数据库名称不能为空","数据库名称存在重复"]},"metadataId":"9794575fdc8245cba10edc4685e674cf"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"dbId","groupValidationMessage":{"@type":"java.util.HashMap","edit":Set["dbId不能为空"],"detail":Set["dbId不能为空"],"delete":Set["dbId不能为空"]},"metadataId":"010be284cdd847918ff913cec1cf8354"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"jdbcDriver","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["jdbc的驱动类型为空"],"edit":Set["jdbc的驱动类型为空"]},"metadataId":"0d977118dfc148998ca4981fd8b23614"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"long","fieldName":"serialVersionUID","metadataId":"0b028653c71d43f78460befc8c3234b5"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"password","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["数据库连接密码"],"edit":Set["数据库连接密码"]},"metadataId":"be74be5df9e842fcbd7e62ec42a9cdc7"}]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"success","metadataId":"f62eb7d59ba84e50b8ef8871ca50bc6f"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"message","metadataId":"b4e5bb3899a64182a96349f8e02b3936"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"code","metadataId":"90baac7fef4749e0a5eb1a407a07e455"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Object","fieldName":"data","metadataId":"5b49d7f623494057bf76092384f75f99"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600813670403', N'guns', N'guns$database_info$edit', N'编辑数据源', N'guns', N'DatabaseInfoController', N'edit', N'DatabaseInfo', N'数据源信息管理', N'172.27.128.1', N'N', N'/databaseInfo/edit', N'POST', N'Y', N'Y', N'Set["edit"]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"jdbcUrl","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["jdbc的url"],"edit":Set["jdbc的url"]},"metadataId":"201b51a158ff46cfb9a627c8a09356b2"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["TableUniqueValue","NotBlank"],"fieldClassType":"String","fieldName":"dbName","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["数据库名称不能为空","数据库名称存在重复"],"edit":Set["数据库名称不能为空","数据库名称存在重复"]},"metadataId":"832c3263ec46429f8c65417e68eb6b4c"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"password","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["数据库连接密码"],"edit":Set["数据库连接密码"]},"metadataId":"5373fdd7162341d1a2a153fd2bbea9c5"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"long","fieldName":"serialVersionUID","metadataId":"4406fef9f30748798538ee48145a2a89"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"remarks","metadataId":"4d6833a6bac24503bffc98ad75bd0098"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"dbId","groupValidationMessage":{"@type":"java.util.HashMap","edit":Set["dbId不能为空"],"detail":Set["dbId不能为空"],"delete":Set["dbId不能为空"]},"metadataId":"576429b117f544bc95e4b99e602a4d04"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"jdbcDriver","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["jdbc的驱动类型为空"],"edit":Set["jdbc的驱动类型为空"]},"metadataId":"c8ea9efd915048a89e1449e7d602b653"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"username","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["数据库连接的账号"],"edit":Set["数据库连接的账号"]},"metadataId":"c8c83062e182459cbbfb8236b420089b"}]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"message","metadataId":"a6de2608fcc340429a89e577b8641f2e"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"code","metadataId":"5bed9d6c359344fa82e6e738911bb29e"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Object","fieldName":"data","metadataId":"5dea77ea760e40539c852cbfe97371f4"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"success","metadataId":"da908a71be224b9d863edb8521e4d7e7"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600813670404', N'guns', N'guns$notice_view$role_add', N'新增通知界面', N'guns', N'NoticeViewController', N'roleAdd', N'NoticeView', N'通知管理界面', N'172.27.128.1', N'Y', N'/view/notice/add', N'GET', N'Y', N'Y', NULL, N'[]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Comparator","fieldName":"CASE_INSENSITIVE_ORDER","metadataId":"dfa9cf6a830b440c8b0137f960c60a96"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"char[]","fieldName":"value","metadataId":"f96e93412c8948daad3f3d5a7ded75ec"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"int","fieldName":"hash","metadataId":"44058f005b5148a1892accc297db0b6d"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"ObjectStreamField[]","fieldName":"serialPersistentFields","metadataId":"e5f6f12162a746c9a305ea75b0eb326e"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"long","fieldName":"serialVersionUID","metadataId":"b53d375633c54fd698bc876e42985623"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600813670405', N'guns', N'guns$notice_view$role_index', N'通知管理列表', N'guns', N'NoticeViewController', N'roleIndex', N'NoticeView', N'通知管理界面', N'172.27.128.1', N'Y', N'/view/notice', N'GET', N'Y', N'Y', NULL, N'[]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"long","fieldName":"serialVersionUID","metadataId":"655ea958090b4e429784720aaeff0e04"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"char[]","fieldName":"value","metadataId":"a8cc0d3fa6134a5fb5873e7b2e7de4f1"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"ObjectStreamField[]","fieldName":"serialPersistentFields","metadataId":"ef39f4936a8b472885aa23cfc4169ff2"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Comparator","fieldName":"CASE_INSENSITIVE_ORDER","metadataId":"3076946aee7447749eab8446670b5c99"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"int","fieldName":"hash","metadataId":"a069ee62093744c4aa143bb9cd3f5976"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600822059010', N'guns', N'guns$notice_view$role_edit', N'编辑通知界面', N'guns', N'NoticeViewController', N'roleEdit', N'NoticeView', N'通知管理界面', N'172.27.128.1', N'Y', N'/view/notice/edit', N'GET', N'Y', N'Y', NULL, N'[]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"char[]","fieldName":"value","metadataId":"064de46960c64146963553e20e44b158"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Comparator","fieldName":"CASE_INSENSITIVE_ORDER","metadataId":"3a5de5071dbf4b26ab4a1ffe2d4b985d"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"int","fieldName":"hash","metadataId":"829947f8a2a34ef6a4f7de24f2c033f4"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"long","fieldName":"serialVersionUID","metadataId":"a9df850278c143d2a31691da888da632"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"ObjectStreamField[]","fieldName":"serialPersistentFields","metadataId":"94b97f45866b486185dcaff741d89970"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600822059011', N'guns', N'guns$data_center_view$export_view', N'基础数据-导出中心-视图', N'guns', N'dataCenterViewController', N'exportView', N'dataCenterView', N'数据中心导入导出相关的界面渲染', N'172.27.128.1', N'Y', N'/view/export', N'GET', N'Y', N'Y', NULL, N'[]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"int","fieldName":"hash","metadataId":"d137b9bb168e4038b1e4cc075d50a960"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Comparator","fieldName":"CASE_INSENSITIVE_ORDER","metadataId":"2ca9dfe1815d427bb7f541769d0ad74d"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"long","fieldName":"serialVersionUID","metadataId":"0f77b84ac25047819eff79fe7bc3d9f5"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"ObjectStreamField[]","fieldName":"serialPersistentFields","metadataId":"b0f13a7a35b3437d80b2c1971469d7b2"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"char[]","fieldName":"value","metadataId":"49bdc1cf5a764d18b9e18f7d8103bf5f"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600822059012', N'guns', N'guns$data_center_view$import_view', N'基础数据-导出中心-视图', N'guns', N'dataCenterViewController', N'importView', N'dataCenterView', N'数据中心导入导出相关的界面渲染', N'172.27.128.1', N'Y', N'/view/import', N'GET', N'Y', N'Y', NULL, N'[]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"long","fieldName":"serialVersionUID","metadataId":"7f153ec51c72450db892af83a344d4d7"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"char[]","fieldName":"value","metadataId":"fc0a7f7d58854fada483114cc69b8980"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"int","fieldName":"hash","metadataId":"5c72bf7b8cb34605bf01d8522890581c"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"ObjectStreamField[]","fieldName":"serialPersistentFields","metadataId":"9938dce36ade48b489aeb88b65f525f9"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Comparator","fieldName":"CASE_INSENSITIVE_ORDER","metadataId":"5642ccb7236942e0b7ca5f3ded576d64"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600822059013', N'guns', N'guns$sms_sender$page', N'发送记录查询', N'guns', N'SmsSenderController', N'page', N'SmsSender', N'短信发送控制器', N'172.27.128.1', N'N', N'/sms/page', N'GET', N'Y', N'Y', NULL, N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"validateCode","metadataId":"363254edf24041ffb674cae6f7145602"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Long","fieldName":"smsId","metadataId":"bed140e4dec24231bd2827c91682203a"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Date","fieldName":"invalidTime","metadataId":"475e57fbb9be44e7ab8c027a6d384a3f"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"phone","metadataId":"73b041abc2df4804960ddab706a0d439"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Integer","fieldName":"source","metadataId":"9ad0de9171264a819328f46a05cca731"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"bizId","metadataId":"24c64b40bd944139b321193f8f7411c1"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Integer","fieldName":"statusFlag","metadataId":"603750ed706d4c66adf08848b3d9cdef"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"templateCode","metadataId":"1a844e63e948418faaf13966d20d8c51"}]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"success","metadataId":"d2a309aa4bb9422cb7aba774fbbce7f0"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Object","fieldName":"data","metadataId":"e03a674c43284c848e207a6945a16a3b"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"code","metadataId":"1a3bad313c2440099a8ab6fa31bb34ed"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"message","metadataId":"cf8fd226888f42f3ab2b64a87ffed953"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600822059014', N'guns', N'guns$sms_sender$send_message', N'发送验证码短信', N'guns', N'SmsSenderController', N'sendMessage', N'SmsSender', N'短信发送控制器', N'172.27.128.1', N'N', N'/sms/sendLoginMessage', N'POST', N'N', N'N', NULL, N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"verCode","metadataId":"8e13b332d55f47c5a42f2aa63f6c7b93"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"phone","groupValidationMessage":{"@type":"java.util.HashMap"},"metadataId":"2781abd40a004f2d9d43d8c75613f49a"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"templateCode","groupValidationMessage":{"@type":"java.util.HashMap"},"metadataId":"adcc6a091679490abf61d67f5120248d"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"SmsTypeEnum","fieldName":"smsTypeEnum","metadataId":"83b9c838d2d24c9b99d5699db4ac6310"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"verKey","metadataId":"0a51508421c44d99bcb45dd84e02f106"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Map","fieldName":"params","metadataId":"014d6117f9a745cea1efafdd5e15ff43"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"SmsSendSourceEnum","fieldName":"smsSendSourceEnum","metadataId":"bde845fbc51f4dd8aeea154eb2227cc0"}]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"success","metadataId":"5491bc8dcff3488781f15dfd61cc1625"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"code","metadataId":"e7759cd3a7674fd2974037970745fe07"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"message","metadataId":"8b18827f2f244ef2b741a65fcb7f0c34"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Object","fieldName":"data","metadataId":"f09e255eb2c640cfbffb3d0d0c58723c"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600822059015', N'guns', N'guns$sms_sender$validate_message', N'验证短信验证码', N'guns', N'SmsSenderController', N'validateMessage', N'SmsSender', N'短信发送控制器', N'172.27.128.1', N'N', N'/sms/validateMessage', N'POST', N'N', N'N', NULL, N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"SmsSendSourceEnum","fieldName":"smsSendSourceEnum","metadataId":"2da5ee1171be43bb93d30dc155f2b4f1"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"code","groupValidationMessage":{"@type":"java.util.HashMap"},"metadataId":"c47f69a8e6d44aafb583c7a223e8810b"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"templateCode","groupValidationMessage":{"@type":"java.util.HashMap"},"metadataId":"4206100e70bd4cf195d33582688c7113"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"phone","groupValidationMessage":{"@type":"java.util.HashMap"},"metadataId":"0889de15cba24f26b590587d31fde753"}]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Object","fieldName":"data","metadataId":"8cea557286fb4553997cbd1a7afc08a3"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"success","metadataId":"227709c5da2b474ba5e4b05d3e3dd2c9"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"code","metadataId":"d233cddfbe2e42218071fe7dd9fbbf5e"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"message","metadataId":"b951a8ef1bb94c7fb738bc541f39c72a"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600822059016', N'guns', N'guns$monitor$druid_info', N'SQL监控', N'guns', N'MonitorController', N'druidInfo', N'Monitor', N'项目监控', N'172.27.128.1', N'Y', N'/view/monitor/druid', N'GET', N'Y', N'Y', NULL, N'[]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Comparator","fieldName":"CASE_INSENSITIVE_ORDER","metadataId":"91494f3008be4922aa8caa800d0ad38b"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"int","fieldName":"hash","metadataId":"8be9de49c59c496d804f74d6b51706b9"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"long","fieldName":"serialVersionUID","metadataId":"a3f59e2c196d4202861cabfc9e98f002"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"char[]","fieldName":"value","metadataId":"7fe0e3822a054faeb196e5c3cdcc9762"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"ObjectStreamField[]","fieldName":"serialPersistentFields","metadataId":"ee32a809cc5444a89bbd59d15234ae6d"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600822059017', N'guns', N'guns$monitor$system_info', N'服务器监控', N'guns', N'MonitorController', N'systemInfo', N'Monitor', N'项目监控', N'172.27.128.1', N'Y', N'/view/monitor/systemInfo', N'GET', N'Y', N'Y', NULL, N'[]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"long","fieldName":"serialVersionUID","metadataId":"b05004a23ea44dcfb3430d84fe65704f"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"ObjectStreamField[]","fieldName":"serialPersistentFields","metadataId":"a95a0af5d9064002b38c6729d4775ee3"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"int","fieldName":"hash","metadataId":"355d83217346417abe884b157136d7cf"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"char[]","fieldName":"value","metadataId":"3b3579ee0c4d4ad790cb0a2ba5209919"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Comparator","fieldName":"CASE_INSENSITIVE_ORDER","metadataId":"d722ededd76044b18fb0671db44ccbc1"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600830447617', N'guns', N'guns$translation_view$edit', N'文件管理首页', N'guns', N'TranslationViewController', N'edit', N'TranslationView', N'多语言界面', N'172.27.128.1', N'Y', N'/view/i18n/edit', N'GET', N'Y', N'Y', NULL, N'[]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"char[]","fieldName":"value","metadataId":"16676e425280489aa1089a64de5605a4"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"long","fieldName":"serialVersionUID","metadataId":"cc4305bbf890488a9b5e76284c2735a3"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Comparator","fieldName":"CASE_INSENSITIVE_ORDER","metadataId":"5c1f884f23a74a7a93073293b66c6f8e"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"ObjectStreamField[]","fieldName":"serialPersistentFields","metadataId":"3311ab45701944e2ab53bcf50ed287e7"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"int","fieldName":"hash","metadataId":"48958a71ead9488f9dc8474d5b68b051"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600830447618', N'guns', N'guns$translation_view$add_translation_view', N'多语言增加语种界面', N'guns', N'TranslationViewController', N'addTranslationView', N'TranslationView', N'多语言界面', N'172.27.128.1', N'Y', N'/view/i18n/addTranslationView', N'GET', N'Y', N'Y', NULL, N'[]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Comparator","fieldName":"CASE_INSENSITIVE_ORDER","metadataId":"40e30b7edc2c49418fb0a991691538d9"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"char[]","fieldName":"value","metadataId":"8ba786193089470a8af660ae40b3dcea"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"long","fieldName":"serialVersionUID","metadataId":"fd5b135d9002437384ceeb22f1857321"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"int","fieldName":"hash","metadataId":"a7fc5e4ae5ae41f59f899903623b261e"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"ObjectStreamField[]","fieldName":"serialPersistentFields","metadataId":"cf606a61185645fd94a01234b535cec6"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600830447619', N'guns', N'guns$translation_view$index', N'文件管理首页', N'guns', N'TranslationViewController', N'index', N'TranslationView', N'多语言界面', N'172.27.128.1', N'Y', N'/view/i18n', N'GET', N'Y', N'Y', NULL, N'[]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Comparator","fieldName":"CASE_INSENSITIVE_ORDER","metadataId":"f81d8bb925df42d3b40e3ad1ad7edfb3"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"ObjectStreamField[]","fieldName":"serialPersistentFields","metadataId":"c8929ad45c674ee1ab4b937bc0de87e9"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"long","fieldName":"serialVersionUID","metadataId":"bdde8bfae5a54c33b068230216b53d62"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"char[]","fieldName":"value","metadataId":"ec5594af4c694cf3b0c0bb699bd4b032"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"int","fieldName":"hash","metadataId":"ec57dda42f554900a4d5d1b1a21f5c95"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600830447620', N'guns', N'guns$translation_view$add', N'多语言新增界面', N'guns', N'TranslationViewController', N'add', N'TranslationView', N'多语言界面', N'172.27.128.1', N'Y', N'/view/i18n/add', N'GET', N'Y', N'Y', NULL, N'[]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"long","fieldName":"serialVersionUID","metadataId":"4cf459afba604935b002e083b255150a"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"int","fieldName":"hash","metadataId":"8ce2185eee374140af4aba3e9ed837a9"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Comparator","fieldName":"CASE_INSENSITIVE_ORDER","metadataId":"f8319ea3e835475e9d561a727db5ad9d"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"char[]","fieldName":"value","metadataId":"d5f8cd1453574a60bef84674c2f99509"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"ObjectStreamField[]","fieldName":"serialPersistentFields","metadataId":"8e8220f6eaf94185abc591b1f813de8c"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600830447621', N'guns', N'guns$login_view$login', N'登录界面', N'guns', N'LoginViewController', N'login', N'LoginView', N'登录相关的接口', N'172.27.128.1', N'Y', N'/view/login', N'GET', N'N', N'N', NULL, N'[]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"char[]","fieldName":"value","metadataId":"af88d073055b4c31b05ac82b9bd35790"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"int","fieldName":"hash","metadataId":"626c6231925a458491aa3d40be841b8f"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Comparator","fieldName":"CASE_INSENSITIVE_ORDER","metadataId":"94e1cbc15dfd43e48fc1d2d2fde8bae3"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"long","fieldName":"serialVersionUID","metadataId":"1b8cf4ad1e56439592f4b026b386ddba"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"ObjectStreamField[]","fieldName":"serialPersistentFields","metadataId":"05f13065bc924bec94dc3f1f09b084e1"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600830447622', N'guns', N'guns$web_socket$get_ws_url', N'获取登录用户ws-url', N'guns', N'WebSocketController', N'getWsUrl', N'WebSocket', N'webSocket控制器', N'172.27.128.1', N'N', N'/webSocket/getWsUrl', N'GET', N'Y', N'Y', NULL, N'[]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"message","metadataId":"9c3c4e808dbf46b3a79cc7a8f6828fba"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"code","metadataId":"d824816dd28641b8b51fd1739c94dddd"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"success","metadataId":"5c742e44b06e4053bde58557db4383f3"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Object","fieldName":"data","metadataId":"13649a7c06244d2a8db23555bb5acb5f"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600830447623', N'guns', N'guns$organization_view$index_view', N'机构管理-首页-视图', N'guns', N'OrganizationViewController', N'indexView', N'OrganizationView', N'组织机构管理控制器界面', N'172.27.128.1', N'Y', N'/view/organization', N'GET', N'Y', N'Y', NULL, N'[]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"ObjectStreamField[]","fieldName":"serialPersistentFields","metadataId":"bc46da475e0e4734a94ee39b4ef0df7d"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Comparator","fieldName":"CASE_INSENSITIVE_ORDER","metadataId":"8a0015fea6c44584b12e1ac92b100446"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"char[]","fieldName":"value","metadataId":"80454ecb4659443180afb6faa848f723"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"int","fieldName":"hash","metadataId":"4e04b4f522314c8089418edf6f651fb4"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"long","fieldName":"serialVersionUID","metadataId":"0e924d6857164d1984911af4a00d0eb0"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600830447624', N'guns', N'guns$organization_view$edit_view', N'机构管理-修改-视图', N'guns', N'OrganizationViewController', N'editView', N'OrganizationView', N'组织机构管理控制器界面', N'172.27.128.1', N'Y', N'/view/organization/editView', N'GET', N'Y', N'Y', NULL, N'[]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"ObjectStreamField[]","fieldName":"serialPersistentFields","metadataId":"3705cf7387b448c082c334b949b6c8d6"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"long","fieldName":"serialVersionUID","metadataId":"af404327829c4fe28d49f18c56abc491"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"char[]","fieldName":"value","metadataId":"4a31748b712f49c0a6e3ffe786dd884e"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Comparator","fieldName":"CASE_INSENSITIVE_ORDER","metadataId":"0d07ab8bca14480bb767c0c950d2e5f2"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"int","fieldName":"hash","metadataId":"bf2e9b60fbfe4b8ebae05eb392c14a86"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600838836225', N'guns', N'guns$organization_view$add_view', N'机构管理—新增-视图', N'guns', N'OrganizationViewController', N'addView', N'OrganizationView', N'组织机构管理控制器界面', N'172.27.128.1', N'Y', N'/view/organization/addView', N'GET', N'Y', N'Y', NULL, N'[]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"int","fieldName":"hash","metadataId":"67ad338f34874077b7126cdec0d7b0b5"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"char[]","fieldName":"value","metadataId":"9ebb6dfcb695478b9a822aae8c087c67"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"long","fieldName":"serialVersionUID","metadataId":"042071fda9c5403aba2859eaaedaf1fd"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"ObjectStreamField[]","fieldName":"serialPersistentFields","metadataId":"b770093ace514b13943382bd84d6e881"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Comparator","fieldName":"CASE_INSENSITIVE_ORDER","metadataId":"73faa3e65fcc44beaf0c5327c101f84f"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600838836226', N'guns', N'guns$login_log_view$index_view', N'登陆日志管理列表', N'guns', N'LoginLogViewController', N'indexView', N'LoginLogView', N'登陆日志管理相关的界面渲染', N'172.27.128.1', N'Y', N'/view/loginLog', N'GET', N'Y', N'Y', NULL, N'[]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"long","fieldName":"serialVersionUID","metadataId":"3e0ad240732747a49c97b680bc4fa041"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"int","fieldName":"hash","metadataId":"9c15a565a7ca496abcda7b06a4503bac"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"ObjectStreamField[]","fieldName":"serialPersistentFields","metadataId":"cbbf6722b23246df953f85075c5cf72a"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"char[]","fieldName":"value","metadataId":"8952b31cd2694beebfab4ce0c8919340"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Comparator","fieldName":"CASE_INSENSITIVE_ORDER","metadataId":"92dac75d93e24bd1b97a90ad537d3869"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600838836227', N'guns', N'guns$position_view$add_view', N'职位管理-首页-视图', N'guns', N'PositionViewController', N'addView', N'PositionView', N'职位管理相关的界面渲染', N'172.27.128.1', N'Y', N'/view/position/addView', N'GET', N'Y', N'Y', NULL, N'[]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Comparator","fieldName":"CASE_INSENSITIVE_ORDER","metadataId":"0a4560f0dca0410a90b443d4624fadee"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"ObjectStreamField[]","fieldName":"serialPersistentFields","metadataId":"7d1e4fb067fb4b4d8ecdc0a8022ea648"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"long","fieldName":"serialVersionUID","metadataId":"eb02f33e78da4ed284e881b8649a708b"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"int","fieldName":"hash","metadataId":"bc18651baecf429e97dcf40c26aee25a"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"char[]","fieldName":"value","metadataId":"1fac7164e892487dadf952fb15f69c35"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600838836228', N'guns', N'guns$position_view$index_view', N'职位管理-首页-视图', N'guns', N'PositionViewController', N'indexView', N'PositionView', N'职位管理相关的界面渲染', N'172.27.128.1', N'Y', N'/view/position', N'GET', N'Y', N'Y', NULL, N'[]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"long","fieldName":"serialVersionUID","metadataId":"6d993ab2b11840bfab699b6d548aab70"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"int","fieldName":"hash","metadataId":"79d9e2f8b32a4e419c61b91a252bb2a4"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"char[]","fieldName":"value","metadataId":"3c9a1d8913ad44c5ac3020d8b0668dcc"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"ObjectStreamField[]","fieldName":"serialPersistentFields","metadataId":"de9951db242f4733abafe1e0ca0b0632"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Comparator","fieldName":"CASE_INSENSITIVE_ORDER","metadataId":"2d279dfbc94f4801a964273c866ef911"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600838836229', N'guns', N'guns$position_view$edit_view', N'职位管理-首页-视图', N'guns', N'PositionViewController', N'editView', N'PositionView', N'职位管理相关的界面渲染', N'172.27.128.1', N'Y', N'/view/position/editView', N'GET', N'Y', N'Y', NULL, N'[]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"long","fieldName":"serialVersionUID","metadataId":"e4671915cdce451ea2a8852b8efbf5ba"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"int","fieldName":"hash","metadataId":"39236a1371a54abdbe1ff832a079912e"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"ObjectStreamField[]","fieldName":"serialPersistentFields","metadataId":"655d55a3aadd466f9ea9dfa5e8017a83"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"char[]","fieldName":"value","metadataId":"06a17eae7484452d9f5a847d82c630d3"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Comparator","fieldName":"CASE_INSENSITIVE_ORDER","metadataId":"1e6e834c1da5445d9d02c95c7713ee9b"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600838836230', N'guns', N'guns$user_translation$get_all_languages', N'获取所有的多语言类型编码', N'guns', N'UserTranslationController', N'getAllLanguages', N'UserTranslation', N'用户多语言信息控制器', N'172.27.128.1', N'N', N'/i18n/getAllLanguages', N'GET', N'Y', N'N', NULL, N'[]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"success","metadataId":"e0e2b4017dd743ccb77a23cc1bf71522"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Object","fieldName":"data","metadataId":"015571a4c95a422f819f96071bbc9e90"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"message","metadataId":"802e99a1594847ed9938a64e88ff37f1"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"code","metadataId":"9c0f54cb0b9c42ebacce95a49ea9e6a3"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600838836231', N'guns', N'guns$user_translation$change_user_translation', N'修改当前用户的多语言配置', N'guns', N'UserTranslationController', N'changeUserTranslation', N'UserTranslation', N'用户多语言信息控制器', N'172.27.128.1', N'N', N'/i18n/changeUserTranslation', N'POST', N'Y', N'N', N'Set["changeUserLanguage"]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"tranCode","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["tranCode不能为空"],"edit":Set["tranCode不能为空"]},"metadataId":"3b2845cbb04846d4a92ef9a63054ce03"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"long","fieldName":"serialVersionUID","metadataId":"18fc298b1aa4477f8018f35b41655282"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"tranValue","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["tranValue不能为空"],"edit":Set["tranValue不能为空"]},"metadataId":"c26aa9f70ce84bdf89990122e0470ba2"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"tranId","groupValidationMessage":{"@type":"java.util.HashMap","edit":Set["tranId不能为空"],"detail":Set["tranId不能为空"],"delete":Set["tranId不能为空"]},"metadataId":"84e4994ce2f345da88de98eba4090136"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"tranName","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["tranName不能为空"],"edit":Set["tranName不能为空"]},"metadataId":"e3bdf75e37e3429ab44c3cbde564554c"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"tranLanguageCode","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["tranLanguageCode不能为空"],"edit":Set["tranLanguageCode不能为空"],"deleteTranLanguage":Set["tranLanguageCode不能为空"],"changeUserLanguage":Set["tranLanguageCode不能为空"]},"metadataId":"8e5f8734314c4b19b4fd92dd6cc20a54"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"dictId","groupValidationMessage":{"@type":"java.util.HashMap","deleteTranLanguage":Set["字典id"]},"metadataId":"e5a45a48fa7142a48195590ca98c2c1b"}]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"success","metadataId":"0eb363fbf5e241549ea90a558dbe4ad5"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"message","metadataId":"a2ff7e0f582a405b98427991f010c82a"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Object","fieldName":"data","metadataId":"8f4c731ddbde442fad69a75aec66e38b"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"code","metadataId":"d7aac95e4d204deab7e79678c649844c"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600847224834', N'guns', N'guns$user_translation$get_user_translation', N'获取当前用户的多语言字典', N'guns', N'UserTranslationController', N'getUserTranslation', N'UserTranslation', N'用户多语言信息控制器', N'172.27.128.1', N'N', N'/i18n/getUserTranslation', N'GET', N'Y', N'N', NULL, N'[]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"success","metadataId":"dce8f73ed2314e7b91228a3e35bf75e2"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"message","metadataId":"6b6fe8d1a3f04ca3b801a948368b4244"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Object","fieldName":"data","metadataId":"913effe66f5c45b09442d0f39a8877ac"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"code","metadataId":"92e154a3939c4b70b0fad650256caebb"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600847224835', N'guns', N'guns$translation$delete', N'新增多语言配置', N'guns', N'TranslationController', N'delete', N'Translation', N'多语言接口控制器', N'172.27.128.1', N'N', N'/i18n/delete', N'POST', N'Y', N'Y', N'Set["delete"]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"tranLanguageCode","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["tranLanguageCode不能为空"],"edit":Set["tranLanguageCode不能为空"],"deleteTranLanguage":Set["tranLanguageCode不能为空"],"changeUserLanguage":Set["tranLanguageCode不能为空"]},"metadataId":"15c65c8a4b324cc5a72a8cb65e5f61c8"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"long","fieldName":"serialVersionUID","metadataId":"e9a908b7cd1449cbac6c7f9a08d1ee14"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"tranId","groupValidationMessage":{"@type":"java.util.HashMap","edit":Set["tranId不能为空"],"detail":Set["tranId不能为空"],"delete":Set["tranId不能为空"]},"metadataId":"e44c2f497c7c4be0a779a4c3147ce3c1"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"tranValue","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["tranValue不能为空"],"edit":Set["tranValue不能为空"]},"metadataId":"7f86b7b8ecc5478d96162c82bdb25af4"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"tranName","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["tranName不能为空"],"edit":Set["tranName不能为空"]},"metadataId":"cd8459d330794d2f88f0c0ef4685def6"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"tranCode","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["tranCode不能为空"],"edit":Set["tranCode不能为空"]},"metadataId":"f2467b85b9a443ebb4d2f50350a55379"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"dictId","groupValidationMessage":{"@type":"java.util.HashMap","deleteTranLanguage":Set["字典id"]},"metadataId":"7526b8e1cd0f452cb03fe8d611c913bc"}]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"success","metadataId":"6b935432a19a4f3c8c54f1a81dbdb0be"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"message","metadataId":"06e4fc0c09d849959f6b17cbaa70660a"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Object","fieldName":"data","metadataId":"2797816786fc42788fb8354e315fca4f"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"code","metadataId":"569956cac1e3425f84643c1ed86147e3"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600847224836', N'guns', N'guns$translation$add', N'新增多语言配置', N'guns', N'TranslationController', N'add', N'Translation', N'多语言接口控制器', N'172.27.128.1', N'N', N'/i18n/add', N'POST', N'Y', N'Y', N'Set["add"]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"long","fieldName":"serialVersionUID","metadataId":"02109a23b66b4610a03026eb9ab891e6"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"tranCode","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["tranCode不能为空"],"edit":Set["tranCode不能为空"]},"metadataId":"222ba33ea59d41ac90dd0c8dddf8902c"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"dictId","groupValidationMessage":{"@type":"java.util.HashMap","deleteTranLanguage":Set["字典id"]},"metadataId":"26cc78273a164cf6a063840168a91ba9"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"tranName","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["tranName不能为空"],"edit":Set["tranName不能为空"]},"metadataId":"f0d6172cbfbc4023b52dfcf76c9bef9f"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"tranId","groupValidationMessage":{"@type":"java.util.HashMap","edit":Set["tranId不能为空"],"detail":Set["tranId不能为空"],"delete":Set["tranId不能为空"]},"metadataId":"3ae63677cd8d444786db189ff276fba9"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"tranValue","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["tranValue不能为空"],"edit":Set["tranValue不能为空"]},"metadataId":"4adb241bc9444a849eddb464d2824ea2"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"tranLanguageCode","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["tranLanguageCode不能为空"],"edit":Set["tranLanguageCode不能为空"],"deleteTranLanguage":Set["tranLanguageCode不能为空"],"changeUserLanguage":Set["tranLanguageCode不能为空"]},"metadataId":"6d73320652f0438398a5c0e5f53ece6a"}]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"success","metadataId":"74244973f3b24b399ddadd910db6958d"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"code","metadataId":"56fb4e4861644d7486775fd459745f44"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"message","metadataId":"f05b5624a2cf4990b6378aaf75dc4ccd"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Object","fieldName":"data","metadataId":"fd7bfc2a7f8d4699b18c4520892c7bc6"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600847224837', N'guns', N'guns$translation$detail', N'新增多语言配置', N'guns', N'TranslationController', N'detail', N'Translation', N'多语言接口控制器', N'172.27.128.1', N'N', N'/i18n/detail', N'GET', N'Y', N'Y', N'Set["detail"]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"tranId","groupValidationMessage":{"@type":"java.util.HashMap","edit":Set["tranId不能为空"],"detail":Set["tranId不能为空"],"delete":Set["tranId不能为空"]},"metadataId":"e6a5275ac13b4a6b890204fd6f9f747c"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"tranCode","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["tranCode不能为空"],"edit":Set["tranCode不能为空"]},"metadataId":"a872345fbf724471a9f86e5c94ec9e7e"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"tranLanguageCode","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["tranLanguageCode不能为空"],"edit":Set["tranLanguageCode不能为空"],"deleteTranLanguage":Set["tranLanguageCode不能为空"],"changeUserLanguage":Set["tranLanguageCode不能为空"]},"metadataId":"5ff4946bd0f545eba38f8366a830dc5c"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"dictId","groupValidationMessage":{"@type":"java.util.HashMap","deleteTranLanguage":Set["字典id"]},"metadataId":"304a0570acb14f6e9182d59bbcb5e5de"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"long","fieldName":"serialVersionUID","metadataId":"0fc6b1d62b3542dc9b9477394ad27e36"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"tranName","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["tranName不能为空"],"edit":Set["tranName不能为空"]},"metadataId":"9d37536a9cd343ee9f0cc61a95a7ac26"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"tranValue","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["tranValue不能为空"],"edit":Set["tranValue不能为空"]},"metadataId":"ee19047b237b42e4af408b887a025418"}]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"code","metadataId":"cbf234e14bf94bbe9297359413c7d0a6"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"message","metadataId":"b5bc147491d644a3be3c752565ff5cda"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"success","metadataId":"705a14c94a0242afb3989778bc399114"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Object","fieldName":"data","metadataId":"a672c27e18084a9eab3578c63d59567e"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600847224838', N'guns', N'guns$translation$page', N'新增多语言配置', N'guns', N'TranslationController', N'page', N'Translation', N'多语言接口控制器', N'172.27.128.1', N'N', N'/i18n/page', N'GET', N'Y', N'Y', NULL, N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"tranLanguageCode","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["tranLanguageCode不能为空"],"edit":Set["tranLanguageCode不能为空"],"deleteTranLanguage":Set["tranLanguageCode不能为空"],"changeUserLanguage":Set["tranLanguageCode不能为空"]},"metadataId":"f07cf7de2d6048d8b842d57a34750138"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"tranCode","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["tranCode不能为空"],"edit":Set["tranCode不能为空"]},"metadataId":"263cf3bfe81e45048a701e13644eadad"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"tranName","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["tranName不能为空"],"edit":Set["tranName不能为空"]},"metadataId":"157783bfdc2c46cc8e948bc4df26a342"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"long","fieldName":"serialVersionUID","metadataId":"3bfb00b32d6f413c854cca0eb1137efb"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"dictId","groupValidationMessage":{"@type":"java.util.HashMap","deleteTranLanguage":Set["字典id"]},"metadataId":"a966498859794aa8b7f7e4740a40f22b"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"tranValue","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["tranValue不能为空"],"edit":Set["tranValue不能为空"]},"metadataId":"027a40d5ffae4a22b627ac6b80aab3ff"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"tranId","groupValidationMessage":{"@type":"java.util.HashMap","edit":Set["tranId不能为空"],"detail":Set["tranId不能为空"],"delete":Set["tranId不能为空"]},"metadataId":"bfc2d51ae1664c32a4adab33d12034a9"}]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Object","fieldName":"data","metadataId":"b938f888c3d94017a38c14ea18c5d370"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"code","metadataId":"430ebe4d95f14060ac5ff607910fb5ef"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"message","metadataId":"45cc78f466524fc9a47429222d5fad81"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"success","metadataId":"4ff88385fa084e759b6c54651e6bb9fd"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600855613441', N'guns', N'guns$translation$edit', N'新增多语言配置', N'guns', N'TranslationController', N'edit', N'Translation', N'多语言接口控制器', N'172.27.128.1', N'N', N'/i18n/edit', N'POST', N'Y', N'Y', N'Set["edit"]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"dictId","groupValidationMessage":{"@type":"java.util.HashMap","deleteTranLanguage":Set["字典id"]},"metadataId":"30ce63d846724ec28db0b6688446ed4e"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"tranId","groupValidationMessage":{"@type":"java.util.HashMap","edit":Set["tranId不能为空"],"detail":Set["tranId不能为空"],"delete":Set["tranId不能为空"]},"metadataId":"7e55ca0843054c4d9d9e44dc2eaed3f6"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"long","fieldName":"serialVersionUID","metadataId":"81631ac1636e4cc4bda7598b63a33d7c"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"tranName","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["tranName不能为空"],"edit":Set["tranName不能为空"]},"metadataId":"67dd9b8116ba472bb770f1900cb177d9"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"tranValue","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["tranValue不能为空"],"edit":Set["tranValue不能为空"]},"metadataId":"01407eb3164e4bda97d8a5c3b3058491"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"tranLanguageCode","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["tranLanguageCode不能为空"],"edit":Set["tranLanguageCode不能为空"],"deleteTranLanguage":Set["tranLanguageCode不能为空"],"changeUserLanguage":Set["tranLanguageCode不能为空"]},"metadataId":"8bb556b4f0b243e78a16a38be9ae39fa"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"tranCode","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["tranCode不能为空"],"edit":Set["tranCode不能为空"]},"metadataId":"ed931dbfd81741268e493b3cbc0e8c54"}]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Object","fieldName":"data","metadataId":"6f26d627e7164dacbc938fb82e935c92"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"message","metadataId":"ca47961637a84a3580a5a9c24f43130e"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"success","metadataId":"c90c0db23e0044d78aafcfb69c638df9"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"code","metadataId":"fc056ff10f2542a1916080b0c1ee6ba5"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600855613442', N'guns', N'guns$translation$delete_tran_language', N'删除某个语种', N'guns', N'TranslationController', N'deleteTranLanguage', N'Translation', N'多语言接口控制器', N'172.27.128.1', N'N', N'/i18n/deleteTranLanguage', N'POST', N'Y', N'Y', N'Set["deleteTranLanguage"]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"tranValue","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["tranValue不能为空"],"edit":Set["tranValue不能为空"]},"metadataId":"1baf0fd63211497288072b6549b686ee"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"tranId","groupValidationMessage":{"@type":"java.util.HashMap","edit":Set["tranId不能为空"],"detail":Set["tranId不能为空"],"delete":Set["tranId不能为空"]},"metadataId":"2c15eb882c434c9686fe309c300f8002"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"tranCode","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["tranCode不能为空"],"edit":Set["tranCode不能为空"]},"metadataId":"4284f3af43e64a068b068245277f24c4"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"dictId","groupValidationMessage":{"@type":"java.util.HashMap","deleteTranLanguage":Set["字典id"]},"metadataId":"b59cf3b8ee06454abad6611944af7795"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"tranName","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["tranName不能为空"],"edit":Set["tranName不能为空"]},"metadataId":"fc00e6e6f23b4a26a72125358f2c2331"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"tranLanguageCode","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["tranLanguageCode不能为空"],"edit":Set["tranLanguageCode不能为空"],"deleteTranLanguage":Set["tranLanguageCode不能为空"],"changeUserLanguage":Set["tranLanguageCode不能为空"]},"metadataId":"c66103281e3a40b6ae27fa765275af77"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"long","fieldName":"serialVersionUID","metadataId":"e7d863bb16ca4bf388986358f71ba33f"}]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"success","metadataId":"71bcfe264563465ab9b7352ac5e41adf"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"code","metadataId":"887ff2fe550742e5bf97a0264b143bd6"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"message","metadataId":"68631eec0d284d64b5b9b398400baf88"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Object","fieldName":"data","metadataId":"878b19844afd44be876e44bb04b0e0b6"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600855613443', N'guns', N'guns$index_view$lock', N'锁屏界面', N'guns', N'IndexViewController', N'lock', N'IndexView', N'首页相关的界面渲染', N'172.27.128.1', N'Y', N'/view/lock', N'GET', N'Y', N'N', NULL, N'[]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"int","fieldName":"hash","metadataId":"f751abe0dc9f49b581b65bc15cb5c200"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"long","fieldName":"serialVersionUID","metadataId":"74fcffd18bc34bddab92d470205acc40"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"ObjectStreamField[]","fieldName":"serialPersistentFields","metadataId":"3e19276075ee4f06887b284d6b6c8cbb"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Comparator","fieldName":"CASE_INSENSITIVE_ORDER","metadataId":"dea974259ebf434d9f483a92096ad38b"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"char[]","fieldName":"value","metadataId":"2b48d018ce0c48d0b8fe1cf0ce0c240d"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600864002050', N'guns', N'guns$index_view$personal', N'个人中心界面', N'guns', N'IndexViewController', N'personal', N'IndexView', N'首页相关的界面渲染', N'172.27.128.1', N'Y', N'/view/personal', N'GET', N'Y', N'N', NULL, N'[]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"int","fieldName":"hash","metadataId":"9d9dc32f52f344da9fa2579f2bd8b05b"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"ObjectStreamField[]","fieldName":"serialPersistentFields","metadataId":"4c280808dd584c19a8177a6b09756511"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"long","fieldName":"serialVersionUID","metadataId":"aedb6161781d472b861890a29a73a61b"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"char[]","fieldName":"value","metadataId":"b5575c49753f447fbddfe2213f70c5d8"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Comparator","fieldName":"CASE_INSENSITIVE_ORDER","metadataId":"3b1b4ac2f7f94ec3bba9eaf8a9a421db"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600864002051', N'guns', N'guns$index_view$theme', N'主题切换界面', N'guns', N'IndexViewController', N'theme', N'IndexView', N'首页相关的界面渲染', N'172.27.128.1', N'Y', N'/view/theme', N'GET', N'Y', N'N', NULL, N'[]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"long","fieldName":"serialVersionUID","metadataId":"db4f380808b14500b8cefe873cc056df"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"ObjectStreamField[]","fieldName":"serialPersistentFields","metadataId":"a36f11c2c72a485eb4c131097a3b2f6c"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"char[]","fieldName":"value","metadataId":"cbaae8b9049d4982a0a4531d9bf86830"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Comparator","fieldName":"CASE_INSENSITIVE_ORDER","metadataId":"4c780499b60d4cc69560ceb461c97a29"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"int","fieldName":"hash","metadataId":"fe1d909b71ea46b2b05dbfc8fb5559b9"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600864002052', N'guns', N'guns$index_view$change_password', N'修改密码界面', N'guns', N'IndexViewController', N'changePassword', N'IndexView', N'首页相关的界面渲染', N'172.27.128.1', N'Y', N'/view/changePassword', N'GET', N'Y', N'N', NULL, N'[]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"int","fieldName":"hash","metadataId":"92368285520742c396c8c655b3e1a896"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"long","fieldName":"serialVersionUID","metadataId":"d4353f8d9f0a47c0ac94ea31f3f8d725"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"ObjectStreamField[]","fieldName":"serialPersistentFields","metadataId":"a29c3df3280341f8836c6f4eeb58b6e0"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"char[]","fieldName":"value","metadataId":"7529e03ea63b4b1ca1caac6c93748e85"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Comparator","fieldName":"CASE_INSENSITIVE_ORDER","metadataId":"6e386cb8df444f449548461db646f4de"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600864002053', N'guns', N'guns$index_view$index_view', N'首页界面', N'guns', N'IndexViewController', N'indexView', N'IndexView', N'首页相关的界面渲染', N'172.27.128.1', N'Y', N'/', N'GET', N'N', N'N', NULL, N'[]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"long","fieldName":"serialVersionUID","metadataId":"12a1dbd3321d4302b07765b81a357bcd"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"ObjectStreamField[]","fieldName":"serialPersistentFields","metadataId":"a9c362cec31d490fb5f0d208b7951f56"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"char[]","fieldName":"value","metadataId":"a60285d7418c4b7b8fe870ab656df817"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Comparator","fieldName":"CASE_INSENSITIVE_ORDER","metadataId":"7734b522747145999ff961b6f6123fbb"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"int","fieldName":"hash","metadataId":"21cac4e41fcf4865a249d9546a7554eb"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600864002054', N'guns', N'guns$error_view$error_page_info', N'跳转到session超时页面', N'guns', N'ErrorViewController', N'errorPageInfo', N'ErrorView', N'错误页面的跳转', N'172.27.128.1', N'Y', N'/view/global/sessionError', N'GET', N'N', N'N', NULL, N'[]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"int","fieldName":"hash","metadataId":"039dd5258c454b1cb976d1773c790eb6"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Comparator","fieldName":"CASE_INSENSITIVE_ORDER","metadataId":"f120a42d1e68489794e45fd8c8a0907e"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"char[]","fieldName":"value","metadataId":"bb8c210179654cd0a863107695728ea3"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"long","fieldName":"serialVersionUID","metadataId":"f256c7cfbe894e5394745fe4b599adbd"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"ObjectStreamField[]","fieldName":"serialPersistentFields","metadataId":"833f3c1f7018402d8218d8683f5e76da"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600872390657', N'guns', N'guns$sys_notice$delete', N'删除通知管理', N'guns', N'SysNoticeController', N'delete', N'SysNotice', N'通知管理', N'172.27.128.1', N'N', N'/sysNotice/delete', N'POST', N'Y', N'Y', N'Set["delete"]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"noticeId","groupValidationMessage":{"@type":"java.util.HashMap","edit":Set["noticeId不能为空"],"detail":Set["noticeId不能为空"],"delete":Set["noticeId不能为空"]},"metadataId":"a8a09bd2c75e45efbbe2867be3cc3026"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["JsonFormat","NotNull"],"fieldClassType":"Date","fieldName":"noticeBeginTime","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["通知开始时间不能为空"],"edit":Set["通知开始时间不能为空"]},"metadataId":"5d3dacc19f5743e1a0cd5e30af5ccf36"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"priorityLevel","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["通知优先级不能为空"],"edit":Set["通知优先级不能为空"]},"metadataId":"19a6621e067f461189b9ba7a9a51db3f"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"noticeContent","metadataId":"f8b008d6411e4bd7b6fc8d9b52b1b3f9"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"noticeTitle","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["通知标题不能为空"],"edit":Set["通知标题不能为空"]},"metadataId":"fc749b16a0b34f75aa94989a3f6ab6ca"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"noticeSummary","metadataId":"c46873a37bfc4437b68f046c639a8c86"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["JsonFormat","NotNull"],"fieldClassType":"Date","fieldName":"noticeEndTime","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["通知开始时间不能为空"],"edit":Set["通知开始时间不能为空"]},"metadataId":"5235b6a8ac5c447c92bec6d9f44b0541"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"noticeScope","metadataId":"22af28704e6a43c58040956d8fb7c268"}]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Object","fieldName":"data","metadataId":"441e68fcc58042db980e8925410bf8d4"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"success","metadataId":"deb8258cb2d54d4dae64f8333e680a3c"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"message","metadataId":"589be78e92074fb8b5a2212664b8aede"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"code","metadataId":"139eaa4e65444f96b6570c4a1ad99678"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600872390658', N'guns', N'guns$sys_notice$edit', N'编辑通知管理', N'guns', N'SysNoticeController', N'edit', N'SysNotice', N'通知管理', N'172.27.128.1', N'N', N'/sysNotice/edit', N'POST', N'Y', N'Y', N'Set["edit"]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["JsonFormat","NotNull"],"fieldClassType":"Date","fieldName":"noticeEndTime","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["通知开始时间不能为空"],"edit":Set["通知开始时间不能为空"]},"metadataId":"90d6820ed51e4700ba8a70c92adc5935"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"priorityLevel","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["通知优先级不能为空"],"edit":Set["通知优先级不能为空"]},"metadataId":"30e04da154c34726a86ce8fe356ec7b5"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["JsonFormat","NotNull"],"fieldClassType":"Date","fieldName":"noticeBeginTime","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["通知开始时间不能为空"],"edit":Set["通知开始时间不能为空"]},"metadataId":"f8eb10ddc1ba4a8a92e2b8a142e57c86"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"noticeContent","metadataId":"8af54cc7561a4e469940da87da9da185"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"noticeTitle","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["通知标题不能为空"],"edit":Set["通知标题不能为空"]},"metadataId":"85a5d811e79d4edd8e588e98f801bc22"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"noticeScope","metadataId":"053937cc38104670aa5164d55aaa4cca"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"noticeId","groupValidationMessage":{"@type":"java.util.HashMap","edit":Set["noticeId不能为空"],"detail":Set["noticeId不能为空"],"delete":Set["noticeId不能为空"]},"metadataId":"c1948431ecd448c18c82f02e81563bbf"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"noticeSummary","metadataId":"a2aa0c41868643c5868d42aa81e89cde"}]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Object","fieldName":"data","metadataId":"5c44178c85d14f5f82784cfdd0d3f0e3"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"message","metadataId":"92fb6791a2b149b9aa4f620e13242946"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"code","metadataId":"a8eb7532fe0f4247a17ad66b6e7ca2b2"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"success","metadataId":"4704e12d04ca4c4ba2b01511ff2a6680"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600872390659', N'guns', N'guns$sys_notice$list', N'通知管理列表', N'guns', N'SysNoticeController', N'list', N'SysNotice', N'通知管理', N'172.27.128.1', N'N', N'/sysNotice/list', N'GET', N'Y', N'Y', NULL, N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"noticeScope","metadataId":"6812beb4750b4bceb3b3ce855d7a7b05"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["JsonFormat","NotNull"],"fieldClassType":"Date","fieldName":"noticeEndTime","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["通知开始时间不能为空"],"edit":Set["通知开始时间不能为空"]},"metadataId":"b47e298776ab48f18d8250e1ac33b72b"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"noticeContent","metadataId":"6332eeed38514a6c9e33e205c88d29b5"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"noticeTitle","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["通知标题不能为空"],"edit":Set["通知标题不能为空"]},"metadataId":"be2da20390c94fe99d67f163c7364e29"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"noticeSummary","metadataId":"541ae109d7ba4782be6b58d6594472d8"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"noticeId","groupValidationMessage":{"@type":"java.util.HashMap","edit":Set["noticeId不能为空"],"detail":Set["noticeId不能为空"],"delete":Set["noticeId不能为空"]},"metadataId":"afb0728b95314fa8941ee39f2c7489d4"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"priorityLevel","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["通知优先级不能为空"],"edit":Set["通知优先级不能为空"]},"metadataId":"612f0ced8ea44e91b6d93ab6be0bb5ba"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["JsonFormat","NotNull"],"fieldClassType":"Date","fieldName":"noticeBeginTime","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["通知开始时间不能为空"],"edit":Set["通知开始时间不能为空"]},"metadataId":"bb49df5bb42c491994384328e5c717be"}]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Object","fieldName":"data","metadataId":"32bde3adff924e5caa5914474064d08b"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"success","metadataId":"45c426b90b5b455ca6ab7a7d661f02f0"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"code","metadataId":"f8146c97f7ad44ceb54eeb273fb48ab0"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"message","metadataId":"e0f32a48d79944548c6495fec12ebe21"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600872390660', N'guns', N'guns$sys_notice$detail', N'查看通知管理', N'guns', N'SysNoticeController', N'detail', N'SysNotice', N'通知管理', N'172.27.128.1', N'N', N'/sysNotice/detail', N'GET', N'Y', N'Y', N'Set["detail"]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"priorityLevel","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["通知优先级不能为空"],"edit":Set["通知优先级不能为空"]},"metadataId":"f129794495274533b47772958b8e7263"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["JsonFormat","NotNull"],"fieldClassType":"Date","fieldName":"noticeEndTime","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["通知开始时间不能为空"],"edit":Set["通知开始时间不能为空"]},"metadataId":"dfe2e57f00ba4c09b75dff9038074d2a"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"noticeContent","metadataId":"979b5e92934c4f6da2d988f5febc9ca5"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"noticeScope","metadataId":"c557c964c3e6456abef19ba18e28b4a9"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"noticeTitle","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["通知标题不能为空"],"edit":Set["通知标题不能为空"]},"metadataId":"1bd774eab6dc465b8aec1eea93115c95"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"noticeSummary","metadataId":"447285d9436d49ae96a6fc650c210b4e"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["JsonFormat","NotNull"],"fieldClassType":"Date","fieldName":"noticeBeginTime","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["通知开始时间不能为空"],"edit":Set["通知开始时间不能为空"]},"metadataId":"d32c880afaeb46379e8b8ad7d2778c80"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"noticeId","groupValidationMessage":{"@type":"java.util.HashMap","edit":Set["noticeId不能为空"],"detail":Set["noticeId不能为空"],"delete":Set["noticeId不能为空"]},"metadataId":"1b75ddf3d4ca40e0941e00b9fea3c26e"}]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Object","fieldName":"data","metadataId":"8476d7647ec74cf6b6da4bdfc5f8cc92"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"code","metadataId":"9f096b05cb4a41669be15013d09713d7"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"message","metadataId":"e77b5337360f4dc3b0b9c6f70fe112fa"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"success","metadataId":"e46cf89352d3476197aae9761933055f"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600880779265', N'guns', N'guns$sys_notice$add', N'添加通知管理', N'guns', N'SysNoticeController', N'add', N'SysNotice', N'通知管理', N'172.27.128.1', N'N', N'/sysNotice/add', N'POST', N'Y', N'Y', N'Set["add"]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"noticeContent","metadataId":"2d17904711154a26a283c75785c05401"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"noticeId","groupValidationMessage":{"@type":"java.util.HashMap","edit":Set["noticeId不能为空"],"detail":Set["noticeId不能为空"],"delete":Set["noticeId不能为空"]},"metadataId":"c280744047bf429ead97b148082285f0"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"noticeTitle","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["通知标题不能为空"],"edit":Set["通知标题不能为空"]},"metadataId":"5bba8adb757847e187016ea0940de646"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["JsonFormat","NotNull"],"fieldClassType":"Date","fieldName":"noticeBeginTime","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["通知开始时间不能为空"],"edit":Set["通知开始时间不能为空"]},"metadataId":"a54f9a40d7044327aa1267ecda467b65"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"noticeSummary","metadataId":"e7886ab5b4a24048a4b8077548807dad"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"priorityLevel","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["通知优先级不能为空"],"edit":Set["通知优先级不能为空"]},"metadataId":"8b5ed5f20e1044c2818aea6fe6e4e29a"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["JsonFormat","NotNull"],"fieldClassType":"Date","fieldName":"noticeEndTime","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["通知开始时间不能为空"],"edit":Set["通知开始时间不能为空"]},"metadataId":"0c1ff89d52f2478595c2f6ca95f4a1e7"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"noticeScope","metadataId":"2274363420fb43f9a3100734e73e863f"}]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Object","fieldName":"data","metadataId":"3c760edaddcc4aa990fe88830777f572"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"success","metadataId":"747681e78e3345618df80a6a0432fd91"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"code","metadataId":"4c72b974c0b94b888b2dc7a6f445a46b"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"message","metadataId":"6bc1a1a569af46e98016dd9467233f2d"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO

INSERT INTO [dbo].[sys_resource]  VALUES (N'1385258600880779266', N'guns', N'guns$sys_notice$page', N'查询通知管理', N'guns', N'SysNoticeController', N'page', N'SysNotice', N'通知管理', N'172.27.128.1', N'N', N'/sysNotice/page', N'GET', N'Y', N'Y', NULL, N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["JsonFormat","NotNull"],"fieldClassType":"Date","fieldName":"noticeEndTime","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["通知开始时间不能为空"],"edit":Set["通知开始时间不能为空"]},"metadataId":"5d715827547e4aefa25c4f3e6898ae05"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"noticeContent","metadataId":"69dc583723544cba97d2ebd99f5e5246"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"noticeSummary","metadataId":"2485f4c53ce2437a81953dabab3b4cf1"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"priorityLevel","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["通知优先级不能为空"],"edit":Set["通知优先级不能为空"]},"metadataId":"adf17ffd06a7408e93af235883a8dcb1"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotBlank"],"fieldClassType":"String","fieldName":"noticeTitle","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["通知标题不能为空"],"edit":Set["通知标题不能为空"]},"metadataId":"22efe873460e4a93bfe8ab7b1b353457"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["NotNull"],"fieldClassType":"Long","fieldName":"noticeId","groupValidationMessage":{"@type":"java.util.HashMap","edit":Set["noticeId不能为空"],"detail":Set["noticeId不能为空"],"delete":Set["noticeId不能为空"]},"metadataId":"10aebb85664a49a8a41bf8f9e593a170"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","annotations":Set["JsonFormat","NotNull"],"fieldClassType":"Date","fieldName":"noticeBeginTime","groupValidationMessage":{"@type":"java.util.HashMap","add":Set["通知开始时间不能为空"],"edit":Set["通知开始时间不能为空"]},"metadataId":"1f5a85d8673a42658dd88de57e5f04d2"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"noticeScope","metadataId":"162b5109572c474a8c7d45554e6e54d6"}]', N'Set[{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Object","fieldName":"data","metadataId":"b792e538b9174bc5ae681e7637c7bcf0"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"code","metadataId":"cfda7de01cfd4cbdb09e803dcf922a2b"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"String","fieldName":"message","metadataId":"2b2f0dc5efa64d5f88668df7a58ad278"},{"@type":"cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata","fieldClassType":"Boolean","fieldName":"success","metadataId":"85532fe307884044ab72d2088a895208"}]', N'-1', N'2021-04-22 23:46:02.0000000', NULL, NULL)
GO


-- ----------------------------
-- Table structure for sys_role
-- ----------------------------
IF EXISTS (SELECT * FROM sys.all_objects WHERE object_id = OBJECT_ID(N'[dbo].[sys_role]') AND type IN ('U'))
	DROP TABLE [dbo].[sys_role]
GO

CREATE TABLE [dbo].[sys_role] (
  [role_id] bigint  NOT NULL,
  [role_name] nvarchar(100) COLLATE Chinese_PRC_CI_AS  NOT NULL,
  [role_code] nvarchar(100) COLLATE Chinese_PRC_CI_AS  NOT NULL,
  [role_sort] decimal(10,2)  NOT NULL,
  [data_scope_type] tinyint  NOT NULL,
  [status_flag] tinyint  NOT NULL,
  [remark] nvarchar(255) COLLATE Chinese_PRC_CI_AS  NULL,
  [del_flag] nchar(1) COLLATE Chinese_PRC_CI_AS  NOT NULL,
  [create_time] datetime2(7)  NULL,
  [create_user] bigint  NULL,
  [update_time] datetime2(7)  NULL,
  [update_user] bigint  NULL,
  [role_system_flag] nchar(1) COLLATE Chinese_PRC_CI_AS  NULL,
  [role_type_code] nvarchar(255) COLLATE Chinese_PRC_CI_AS  NULL
)
GO

ALTER TABLE [dbo].[sys_role] SET (LOCK_ESCALATION = TABLE)
GO

EXEC sp_addextendedproperty
'MS_Description', N'主键id',
'SCHEMA', N'dbo',
'TABLE', N'sys_role',
'COLUMN', N'role_id'
GO

EXEC sp_addextendedproperty
'MS_Description', N'角色名称',
'SCHEMA', N'dbo',
'TABLE', N'sys_role',
'COLUMN', N'role_name'
GO

EXEC sp_addextendedproperty
'MS_Description', N'角色编码',
'SCHEMA', N'dbo',
'TABLE', N'sys_role',
'COLUMN', N'role_code'
GO

EXEC sp_addextendedproperty
'MS_Description', N'序号',
'SCHEMA', N'dbo',
'TABLE', N'sys_role',
'COLUMN', N'role_sort'
GO

EXEC sp_addextendedproperty
'MS_Description', N'数据范围类型：10-仅本人数据，20-本部门数据，30-本部门及以下数据，40-指定部门数据，50-全部数据',
'SCHEMA', N'dbo',
'TABLE', N'sys_role',
'COLUMN', N'data_scope_type'
GO

EXEC sp_addextendedproperty
'MS_Description', N'状态：1-启用，2-禁用',
'SCHEMA', N'dbo',
'TABLE', N'sys_role',
'COLUMN', N'status_flag'
GO

EXEC sp_addextendedproperty
'MS_Description', N'备注',
'SCHEMA', N'dbo',
'TABLE', N'sys_role',
'COLUMN', N'remark'
GO

EXEC sp_addextendedproperty
'MS_Description', N'是否删除：Y-已删除，N-未删除',
'SCHEMA', N'dbo',
'TABLE', N'sys_role',
'COLUMN', N'del_flag'
GO

EXEC sp_addextendedproperty
'MS_Description', N'创建时间',
'SCHEMA', N'dbo',
'TABLE', N'sys_role',
'COLUMN', N'create_time'
GO

EXEC sp_addextendedproperty
'MS_Description', N'创建人',
'SCHEMA', N'dbo',
'TABLE', N'sys_role',
'COLUMN', N'create_user'
GO

EXEC sp_addextendedproperty
'MS_Description', N'更新时间',
'SCHEMA', N'dbo',
'TABLE', N'sys_role',
'COLUMN', N'update_time'
GO

EXEC sp_addextendedproperty
'MS_Description', N'更新人',
'SCHEMA', N'dbo',
'TABLE', N'sys_role',
'COLUMN', N'update_user'
GO

EXEC sp_addextendedproperty
'MS_Description', N'是否是系统角色:Y-是,N-否',
'SCHEMA', N'dbo',
'TABLE', N'sys_role',
'COLUMN', N'role_system_flag'
GO

EXEC sp_addextendedproperty
'MS_Description', N'字典:角色类型',
'SCHEMA', N'dbo',
'TABLE', N'sys_role',
'COLUMN', N'role_type_code'
GO

EXEC sp_addextendedproperty
'MS_Description', N'系统角色',
'SCHEMA', N'dbo',
'TABLE', N'sys_role'
GO


-- ----------------------------
-- Records of sys_role
-- ----------------------------
INSERT INTO [dbo].[sys_role]  VALUES (N'1339550467939639303', N'超级管理员', N'superAdmin', N'1.00', N'50', N'1', N'备注', N'N', N'2020-12-17 20:41:25.0000000', N'-1', N'2020-12-17 20:41:30.0000000', N'-1', N'Y', N'role_system')
GO

INSERT INTO [dbo].[sys_role]  VALUES (N'1339550467939639304', N'普通人员', N'normal', N'2.00', N'10', N'1', NULL, N'N', NULL, NULL, NULL, NULL, N'Y', N'role_system')
GO

INSERT INTO [dbo].[sys_role]  VALUES (N'1339550467939639305', N'C端人员', N'c', N'3.00', N'10', N'1', NULL, N'N', NULL, NULL, NULL, NULL, N'Y', N'role_system')
GO

INSERT INTO [dbo].[sys_role]  VALUES (N'1339550467939639306', N'B端人员', N'b', N'4.00', N'10', N'1', NULL, N'N', NULL, NULL, NULL, NULL, N'Y', N'role_system')
GO


-- ----------------------------
-- Table structure for sys_role_data_scope
-- ----------------------------
IF EXISTS (SELECT * FROM sys.all_objects WHERE object_id = OBJECT_ID(N'[dbo].[sys_role_data_scope]') AND type IN ('U'))
	DROP TABLE [dbo].[sys_role_data_scope]
GO

CREATE TABLE [dbo].[sys_role_data_scope] (
  [role_data_scope_id] bigint  NOT NULL,
  [role_id] bigint  NOT NULL,
  [organization_id] bigint  NOT NULL,
  [create_time] datetime2(7)  NULL,
  [create_user] bigint  NULL,
  [update_time] datetime2(7)  NULL,
  [update_user] bigint  NULL
)
GO

ALTER TABLE [dbo].[sys_role_data_scope] SET (LOCK_ESCALATION = TABLE)
GO

EXEC sp_addextendedproperty
'MS_Description', N'主键',
'SCHEMA', N'dbo',
'TABLE', N'sys_role_data_scope',
'COLUMN', N'role_data_scope_id'
GO

EXEC sp_addextendedproperty
'MS_Description', N'角色id',
'SCHEMA', N'dbo',
'TABLE', N'sys_role_data_scope',
'COLUMN', N'role_id'
GO

EXEC sp_addextendedproperty
'MS_Description', N'机构id',
'SCHEMA', N'dbo',
'TABLE', N'sys_role_data_scope',
'COLUMN', N'organization_id'
GO

EXEC sp_addextendedproperty
'MS_Description', N'创建时间',
'SCHEMA', N'dbo',
'TABLE', N'sys_role_data_scope',
'COLUMN', N'create_time'
GO

EXEC sp_addextendedproperty
'MS_Description', N'创建人',
'SCHEMA', N'dbo',
'TABLE', N'sys_role_data_scope',
'COLUMN', N'create_user'
GO

EXEC sp_addextendedproperty
'MS_Description', N'修改时间',
'SCHEMA', N'dbo',
'TABLE', N'sys_role_data_scope',
'COLUMN', N'update_time'
GO

EXEC sp_addextendedproperty
'MS_Description', N'修改人',
'SCHEMA', N'dbo',
'TABLE', N'sys_role_data_scope',
'COLUMN', N'update_user'
GO

EXEC sp_addextendedproperty
'MS_Description', N'角色数据范围',
'SCHEMA', N'dbo',
'TABLE', N'sys_role_data_scope'
GO


-- ----------------------------
-- Table structure for sys_role_menu
-- ----------------------------
IF EXISTS (SELECT * FROM sys.all_objects WHERE object_id = OBJECT_ID(N'[dbo].[sys_role_menu]') AND type IN ('U'))
	DROP TABLE [dbo].[sys_role_menu]
GO

CREATE TABLE [dbo].[sys_role_menu] (
  [role_menu_id] bigint  NOT NULL,
  [role_id] bigint  NOT NULL,
  [menu_id] bigint  NOT NULL,
  [create_time] datetime2(7)  NULL,
  [create_user] bigint  NULL,
  [update_time] datetime2(7)  NULL,
  [update_user] bigint  NULL
)
GO

ALTER TABLE [dbo].[sys_role_menu] SET (LOCK_ESCALATION = TABLE)
GO

EXEC sp_addextendedproperty
'MS_Description', N'主键',
'SCHEMA', N'dbo',
'TABLE', N'sys_role_menu',
'COLUMN', N'role_menu_id'
GO

EXEC sp_addextendedproperty
'MS_Description', N'角色id',
'SCHEMA', N'dbo',
'TABLE', N'sys_role_menu',
'COLUMN', N'role_id'
GO

EXEC sp_addextendedproperty
'MS_Description', N'菜单id',
'SCHEMA', N'dbo',
'TABLE', N'sys_role_menu',
'COLUMN', N'menu_id'
GO

EXEC sp_addextendedproperty
'MS_Description', N'创建时间',
'SCHEMA', N'dbo',
'TABLE', N'sys_role_menu',
'COLUMN', N'create_time'
GO

EXEC sp_addextendedproperty
'MS_Description', N'创建人',
'SCHEMA', N'dbo',
'TABLE', N'sys_role_menu',
'COLUMN', N'create_user'
GO

EXEC sp_addextendedproperty
'MS_Description', N'修改时间',
'SCHEMA', N'dbo',
'TABLE', N'sys_role_menu',
'COLUMN', N'update_time'
GO

EXEC sp_addextendedproperty
'MS_Description', N'修改人',
'SCHEMA', N'dbo',
'TABLE', N'sys_role_menu',
'COLUMN', N'update_user'
GO

EXEC sp_addextendedproperty
'MS_Description', N'角色菜单关联',
'SCHEMA', N'dbo',
'TABLE', N'sys_role_menu'
GO


-- ----------------------------
-- Records of sys_role_menu
-- ----------------------------
INSERT INTO [dbo].[sys_role_menu]  VALUES (N'1363826117961592834', N'1339550467939639304', N'1339550467939639301', N'2021-02-22 20:21:00.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_menu]  VALUES (N'1363826117965787137', N'1339550467939639304', N'1339550467939639302', N'2021-02-22 20:21:00.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_menu]  VALUES (N'1363826117965787138', N'1339550467939639304', N'1339550467939639303', N'2021-02-22 20:21:00.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_menu]  VALUES (N'1363826117965787139', N'1339550467939639304', N'1339550467939639322', N'2021-02-22 20:21:00.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_menu]  VALUES (N'1363826117965787140', N'1339550467939639304', N'1339550467939639323', N'2021-02-22 20:21:00.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_menu]  VALUES (N'1363826117965787141', N'1339550467939639304', N'1339550467939639324', N'2021-02-22 20:21:00.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_menu]  VALUES (N'1377572412737130498', N'1339550467939639303', N'1339550467939639301', N'2021-04-01 18:43:52.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_menu]  VALUES (N'1377572412745519105', N'1339550467939639303', N'1339550467939639302', N'2021-04-01 18:43:52.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_menu]  VALUES (N'1377572412745519106', N'1339550467939639303', N'1339550467939639303', N'2021-04-01 18:43:52.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_menu]  VALUES (N'1377572412745519107', N'1339550467939639303', N'1339550467939639304', N'2021-04-01 18:43:52.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_menu]  VALUES (N'1377572412745519108', N'1339550467939639303', N'1339550467939639305', N'2021-04-01 18:43:52.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_menu]  VALUES (N'1377572412745519109', N'1339550467939639303', N'1339550467939639307', N'2021-04-01 18:43:52.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_menu]  VALUES (N'1377572412745519110', N'1339550467939639303', N'1339550467939639309', N'2021-04-01 18:43:52.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_menu]  VALUES (N'1377572412745519111', N'1339550467939639303', N'1339550467939639310', N'2021-04-01 18:43:52.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_menu]  VALUES (N'1377572412745519112', N'1339550467939639303', N'1339550467939639311', N'2021-04-01 18:43:52.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_menu]  VALUES (N'1377572412745519113', N'1339550467939639303', N'1339550467939639312', N'2021-04-01 18:43:52.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_menu]  VALUES (N'1377572412745519114', N'1339550467939639303', N'1339550467939639313', N'2021-04-01 18:43:52.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_menu]  VALUES (N'1377572412745519115', N'1339550467939639303', N'1339550467939639314', N'2021-04-01 18:43:52.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_menu]  VALUES (N'1377572412745519116', N'1339550467939639303', N'1339550467939639315', N'2021-04-01 18:43:52.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_menu]  VALUES (N'1377572412745519117', N'1339550467939639303', N'1339550467939639316', N'2021-04-01 18:43:52.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_menu]  VALUES (N'1377572412745519118', N'1339550467939639303', N'1339550467939639317', N'2021-04-01 18:43:52.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_menu]  VALUES (N'1377572412745519119', N'1339550467939639303', N'1339550467939639318', N'2021-04-01 18:43:52.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_menu]  VALUES (N'1377572412753907714', N'1339550467939639303', N'1339550467939639319', N'2021-04-01 18:43:52.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_menu]  VALUES (N'1377572412753907715', N'1339550467939639303', N'1339550467939639320', N'2021-04-01 18:43:52.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_menu]  VALUES (N'1377572412753907716', N'1339550467939639303', N'1339550467939639321', N'2021-04-01 18:43:52.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_menu]  VALUES (N'1377572412753907717', N'1339550467939639303', N'1339550467939639334', N'2021-04-01 18:43:52.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_menu]  VALUES (N'1377572412753907718', N'1339550467939639303', N'1339550467939639335', N'2021-04-01 18:43:52.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_menu]  VALUES (N'1377572412753907719', N'1339550467939639303', N'1339550467939639336', N'2021-04-01 18:43:52.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_menu]  VALUES (N'1377572412753907720', N'1339550467939639303', N'1339550467939639350', N'2021-04-01 18:43:52.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_menu]  VALUES (N'1377572412753907721', N'1339550467939639303', N'1339550467939639351', N'2021-04-01 18:43:52.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_menu]  VALUES (N'1377572412753907722', N'1339550467939639303', N'1339550467939639352', N'2021-04-01 18:43:52.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_menu]  VALUES (N'1377572412753907723', N'1339550467939639303', N'1339550467939639360', N'2021-04-01 18:43:52.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_menu]  VALUES (N'1377572412753907724', N'1339550467939639303', N'1339550467939639361', N'2021-04-01 18:43:52.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_menu]  VALUES (N'1377572412753907725', N'1339550467939639303', N'1339550467939639362', N'2021-04-01 18:43:52.0000000', N'1339550467939639299', NULL, NULL)
GO


-- ----------------------------
-- Table structure for sys_role_menu_button
-- ----------------------------
IF EXISTS (SELECT * FROM sys.all_objects WHERE object_id = OBJECT_ID(N'[dbo].[sys_role_menu_button]') AND type IN ('U'))
	DROP TABLE [dbo].[sys_role_menu_button]
GO

CREATE TABLE [dbo].[sys_role_menu_button] (
  [role_button_id] bigint  NOT NULL,
  [role_id] bigint  NOT NULL,
  [button_id] bigint  NOT NULL,
  [button_code] nvarchar(255) COLLATE Chinese_PRC_CI_AS  NOT NULL,
  [create_time] datetime2(7)  NULL,
  [create_user] bigint  NULL,
  [update_time] datetime2(7)  NULL,
  [update_user] bigint  NULL
)
GO

ALTER TABLE [dbo].[sys_role_menu_button] SET (LOCK_ESCALATION = TABLE)
GO

EXEC sp_addextendedproperty
'MS_Description', N'主键',
'SCHEMA', N'dbo',
'TABLE', N'sys_role_menu_button',
'COLUMN', N'role_button_id'
GO

EXEC sp_addextendedproperty
'MS_Description', N'角色id',
'SCHEMA', N'dbo',
'TABLE', N'sys_role_menu_button',
'COLUMN', N'role_id'
GO

EXEC sp_addextendedproperty
'MS_Description', N'按钮id',
'SCHEMA', N'dbo',
'TABLE', N'sys_role_menu_button',
'COLUMN', N'button_id'
GO

EXEC sp_addextendedproperty
'MS_Description', N'按钮编码',
'SCHEMA', N'dbo',
'TABLE', N'sys_role_menu_button',
'COLUMN', N'button_code'
GO

EXEC sp_addextendedproperty
'MS_Description', N'创建时间',
'SCHEMA', N'dbo',
'TABLE', N'sys_role_menu_button',
'COLUMN', N'create_time'
GO

EXEC sp_addextendedproperty
'MS_Description', N'创建人',
'SCHEMA', N'dbo',
'TABLE', N'sys_role_menu_button',
'COLUMN', N'create_user'
GO

EXEC sp_addextendedproperty
'MS_Description', N'修改时间',
'SCHEMA', N'dbo',
'TABLE', N'sys_role_menu_button',
'COLUMN', N'update_time'
GO

EXEC sp_addextendedproperty
'MS_Description', N'修改人',
'SCHEMA', N'dbo',
'TABLE', N'sys_role_menu_button',
'COLUMN', N'update_user'
GO

EXEC sp_addextendedproperty
'MS_Description', N'角色按钮关联',
'SCHEMA', N'dbo',
'TABLE', N'sys_role_menu_button'
GO


-- ----------------------------
-- Records of sys_role_menu_button
-- ----------------------------
INSERT INTO [dbo].[sys_role_menu_button]  VALUES (N'1348235720929591297', N'1339550467939639303', N'1347753823522807838', N'BUTTON_ROLE_ADD', N'2021-01-10 19:50:20.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_menu_button]  VALUES (N'1348235720929591298', N'1339550467939639303', N'1347753823522807839', N'BUTTON_ROLE_EDIT', N'2021-01-10 19:50:20.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_menu_button]  VALUES (N'1348235720933785602', N'1339550467939639303', N'1347753823522807840', N'BUTTON_ROLE_DELETE', N'2021-01-10 19:50:20.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_menu_button]  VALUES (N'1348235720933785603', N'1339550467939639303', N'1347753823522807841', N'BUTTON_ROLE_ASSIGN_MENU_BUTTON', N'2021-01-10 19:50:20.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_menu_button]  VALUES (N'1348235720933785604', N'1339550467939639303', N'1347753823522807842', N'BUTTON_ROLE_ASSIGN_RESOURCE', N'2021-01-10 19:50:20.0000000', N'1339550467939639299', NULL, NULL)
GO


-- ----------------------------
-- Table structure for sys_role_resource
-- ----------------------------
IF EXISTS (SELECT * FROM sys.all_objects WHERE object_id = OBJECT_ID(N'[dbo].[sys_role_resource]') AND type IN ('U'))
	DROP TABLE [dbo].[sys_role_resource]
GO

CREATE TABLE [dbo].[sys_role_resource] (
  [role_resource_id] bigint  NOT NULL,
  [role_id] bigint  NOT NULL,
  [resource_code] nvarchar(255) COLLATE Chinese_PRC_CI_AS  NOT NULL,
  [create_time] datetime2(7)  NULL,
  [create_user] bigint  NULL,
  [update_time] datetime2(7)  NULL,
  [update_user] bigint  NULL
)
GO

ALTER TABLE [dbo].[sys_role_resource] SET (LOCK_ESCALATION = TABLE)
GO

EXEC sp_addextendedproperty
'MS_Description', N'主键',
'SCHEMA', N'dbo',
'TABLE', N'sys_role_resource',
'COLUMN', N'role_resource_id'
GO

EXEC sp_addextendedproperty
'MS_Description', N'角色id',
'SCHEMA', N'dbo',
'TABLE', N'sys_role_resource',
'COLUMN', N'role_id'
GO

EXEC sp_addextendedproperty
'MS_Description', N'资源编码',
'SCHEMA', N'dbo',
'TABLE', N'sys_role_resource',
'COLUMN', N'resource_code'
GO

EXEC sp_addextendedproperty
'MS_Description', N'创建时间',
'SCHEMA', N'dbo',
'TABLE', N'sys_role_resource',
'COLUMN', N'create_time'
GO

EXEC sp_addextendedproperty
'MS_Description', N'创建人',
'SCHEMA', N'dbo',
'TABLE', N'sys_role_resource',
'COLUMN', N'create_user'
GO

EXEC sp_addextendedproperty
'MS_Description', N'修改时间',
'SCHEMA', N'dbo',
'TABLE', N'sys_role_resource',
'COLUMN', N'update_time'
GO

EXEC sp_addextendedproperty
'MS_Description', N'修改人',
'SCHEMA', N'dbo',
'TABLE', N'sys_role_resource',
'COLUMN', N'update_user'
GO

EXEC sp_addextendedproperty
'MS_Description', N'角色资源关联',
'SCHEMA', N'dbo',
'TABLE', N'sys_role_resource'
GO


-- ----------------------------
-- Records of sys_role_resource
-- ----------------------------
INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1363832802742673410', N'1339550467939639304', N'guns$sys_notice$delete', N'2021-02-22 20:47:34.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1363832802742673411', N'1339550467939639304', N'guns$sys_notice$edit', N'2021-02-22 20:47:34.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1363832802742673412', N'1339550467939639304', N'guns$sys_notice$list', N'2021-02-22 20:47:34.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1363832802742673413', N'1339550467939639304', N'guns$sys_notice$detail', N'2021-02-22 20:47:34.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1363832802742673414', N'1339550467939639304', N'guns$sys_notice$add', N'2021-02-22 20:47:34.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1363832802742673415', N'1339550467939639304', N'guns$sys_notice$page', N'2021-02-22 20:47:34.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1363832802742673416', N'1339550467939639304', N'guns$notice_view$role_add', N'2021-02-22 20:47:34.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1363832802742673417', N'1339550467939639304', N'guns$notice_view$role_index', N'2021-02-22 20:47:34.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1363832802742673418', N'1339550467939639304', N'guns$notice_view$role_edit', N'2021-02-22 20:47:34.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1363832802742673419', N'1339550467939639304', N'guns$sys_user$get_user_tree', N'2021-02-22 20:47:34.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1363832802751062018', N'1339550467939639304', N'guns$sys_message$detail', N'2021-02-22 20:47:34.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1363832802751062019', N'1339550467939639304', N'guns$sys_message$delete', N'2021-02-22 20:47:34.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1363832802751062020', N'1339550467939639304', N'guns$sys_message$all_message_read_flag', N'2021-02-22 20:47:34.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1363832802751062021', N'1339550467939639304', N'guns$sys_message$send_message', N'2021-02-22 20:47:34.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1363832802751062022', N'1339550467939639304', N'guns$sys_message$page', N'2021-02-22 20:47:34.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1363832802751062023', N'1339550467939639304', N'guns$sys_message$batch_update_read_flag', N'2021-02-22 20:47:34.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1363832802751062024', N'1339550467939639304', N'guns$sys_message$msg_un_read', N'2021-02-22 20:47:34.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1363832802751062025', N'1339550467939639304', N'guns$sys_message$list', N'2021-02-22 20:47:34.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1363832802751062026', N'1339550467939639304', N'guns$web_socket$get_ws_url', N'2021-02-22 20:47:34.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603456081921', N'1339550467939639303', N'guns$api_view$api_index', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603460276226', N'1339550467939639303', N'guns$hr_organization$organization_tree', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603460276227', N'1339550467939639303', N'guns$hr_organization$user_bind_org_scope', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603460276228', N'1339550467939639303', N'guns$hr_organization$update_status', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603460276229', N'1339550467939639303', N'guns$hr_organization$edit', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603468664834', N'1339550467939639303', N'guns$hr_organization$list', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603468664835', N'1339550467939639303', N'guns$hr_organization$detail', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603468664836', N'1339550467939639303', N'guns$hr_organization$page', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603468664837', N'1339550467939639303', N'guns$hr_organization$role_bind_org_scope', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603468664838', N'1339550467939639303', N'guns$hr_organization$role_bind_org_scope_antdv', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603468664839', N'1339550467939639303', N'guns$hr_organization$add', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603468664840', N'1339550467939639303', N'guns$hr_organization$delete', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603472859138', N'1339550467939639303', N'guns$file_view$details', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603472859139', N'1339550467939639303', N'guns$file_view$file_index', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603472859140', N'1339550467939639303', N'guns$menu_view$menu_add', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603472859141', N'1339550467939639303', N'guns$menu_view$menu_edit', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603472859142', N'1339550467939639303', N'guns$menu_view$menu_index', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603472859143', N'1339550467939639303', N'guns$message_view$view', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603472859144', N'1339550467939639303', N'guns$message_view$message', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603472859145', N'1339550467939639303', N'guns$message_view$index_view', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603472859146', N'1339550467939639303', N'guns$timers_view$edit_view', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603472859147', N'1339550467939639303', N'guns$timers_view$add_view', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603472859148', N'1339550467939639303', N'guns$timers_view$index_view', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603472859149', N'1339550467939639303', N'guns$log_manager$delete', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603472859150', N'1339550467939639303', N'guns$log_manager$detail', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603472859151', N'1339550467939639303', N'guns$log_manager$page', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603472859152', N'1339550467939639303', N'guns$log_manager$list', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603481247745', N'1339550467939639303', N'guns$sys_menu_button$batch_delete', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603481247746', N'1339550467939639303', N'guns$sys_menu_button$add', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603481247747', N'1339550467939639303', N'guns$sys_menu_button$delete', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603481247748', N'1339550467939639303', N'guns$sys_menu_button$edit', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603481247749', N'1339550467939639303', N'guns$sys_menu_button$page_list', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603481247750', N'1339550467939639303', N'guns$sys_menu_button$add_system_default_button', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603481247751', N'1339550467939639303', N'guns$sys_menu_button$detail', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603481247752', N'1339550467939639303', N'guns$dict_view$index_view', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603481247753', N'1339550467939639303', N'guns$dict_view$add_view', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603481247754', N'1339550467939639303', N'guns$dict_view$edit_view', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603481247755', N'1339550467939639303', N'guns$dict_view$add_config_view', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603481247756', N'1339550467939639303', N'guns$config_view$index_view', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603481247757', N'1339550467939639303', N'guns$config_view$edit_view', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603481247758', N'1339550467939639303', N'guns$config_view$add_view', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603481247759', N'1339550467939639303', N'guns$sys_role$delete', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603481247760', N'1339550467939639303', N'guns$sys_role$add', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603481247761', N'1339550467939639303', N'guns$sys_role$edit', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603489636353', N'1339550467939639303', N'guns$sys_role$page', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603489636354', N'1339550467939639303', N'guns$sys_role$grant_resource', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603489636355', N'1339550467939639303', N'guns$sys_role$detail', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603489636356', N'1339550467939639303', N'guns$sys_role$grant_data', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603489636357', N'1339550467939639303', N'guns$sys_role$get_role_data_scope', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603489636358', N'1339550467939639303', N'guns$sys_role$grant_menu_and_button', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603489636359', N'1339550467939639303', N'guns$sys_role$drop_down', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603489636360', N'1339550467939639303', N'guns$sys_role$get_role_menus', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603489636361', N'1339550467939639303', N'guns$data_source_view$index_view', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603489636362', N'1339550467939639303', N'guns$data_source_view$add_view', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603489636363', N'1339550467939639303', N'guns$dict$detail', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603489636364', N'1339550467939639303', N'guns$dict$add', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603498024961', N'1339550467939639303', N'guns$dict$get_config_group_page', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603498024962', N'1339550467939639303', N'guns$dict$list', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603498024963', N'1339550467939639303', N'guns$dict$edit', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603498024964', N'1339550467939639303', N'guns$dict$page', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603498024965', N'1339550467939639303', N'guns$dict$get_languages_page', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603498024966', N'1339550467939639303', N'guns$dict$delete', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603498024967', N'1339550467939639303', N'guns$dict$get_dict_tree_list', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603498024968', N'1339550467939639303', N'guns$api$get_resource_detail', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603502219265', N'1339550467939639303', N'guns$api$get_tree', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603502219266', N'1339550467939639303', N'guns$online_user$online_user_list', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603502219267', N'1339550467939639303', N'guns$online_user$remove_session', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603502219268', N'1339550467939639303', N'guns$app_view$app_add', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603502219269', N'1339550467939639303', N'guns$app_view$app_edit', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603502219270', N'1339550467939639303', N'guns$app_view$app_index', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603502219271', N'1339550467939639303', N'guns$test_multi_tran$test_success', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603502219272', N'1339550467939639303', N'guns$test_multi_tran$test_fail', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603502219273', N'1339550467939639303', N'guns$dict_type$edit', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603502219274', N'1339550467939639303', N'guns$dict_type$page', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603502219275', N'1339550467939639303', N'guns$dict_type$update_status', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603502219276', N'1339550467939639303', N'guns$dict_type$detail', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603502219277', N'1339550467939639303', N'guns$dict_type$add', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603502219278', N'1339550467939639303', N'guns$dict_type$get_config_dict_type_detail', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603506413570', N'1339550467939639303', N'guns$dict_type$get_translation_detail', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603506413571', N'1339550467939639303', N'guns$dict_type$delete', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603506413572', N'1339550467939639303', N'guns$dict_type$list', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603506413573', N'1339550467939639303', N'guns$kaptcha$captcha', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603506413574', N'1339550467939639303', N'guns$user_view$forget_view', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603506413575', N'1339550467939639303', N'guns$user_view$role_view', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603506413576', N'1339550467939639303', N'guns$user_view$register_view', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603506413577', N'1339550467939639303', N'guns$user_view$add_view', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603506413578', N'1339550467939639303', N'guns$user_view$index_view', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603506413579', N'1339550467939639303', N'guns$user_view$edit_view', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603506413580', N'1339550467939639303', N'guns$resource$get_lateral_tree_children', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603506413581', N'1339550467939639303', N'guns$resource$page_list', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603506413582', N'1339550467939639303', N'guns$resource$get_menu_resource_list', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603506413583', N'1339550467939639303', N'guns$resource$get_lateral_tree', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603506413584', N'1339550467939639303', N'guns$sys_login_log$page', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603506413585', N'1339550467939639303', N'guns$sys_login_log$detail', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603506413586', N'1339550467939639303', N'guns$sys_login_log$delete_all', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603514802177', N'1339550467939639303', N'guns$dict_type_view$index_view', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603514802178', N'1339550467939639303', N'guns$dict_type_view$edit_view', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603514802179', N'1339550467939639303', N'guns$dict_type_view$add_view', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603514802180', N'1339550467939639303', N'guns$hr_position$detail', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603514802181', N'1339550467939639303', N'guns$hr_position$page', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603514802182', N'1339550467939639303', N'guns$hr_position$update_status', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603514802183', N'1339550467939639303', N'guns$hr_position$delete', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603514802184', N'1339550467939639303', N'guns$hr_position$list', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603514802185', N'1339550467939639303', N'guns$hr_position$batch_delete', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603514802186', N'1339550467939639303', N'guns$hr_position$edit', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603518996481', N'1339550467939639303', N'guns$hr_position$add', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603518996482', N'1339550467939639303', N'guns$monitor_status$get_system_info', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603518996483', N'1339550467939639303', N'guns$sys_menu$edit', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603518996484', N'1339550467939639303', N'guns$sys_menu$add', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603518996485', N'1339550467939639303', N'guns$sys_menu$delete', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603518996486', N'1339550467939639303', N'guns$sys_menu$layui_list', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603518996487', N'1339550467939639303', N'guns$sys_menu$layui_select_parent_menu_tree_list', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603518996488', N'1339550467939639303', N'guns$sys_menu$tree', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603518996489', N'1339550467939639303', N'guns$sys_menu$menu_and_button_tree', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603523190786', N'1339550467939639303', N'guns$sys_menu$get_left_menus_antdv', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603523190787', N'1339550467939639303', N'guns$sys_menu$menu_and_button_tree_children', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603523190788', N'1339550467939639303', N'guns$sys_menu$detail', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603523190789', N'1339550467939639303', N'guns$sys_menu$list', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603523190790', N'1339550467939639303', N'guns$common_view$common_tree_select', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603523190791', N'1339550467939639303', N'guns$sys_message$detail', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603523190792', N'1339550467939639303', N'guns$sys_message$delete', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603523190793', N'1339550467939639303', N'guns$sys_message$all_message_read_flag', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603523190794', N'1339550467939639303', N'guns$sys_message$send_message', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603523190795', N'1339550467939639303', N'guns$sys_message$page', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603531579394', N'1339550467939639303', N'guns$sys_message$batch_update_read_flag', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603531579395', N'1339550467939639303', N'guns$sys_message$msg_un_read', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603531579396', N'1339550467939639303', N'guns$sys_message$list', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603531579397', N'1339550467939639303', N'guns$role_view$role_assign_api', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603531579398', N'1339550467939639303', N'guns$role_view$role_assign_menu_button', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603535773697', N'1339550467939639303', N'guns$role_view$role_index', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603535773698', N'1339550467939639303', N'guns$role_view$role_add', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603535773699', N'1339550467939639303', N'guns$role_view$role_edit', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603535773700', N'1339550467939639303', N'guns$role_view$role_edit_data_scope', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603535773701', N'1339550467939639303', N'guns$dashboard_view$platform', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603535773702', N'1339550467939639303', N'guns$dashboard_view$analyse', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603535773703', N'1339550467939639303', N'guns$log_view$detail_view', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603535773704', N'1339550467939639303', N'guns$log_view$index_view', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603535773705', N'1339550467939639303', N'guns$sys_app$detail', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603535773706', N'1339550467939639303', N'guns$sys_app$delete', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603539968001', N'1339550467939639303', N'guns$sys_app$set_as_default', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603539968002', N'1339550467939639303', N'guns$sys_app$edit', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603539968003', N'1339550467939639303', N'guns$sys_app$add', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603539968004', N'1339550467939639303', N'guns$sys_app$page', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603539968005', N'1339550467939639303', N'guns$sys_app$update_status', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603539968006', N'1339550467939639303', N'guns$sys_app$list', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603539968007', N'1339550467939639303', N'guns$sys_file_info$private_preview', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603539968008', N'1339550467939639303', N'guns$sys_file_info$public_preview', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603544162306', N'1339550467939639303', N'guns$sys_file_info$tinymce_upload', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603544162307', N'1339550467939639303', N'guns$sys_file_info$public_packaging_download', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603544162308', N'1339550467939639303', N'guns$sys_file_info$private_packaging_download', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603544162309', N'1339550467939639303', N'guns$sys_file_info$version_back', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603544162310', N'1339550467939639303', N'guns$sys_file_info$file_info_list_page', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603544162311', N'1339550467939639303', N'guns$sys_file_info$preview_by_bucket_name_object_name', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603544162312', N'1339550467939639303', N'guns$sys_file_info$confirm_replace_file', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603544162313', N'1339550467939639303', N'guns$sys_file_info$get_file_info_list_by_file_ids', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603544162314', N'1339550467939639303', N'guns$sys_file_info$detail', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603544162315', N'1339550467939639303', N'guns$sys_file_info$update', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603544162316', N'1339550467939639303', N'guns$sys_file_info$private_download', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603544162317', N'1339550467939639303', N'guns$sys_file_info$upload', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603544162318', N'1339550467939639303', N'guns$sys_file_info$public_download', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603544162319', N'1339550467939639303', N'guns$sys_file_info$delete_really', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603544162320', N'1339550467939639303', N'guns$test_single_tran$test_fail', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603544162321', N'1339550467939639303', N'guns$test_single_tran$test_success', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603544162322', N'1339550467939639303', N'guns$login$get_current_login_user_info', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603544162323', N'1339550467939639303', N'guns$login$login', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603552550914', N'1339550467939639303', N'guns$login$login_api', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603552550915', N'1339550467939639303', N'guns$login$logout_page', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603552550916', N'1339550467939639303', N'guns$demo$encode', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603552550917', N'1339550467939639303', N'guns$demo$render_success', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603552550918', N'1339550467939639303', N'guns$online_user_view$online_user', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603552550919', N'1339550467939639303', N'guns$resource_view$resource_index', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603552550920', N'1339550467939639303', N'guns$resource_view$resource_detail', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603552550921', N'1339550467939639303', N'guns$personal_info$update_avatar', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603552550922', N'1339550467939639303', N'guns$personal_info$update_pwd', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603552550923', N'1339550467939639303', N'guns$personal_info$update_info', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603552550924', N'1339550467939639303', N'guns$sys_user$grant_role', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603560939521', N'1339550467939639303', N'guns$sys_user$add', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603560939522', N'1339550467939639303', N'guns$sys_user$selector', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603560939523', N'1339550467939639303', N'guns$sys_user$own_data', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603560939524', N'1339550467939639303', N'guns$sys_user$edit', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603560939525', N'1339550467939639303', N'guns$sys_user$change_status', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603560939526', N'1339550467939639303', N'guns$sys_user$page', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603560939527', N'1339550467939639303', N'guns$sys_user$grant_data', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603560939528', N'1339550467939639303', N'guns$sys_user$reset_pwd', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603560939529', N'1339550467939639303', N'guns$sys_user$batch_delete', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603560939530', N'1339550467939639303', N'guns$sys_user$current_user_info', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603560939531', N'1339550467939639303', N'guns$sys_user$get_user_tree', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603560939532', N'1339550467939639303', N'guns$sys_user$export', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603560939533', N'1339550467939639303', N'guns$sys_user$detail', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603569328129', N'1339550467939639303', N'guns$sys_user$delete', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603569328130', N'1339550467939639303', N'guns$sys_user$own_role', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603569328131', N'1339550467939639303', N'guns$sys_user$register', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603569328132', N'1339550467939639303', N'guns$sys_config$delete', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603569328133', N'1339550467939639303', N'guns$sys_config$edit', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603569328134', N'1339550467939639303', N'guns$sys_config$page', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603569328135', N'1339550467939639303', N'guns$sys_config$detail', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603569328136', N'1339550467939639303', N'guns$sys_config$add', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603569328137', N'1339550467939639303', N'guns$sys_config$list', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603569328138', N'1339550467939639303', N'guns$sys_timers$start', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603569328139', N'1339550467939639303', N'guns$sys_timers$list', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603569328140', N'1339550467939639303', N'guns$sys_timers$get_action_classes', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603569328141', N'1339550467939639303', N'guns$sys_timers$detail', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603573522434', N'1339550467939639303', N'guns$sys_timers$del', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603573522435', N'1339550467939639303', N'guns$sys_timers$page', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603573522436', N'1339550467939639303', N'guns$sys_timers$stop', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603573522437', N'1339550467939639303', N'guns$sys_timers$edit', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603573522438', N'1339550467939639303', N'guns$sys_timers$add', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603573522439', N'1339550467939639303', N'guns$menu_button_view$menu_index', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603573522440', N'1339550467939639303', N'guns$menu_button_view$menu_edit', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603573522441', N'1339550467939639303', N'guns$menu_button_view$menu_add', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603573522442', N'1339550467939639303', N'guns$database_info$find_page', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603577716737', N'1339550467939639303', N'guns$database_info$del', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603577716738', N'1339550467939639303', N'guns$database_info$add', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603577716739', N'1339550467939639303', N'guns$database_info$detail', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603577716740', N'1339550467939639303', N'guns$database_info$edit', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603577716741', N'1339550467939639303', N'guns$notice_view$role_add', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603577716742', N'1339550467939639303', N'guns$notice_view$role_index', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603577716743', N'1339550467939639303', N'guns$notice_view$role_edit', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603577716744', N'1339550467939639303', N'guns$data_center_view$export_view', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603577716745', N'1339550467939639303', N'guns$data_center_view$import_view', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603577716746', N'1339550467939639303', N'guns$sms_sender$page', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603577716747', N'1339550467939639303', N'guns$sms_sender$send_message', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603577716748', N'1339550467939639303', N'guns$sms_sender$validate_message', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603577716749', N'1339550467939639303', N'guns$monitor$druid_info', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603577716750', N'1339550467939639303', N'guns$monitor$system_info', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603586105345', N'1339550467939639303', N'guns$translation_view$edit', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603586105346', N'1339550467939639303', N'guns$translation_view$add_translation_view', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603586105347', N'1339550467939639303', N'guns$translation_view$index', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603586105348', N'1339550467939639303', N'guns$translation_view$add', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603586105349', N'1339550467939639303', N'guns$login_view$login', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603586105350', N'1339550467939639303', N'guns$web_socket$get_ws_url', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603586105351', N'1339550467939639303', N'guns$organization_view$index_view', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603586105352', N'1339550467939639303', N'guns$organization_view$edit_view', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603586105353', N'1339550467939639303', N'guns$organization_view$add_view', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603590299650', N'1339550467939639303', N'guns$login_log_view$index_view', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603590299651', N'1339550467939639303', N'guns$position_view$add_view', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603590299652', N'1339550467939639303', N'guns$position_view$index_view', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603590299653', N'1339550467939639303', N'guns$position_view$edit_view', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603590299654', N'1339550467939639303', N'guns$user_translation$get_all_languages', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603590299655', N'1339550467939639303', N'guns$user_translation$change_user_translation', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603590299656', N'1339550467939639303', N'guns$user_translation$get_user_translation', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603590299657', N'1339550467939639303', N'guns$translation$delete', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603594493954', N'1339550467939639303', N'guns$translation$add', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603594493955', N'1339550467939639303', N'guns$translation$detail', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603594493956', N'1339550467939639303', N'guns$translation$page', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603594493957', N'1339550467939639303', N'guns$translation$edit', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603594493958', N'1339550467939639303', N'guns$translation$delete_tran_language', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603594493959', N'1339550467939639303', N'guns$index_view$lock', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603594493960', N'1339550467939639303', N'guns$index_view$personal', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603594493961', N'1339550467939639303', N'guns$index_view$theme', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603594493962', N'1339550467939639303', N'guns$index_view$change_password', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603594493963', N'1339550467939639303', N'guns$index_view$index_view', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603594493964', N'1339550467939639303', N'guns$error_view$error_page_info', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603594493965', N'1339550467939639303', N'guns$sys_notice$delete', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603594493966', N'1339550467939639303', N'guns$sys_notice$edit', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603594493967', N'1339550467939639303', N'guns$sys_notice$list', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603602882562', N'1339550467939639303', N'guns$sys_notice$detail', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603602882563', N'1339550467939639303', N'guns$sys_notice$add', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO

INSERT INTO [dbo].[sys_role_resource]  VALUES (N'1385258603602882564', N'1339550467939639303', N'guns$sys_notice$page', N'2021-04-22 23:46:03.0000000', N'-1', NULL, NULL)
GO


-- ----------------------------
-- Table structure for sys_sms
-- ----------------------------
IF EXISTS (SELECT * FROM sys.all_objects WHERE object_id = OBJECT_ID(N'[dbo].[sys_sms]') AND type IN ('U'))
	DROP TABLE [dbo].[sys_sms]
GO

CREATE TABLE [dbo].[sys_sms] (
  [sms_id] bigint  NOT NULL,
  [phone_number] nvarchar(11) COLLATE Chinese_PRC_CI_AS  NULL,
  [validate_code] nvarchar(100) COLLATE Chinese_PRC_CI_AS  NULL,
  [template_code] nvarchar(255) COLLATE Chinese_PRC_CI_AS  NULL,
  [biz_id] nvarchar(20) COLLATE Chinese_PRC_CI_AS  NULL,
  [status_flag] tinyint  NULL,
  [source] int  NULL,
  [invalid_time] datetime2(7)  NULL,
  [create_time] datetime2(7)  NULL,
  [create_user] bigint  NULL,
  [update_time] datetime2(7)  NULL,
  [update_user] bigint  NULL
)
GO

ALTER TABLE [dbo].[sys_sms] SET (LOCK_ESCALATION = TABLE)
GO

EXEC sp_addextendedproperty
'MS_Description', N'主键',
'SCHEMA', N'dbo',
'TABLE', N'sys_sms',
'COLUMN', N'sms_id'
GO

EXEC sp_addextendedproperty
'MS_Description', N'手机号',
'SCHEMA', N'dbo',
'TABLE', N'sys_sms',
'COLUMN', N'phone_number'
GO

EXEC sp_addextendedproperty
'MS_Description', N'短信验证码',
'SCHEMA', N'dbo',
'TABLE', N'sys_sms',
'COLUMN', N'validate_code'
GO

EXEC sp_addextendedproperty
'MS_Description', N'短信模板编号',
'SCHEMA', N'dbo',
'TABLE', N'sys_sms',
'COLUMN', N'template_code'
GO

EXEC sp_addextendedproperty
'MS_Description', N'业务id',
'SCHEMA', N'dbo',
'TABLE', N'sys_sms',
'COLUMN', N'biz_id'
GO

EXEC sp_addextendedproperty
'MS_Description', N'发送状态：1-未发送，2-发送成功，3-发送失败，4-失效',
'SCHEMA', N'dbo',
'TABLE', N'sys_sms',
'COLUMN', N'status_flag'
GO

EXEC sp_addextendedproperty
'MS_Description', N'来源：1-app，2-pc，3-其他',
'SCHEMA', N'dbo',
'TABLE', N'sys_sms',
'COLUMN', N'source'
GO

EXEC sp_addextendedproperty
'MS_Description', N'短信失效截止时间',
'SCHEMA', N'dbo',
'TABLE', N'sys_sms',
'COLUMN', N'invalid_time'
GO

EXEC sp_addextendedproperty
'MS_Description', N'创建时间',
'SCHEMA', N'dbo',
'TABLE', N'sys_sms',
'COLUMN', N'create_time'
GO

EXEC sp_addextendedproperty
'MS_Description', N'创建人',
'SCHEMA', N'dbo',
'TABLE', N'sys_sms',
'COLUMN', N'create_user'
GO

EXEC sp_addextendedproperty
'MS_Description', N'修改时间',
'SCHEMA', N'dbo',
'TABLE', N'sys_sms',
'COLUMN', N'update_time'
GO

EXEC sp_addextendedproperty
'MS_Description', N'修改人',
'SCHEMA', N'dbo',
'TABLE', N'sys_sms',
'COLUMN', N'update_user'
GO

EXEC sp_addextendedproperty
'MS_Description', N'短信发送记录',
'SCHEMA', N'dbo',
'TABLE', N'sys_sms'
GO


-- ----------------------------
-- Table structure for sys_timers
-- ----------------------------
IF EXISTS (SELECT * FROM sys.all_objects WHERE object_id = OBJECT_ID(N'[dbo].[sys_timers]') AND type IN ('U'))
	DROP TABLE [dbo].[sys_timers]
GO

CREATE TABLE [dbo].[sys_timers] (
  [timer_id] bigint  NOT NULL,
  [timer_name] nvarchar(255) COLLATE Chinese_PRC_CI_AS  NULL,
  [action_class] nvarchar(255) COLLATE Chinese_PRC_CI_AS  NULL,
  [cron] nvarchar(255) COLLATE Chinese_PRC_CI_AS  NULL,
  [params] nvarchar(2000) COLLATE Chinese_PRC_CI_AS  NULL,
  [job_status] int  NULL,
  [remark] nvarchar(255) COLLATE Chinese_PRC_CI_AS  NULL,
  [del_flag] nchar(1) COLLATE Chinese_PRC_CI_AS  NOT NULL,
  [create_time] datetime2(7)  NULL,
  [create_user] bigint  NULL,
  [update_time] datetime2(7)  NULL,
  [update_user] bigint  NULL
)
GO

ALTER TABLE [dbo].[sys_timers] SET (LOCK_ESCALATION = TABLE)
GO

EXEC sp_addextendedproperty
'MS_Description', N'定时器id',
'SCHEMA', N'dbo',
'TABLE', N'sys_timers',
'COLUMN', N'timer_id'
GO

EXEC sp_addextendedproperty
'MS_Description', N'任务名称',
'SCHEMA', N'dbo',
'TABLE', N'sys_timers',
'COLUMN', N'timer_name'
GO

EXEC sp_addextendedproperty
'MS_Description', N'执行任务的class的类名（实现了TimerAction接口的类的全称）',
'SCHEMA', N'dbo',
'TABLE', N'sys_timers',
'COLUMN', N'action_class'
GO

EXEC sp_addextendedproperty
'MS_Description', N'定时任务表达式',
'SCHEMA', N'dbo',
'TABLE', N'sys_timers',
'COLUMN', N'cron'
GO

EXEC sp_addextendedproperty
'MS_Description', N'参数',
'SCHEMA', N'dbo',
'TABLE', N'sys_timers',
'COLUMN', N'params'
GO

EXEC sp_addextendedproperty
'MS_Description', N'状态：1-运行，2-停止',
'SCHEMA', N'dbo',
'TABLE', N'sys_timers',
'COLUMN', N'job_status'
GO

EXEC sp_addextendedproperty
'MS_Description', N'备注信息',
'SCHEMA', N'dbo',
'TABLE', N'sys_timers',
'COLUMN', N'remark'
GO

EXEC sp_addextendedproperty
'MS_Description', N'是否删除：Y-被删除，N-未删除',
'SCHEMA', N'dbo',
'TABLE', N'sys_timers',
'COLUMN', N'del_flag'
GO

EXEC sp_addextendedproperty
'MS_Description', N'创建时间',
'SCHEMA', N'dbo',
'TABLE', N'sys_timers',
'COLUMN', N'create_time'
GO

EXEC sp_addextendedproperty
'MS_Description', N'创建人',
'SCHEMA', N'dbo',
'TABLE', N'sys_timers',
'COLUMN', N'create_user'
GO

EXEC sp_addextendedproperty
'MS_Description', N'修改时间',
'SCHEMA', N'dbo',
'TABLE', N'sys_timers',
'COLUMN', N'update_time'
GO

EXEC sp_addextendedproperty
'MS_Description', N'修改人',
'SCHEMA', N'dbo',
'TABLE', N'sys_timers',
'COLUMN', N'update_user'
GO

EXEC sp_addextendedproperty
'MS_Description', N'定时任务',
'SCHEMA', N'dbo',
'TABLE', N'sys_timers'
GO


-- ----------------------------
-- Records of sys_timers
-- ----------------------------
INSERT INTO [dbo].[sys_timers]  VALUES (N'1355878268976271362', N'定时刷新服务器状态', N'cn.stylefeng.roses.kernel.monitor.system.holder.SystemHardwareInfoHolder', N'0/5 * * * * ? ', NULL, N'1', N'每30分钟执行一次，刷新服务器状态', N'N', N'2021-01-31 21:59:05.0000000', N'1339550467939639299', N'2021-01-31 22:00:23.0000000', N'1339550467939639299')
GO


-- ----------------------------
-- Table structure for sys_translation
-- ----------------------------
IF EXISTS (SELECT * FROM sys.all_objects WHERE object_id = OBJECT_ID(N'[dbo].[sys_translation]') AND type IN ('U'))
	DROP TABLE [dbo].[sys_translation]
GO

CREATE TABLE [dbo].[sys_translation] (
  [tran_id] bigint  NOT NULL,
  [tran_code] nvarchar(255) COLLATE Chinese_PRC_CI_AS  NOT NULL,
  [tran_name] nvarchar(255) COLLATE Chinese_PRC_CI_AS  NOT NULL,
  [tran_language_code] nvarchar(255) COLLATE Chinese_PRC_CI_AS  NOT NULL,
  [tran_value] nvarchar(255) COLLATE Chinese_PRC_CI_AS  NOT NULL,
  [create_time] datetime2(7)  NULL,
  [create_user] bigint  NULL,
  [update_time] datetime2(7)  NULL,
  [update_user] bigint  NULL
)
GO

ALTER TABLE [dbo].[sys_translation] SET (LOCK_ESCALATION = TABLE)
GO

EXEC sp_addextendedproperty
'MS_Description', N'主键id',
'SCHEMA', N'dbo',
'TABLE', N'sys_translation',
'COLUMN', N'tran_id'
GO

EXEC sp_addextendedproperty
'MS_Description', N'编码',
'SCHEMA', N'dbo',
'TABLE', N'sys_translation',
'COLUMN', N'tran_code'
GO

EXEC sp_addextendedproperty
'MS_Description', N'多语言条例名称',
'SCHEMA', N'dbo',
'TABLE', N'sys_translation',
'COLUMN', N'tran_name'
GO

EXEC sp_addextendedproperty
'MS_Description', N'语种字典',
'SCHEMA', N'dbo',
'TABLE', N'sys_translation',
'COLUMN', N'tran_language_code'
GO

EXEC sp_addextendedproperty
'MS_Description', N'翻译的值',
'SCHEMA', N'dbo',
'TABLE', N'sys_translation',
'COLUMN', N'tran_value'
GO

EXEC sp_addextendedproperty
'MS_Description', N'创建时间',
'SCHEMA', N'dbo',
'TABLE', N'sys_translation',
'COLUMN', N'create_time'
GO

EXEC sp_addextendedproperty
'MS_Description', N'创建人',
'SCHEMA', N'dbo',
'TABLE', N'sys_translation',
'COLUMN', N'create_user'
GO

EXEC sp_addextendedproperty
'MS_Description', N'更新时间',
'SCHEMA', N'dbo',
'TABLE', N'sys_translation',
'COLUMN', N'update_time'
GO

EXEC sp_addextendedproperty
'MS_Description', N'更新人',
'SCHEMA', N'dbo',
'TABLE', N'sys_translation',
'COLUMN', N'update_user'
GO

EXEC sp_addextendedproperty
'MS_Description', N'多语言表',
'SCHEMA', N'dbo',
'TABLE', N'sys_translation'
GO


-- ----------------------------
-- Records of sys_translation
-- ----------------------------
INSERT INTO [dbo].[sys_translation]  VALUES (N'1355348835513200642', N'MENU_BLACKBOARD', N'菜单_主控面板', N'chinese', N'主控面板', N'2021-01-30 10:55:18.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_translation]  VALUES (N'1355348835513200643', N'MENU_BLACKBOARD', N'菜单_主控面板', N'english', N'dashboard', N'2021-01-30 10:55:18.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_translation]  VALUES (N'1355348956036526081', N'MENU_BOARD_PLATFORM', N'菜单_工作台', N'chinese', N'工作台', N'2021-01-30 10:55:47.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_translation]  VALUES (N'1355348956036526082', N'MENU_BOARD_PLATFORM', N'菜单_工作台', N'english', N'platform', N'2021-01-30 10:55:47.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_translation]  VALUES (N'1355352667639050242', N'MENU_BOARD_ANALYSE', N'菜单_分析页', N'chinese', N'分析页', N'2021-01-30 11:10:32.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_translation]  VALUES (N'1355352667639050243', N'MENU_BOARD_ANALYSE', N'菜单_分析页', N'english', N'analyse', N'2021-01-30 11:10:32.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_translation]  VALUES (N'1355352795519184897', N'MENU_ORG', N'菜单_组织机构', N'chinese', N'组织机构', N'2021-01-30 11:11:02.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_translation]  VALUES (N'1355352795519184898', N'MENU_ORG', N'菜单_组织机构', N'english', N'organiztion', N'2021-01-30 11:11:02.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_translation]  VALUES (N'1355354480979275777', N'MENU_ORG_USER', N'菜单_用户管理', N'chinese', N'用户管理', N'2021-01-30 11:17:44.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_translation]  VALUES (N'1355354480979275778', N'MENU_ORG_USER', N'菜单_用户管理', N'english', N'users', N'2021-01-30 11:17:44.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_translation]  VALUES (N'1355354599871016962', N'MENU_ORG_MAIN', N'菜单_机构管理', N'chinese', N'机构管理', N'2021-01-30 11:18:13.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_translation]  VALUES (N'1355354599871016963', N'MENU_ORG_MAIN', N'菜单_机构管理', N'english', N'organization', N'2021-01-30 11:18:13.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_translation]  VALUES (N'1355354696272900097', N'MENU_ORG_POSITION', N'菜单_职位管理', N'chinese', N'职位管理', N'2021-01-30 11:18:36.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_translation]  VALUES (N'1355354696272900098', N'MENU_ORG_POSITION', N'菜单_职位管理', N'english', N'position', N'2021-01-30 11:18:36.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_translation]  VALUES (N'1355354785196339201', N'MENU_AUTH', N'菜单_权限管理', N'chinese', N'权限管理', N'2021-01-30 11:18:57.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_translation]  VALUES (N'1355354785196339202', N'MENU_AUTH', N'菜单_权限管理', N'english', N'authority', N'2021-01-30 11:18:57.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_translation]  VALUES (N'1355354906436890626', N'MENU_AUTH_APP', N'菜单_应用管理', N'chinese', N'应用管理', N'2021-01-30 11:19:26.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_translation]  VALUES (N'1355354906436890627', N'MENU_AUTH_APP', N'菜单_应用管理', N'english', N'apps', N'2021-01-30 11:19:26.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_translation]  VALUES (N'1355355090189348866', N'MENU_AUTH_MENU', N'菜单_菜单管理', N'chinese', N'菜单管理', N'2021-01-30 11:20:09.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_translation]  VALUES (N'1355355090189348867', N'MENU_AUTH_MENU', N'菜单_菜单管理', N'english', N'menus', N'2021-01-30 11:20:09.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_translation]  VALUES (N'1355355153632391170', N'MENU_AUTH_ROLE', N'菜单_角色管理', N'chinese', N'角色管理', N'2021-01-30 11:20:25.0000000', N'1339550467939639299', N'2021-01-30 11:21:33.0000000', N'1339550467939639299')
GO

INSERT INTO [dbo].[sys_translation]  VALUES (N'1355355153632391171', N'MENU_AUTH_ROLE', N'菜单_角色管理', N'english', N'roles', N'2021-01-30 11:20:25.0000000', N'1339550467939639299', N'2021-01-30 11:21:33.0000000', N'1339550467939639299')
GO

INSERT INTO [dbo].[sys_translation]  VALUES (N'1355355326739705858', N'MENU_AUTH_RESOURCE', N'菜单_资源管理', N'chinese', N'资源管理', N'2021-01-30 11:21:06.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_translation]  VALUES (N'1355355326739705859', N'MENU_AUTH_RESOURCE', N'菜单_资源管理', N'english', N'resource', N'2021-01-30 11:21:06.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_translation]  VALUES (N'1355355406259515393', N'MENU_BASE', N'菜单_基础数据', N'chinese', N'基础数据', N'2021-01-30 11:21:25.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_translation]  VALUES (N'1355355406259515394', N'MENU_BASE', N'菜单_基础数据', N'english', N'base data', N'2021-01-30 11:21:25.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_translation]  VALUES (N'1355355520512356354', N'MENU_BASE_SYSCONFIG', N'菜单_系统配置', N'chinese', N'系统配置', N'2021-01-30 11:21:52.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_translation]  VALUES (N'1355355520512356355', N'MENU_BASE_SYSCONFIG', N'菜单_系统配置', N'english', N'config', N'2021-01-30 11:21:52.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_translation]  VALUES (N'1355355620575866882', N'MENU_BASE_DICT', N'菜单_字典管理', N'chinese', N'字典管理', N'2021-01-30 11:22:16.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_translation]  VALUES (N'1355355620575866883', N'MENU_BASE_DICT', N'菜单_字典管理', N'english', N'dict', N'2021-01-30 11:22:16.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_translation]  VALUES (N'1355355711239942145', N'MENU_BASE_APIS', N'菜单_接口文档', N'chinese', N'接口文档', N'2021-01-30 11:22:38.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_translation]  VALUES (N'1355355711239942146', N'MENU_BASE_APIS', N'菜单_接口文档', N'english', N'apis', N'2021-01-30 11:22:38.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_translation]  VALUES (N'1355355878345207809', N'MENU_SYS', N'菜单_系统功能', N'chinese', N'系统功能', N'2021-01-30 11:23:17.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_translation]  VALUES (N'1355355878345207810', N'MENU_SYS', N'菜单_系统功能', N'english', N'system', N'2021-01-30 11:23:17.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_translation]  VALUES (N'1355356005545865218', N'MENU_SYS_FILE', N'菜单_文件管理', N'chinese', N'文件管理', N'2021-01-30 11:23:48.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_translation]  VALUES (N'1355356005545865219', N'MENU_SYS_FILE', N'菜单_文件管理', N'english', N'file', N'2021-01-30 11:23:48.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_translation]  VALUES (N'1355356091415851010', N'MENU_OPERATE_LOG', N'菜单_操作日志', N'chinese', N'操作日志', N'2021-01-30 11:24:08.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_translation]  VALUES (N'1355356091415851011', N'MENU_OPERATE_LOG', N'菜单_操作日志', N'english', N'operate log', N'2021-01-30 11:24:08.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_translation]  VALUES (N'1355356171220873218', N'MENU_LOGIN_LOG', N'菜单_登录日志', N'chinese', N'登录日志', N'2021-01-30 11:24:27.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_translation]  VALUES (N'1355356171220873219', N'MENU_LOGIN_LOG', N'菜单_登录日志', N'english', N'login log', N'2021-01-30 11:24:27.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_translation]  VALUES (N'1355356268293844993', N'MENU_SYS_ONLINE', N'菜单_在线用户', N'chinese', N'在线用户', N'2021-01-30 11:24:50.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_translation]  VALUES (N'1355356268293844994', N'MENU_SYS_ONLINE', N'菜单_在线用户', N'english', N'login user', N'2021-01-30 11:24:50.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_translation]  VALUES (N'1355356371410808833', N'MENU_SYS_TIMER', N'菜单_定时任务', N'chinese', N'定时任务', N'2021-01-30 11:25:15.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_translation]  VALUES (N'1355356371410808834', N'MENU_SYS_TIMER', N'菜单_定时任务', N'english', N'timers', N'2021-01-30 11:25:15.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_translation]  VALUES (N'1355356481783918593', N'MENU_DATASOURCES', N'菜单_多数据源', N'chinese', N'多数据源', N'2021-01-30 11:25:41.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_translation]  VALUES (N'1355356481783918594', N'MENU_DATASOURCES', N'菜单_多数据源', N'english', N'datasources', N'2021-01-30 11:25:41.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_translation]  VALUES (N'1355356554374737921', N'MENU_LANGUAGES', N'菜单_多语言配置', N'chinese', N'多语言配置', N'2021-01-30 11:25:59.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_translation]  VALUES (N'1355356554374737922', N'MENU_LANGUAGES', N'菜单_多语言配置', N'english', N'languages', N'2021-01-30 11:25:59.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_translation]  VALUES (N'1355356772600180738', N'MENU_NOTICE', N'菜单_通知管理', N'chinese', N'通知管理', N'2021-01-30 11:26:51.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_translation]  VALUES (N'1355356772600180739', N'MENU_NOTICE', N'菜单_通知管理', N'english', N'notice', N'2021-01-30 11:26:51.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_translation]  VALUES (N'1355356847015522305', N'MENU_NOTICE_UPDATE', N'菜单_通知发布', N'chinese', N'通知发布', N'2021-01-30 11:27:08.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_translation]  VALUES (N'1355356847015522306', N'MENU_NOTICE_UPDATE', N'菜单_通知发布', N'english', N'notice deploy', N'2021-01-30 11:27:08.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_translation]  VALUES (N'1355356922198421505', N'MENU_NOTICE_FIND', N'菜单_我的消息', N'chinese', N'我的消息', N'2021-01-30 11:27:26.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_translation]  VALUES (N'1355356922198421506', N'MENU_NOTICE_FIND', N'菜单_我的消息', N'english', N'my notice', N'2021-01-30 11:27:26.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_translation]  VALUES (N'1355356997855277058', N'MENU_MONITOR', N'菜单_监控管理', N'chinese', N'监控管理', N'2021-01-30 11:27:44.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_translation]  VALUES (N'1355356997855277059', N'MENU_MONITOR', N'菜单_监控管理', N'english', N'monitor', N'2021-01-30 11:27:44.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_translation]  VALUES (N'1355357305746550786', N'MENU_MONITOR_DRUID', N'菜单_SQL监控', N'chinese', N'SQL监控', N'2021-01-30 11:28:58.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_translation]  VALUES (N'1355357305746550787', N'MENU_MONITOR_DRUID', N'菜单_SQL监控', N'english', N'druid monitor', N'2021-01-30 11:28:58.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_translation]  VALUES (N'1355357401196326913', N'MENU_MONITOR_SERVER', N'菜单_服务器信息', N'chinese', N'服务器信息', N'2021-01-30 11:29:20.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_translation]  VALUES (N'1355357401196326914', N'MENU_MONITOR_SERVER', N'菜单_服务器信息', N'english', N'server info', N'2021-01-30 11:29:20.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_translation]  VALUES (N'1355363229903204353', N'MENU_CHANGE_PASSWORD', N'菜单_修改密码', N'chinese', N'修改密码', N'2021-01-30 11:52:30.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_translation]  VALUES (N'1355363229903204354', N'MENU_CHANGE_PASSWORD', N'菜单_修改密码', N'english', N'change password', N'2021-01-30 11:52:30.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_translation]  VALUES (N'1355363314489733122', N'MENU_PERSONAL', N'菜单_个人中心', N'chinese', N'个人中心', N'2021-01-30 11:52:50.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_translation]  VALUES (N'1355363314489733123', N'MENU_PERSONAL', N'菜单_个人中心', N'english', N'personal', N'2021-01-30 11:52:50.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_translation]  VALUES (N'1355363436573339649', N'MENU_LOGOUT', N'菜单_退出', N'chinese', N'退出', N'2021-01-30 11:53:19.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_translation]  VALUES (N'1355363436573339650', N'MENU_LOGOUT', N'菜单_退出', N'english', N'logout', N'2021-01-30 11:53:19.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_translation]  VALUES (N'1355388566909333506', N'FIELD_BASIC_INFO', N'个人中心_选项卡_基本信息', N'chinese', N'基本信息', N'2021-01-30 13:33:11.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_translation]  VALUES (N'1355388566909333507', N'FIELD_BASIC_INFO', N'个人中心_选项卡_基本信息', N'english', N'basic info', N'2021-01-30 13:33:11.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_translation]  VALUES (N'1355388672819703810', N'FIELD_OTHER', N'个人中心_选项卡_其他', N'chinese', N'其他', N'2021-01-30 13:33:36.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_translation]  VALUES (N'1355388672819703811', N'FIELD_OTHER', N'个人中心_选项卡_其他', N'english', N'others', N'2021-01-30 13:33:36.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_translation]  VALUES (N'1355388784606294017', N'FIELD_ACCOUNT', N'个人中心_字段_账号', N'chinese', N'账号', N'2021-01-30 13:34:03.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_translation]  VALUES (N'1355388784606294018', N'FIELD_ACCOUNT', N'个人中心_字段_账号', N'english', N'account', N'2021-01-30 13:34:03.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_translation]  VALUES (N'1355388873777197057', N'FIELD_SEX', N'个人中心_字段_性别', N'chinese', N'性别', N'2021-01-30 13:34:24.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_translation]  VALUES (N'1355388873777197058', N'FIELD_SEX', N'个人中心_字段_性别', N'english', N'sex', N'2021-01-30 13:34:24.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_translation]  VALUES (N'1355388954651766786', N'FIELD_EMAIL', N'个人中心_字段_邮箱', N'chinese', N'邮箱', N'2021-01-30 13:34:43.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_translation]  VALUES (N'1355388954651766787', N'FIELD_EMAIL', N'个人中心_字段_邮箱', N'english', N'email', N'2021-01-30 13:34:43.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_translation]  VALUES (N'1355389060402753538', N'FIELD_NAME', N'个人中心_字段_姓名', N'chinese', N'姓名', N'2021-01-30 13:35:09.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_translation]  VALUES (N'1355389060402753539', N'FIELD_NAME', N'个人中心_字段_姓名', N'english', N'name', N'2021-01-30 13:35:09.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_translation]  VALUES (N'1355389141315072001', N'FIELD_BIRTHDAY', N'个人中心_字段_生日', N'chinese', N'生日', N'2021-01-30 13:35:28.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_translation]  VALUES (N'1355389141315072002', N'FIELD_BIRTHDAY', N'个人中心_字段_生日', N'english', N'birthday', N'2021-01-30 13:35:28.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_translation]  VALUES (N'1355389290334498817', N'FIELD_PHONE', N'个人中心_字段_电话', N'chinese', N'电话', N'2021-01-30 13:36:03.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_translation]  VALUES (N'1355389290334498818', N'FIELD_PHONE', N'个人中心_字段_电话', N'english', N'phone', N'2021-01-30 13:36:03.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_translation]  VALUES (N'1355389380272959489', N'BTN_UPDATE_INFO', N'个人中心_按钮_更新基本信息', N'chinese', N'更新基本信息', N'2021-01-30 13:36:25.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_translation]  VALUES (N'1355389380272959490', N'BTN_UPDATE_INFO', N'个人中心_按钮_更新基本信息', N'english', N'update', N'2021-01-30 13:36:25.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_translation]  VALUES (N'1355391961791590402', N'TITLE_CHANGE_PASSWORD', N'修改密码_标题_修改密码', N'chinese', N'修改密码', N'2021-01-30 13:46:40.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_translation]  VALUES (N'1355391961791590403', N'TITLE_CHANGE_PASSWORD', N'修改密码_标题_修改密码', N'english', N'change password', N'2021-01-30 13:46:40.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_translation]  VALUES (N'1355392062836568065', N'FIELD_OLD_PASSWORD', N'修改密码_字段_旧密码', N'chinese', N'旧密码', N'2021-01-30 13:47:04.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_translation]  VALUES (N'1355392062836568066', N'FIELD_OLD_PASSWORD', N'修改密码_字段_旧密码', N'english', N'old password', N'2021-01-30 13:47:04.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_translation]  VALUES (N'1355392146118668290', N'FIELD_NEW_PASSWORD', N'修改密码_字段_新密码', N'chinese', N'新密码', N'2021-01-30 13:47:24.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_translation]  VALUES (N'1355392146118668291', N'FIELD_NEW_PASSWORD', N'修改密码_字段_新密码', N'english', N'new password', N'2021-01-30 13:47:24.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_translation]  VALUES (N'1355392231485337601', N'FIELD_REPEAT_PASSWORD', N'修改密码_字段_重复密码', N'chinese', N'重复密码', N'2021-01-30 13:47:45.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_translation]  VALUES (N'1355392231485337602', N'FIELD_REPEAT_PASSWORD', N'修改密码_字段_重复密码', N'english', N'repeat password', N'2021-01-30 13:47:45.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_translation]  VALUES (N'1355392328214376450', N'BTN_SAVE', N'按钮_保存', N'chinese', N'保存', N'2021-01-30 13:48:08.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_translation]  VALUES (N'1355392328214376451', N'BTN_SAVE', N'按钮_保存', N'english', N'save', N'2021-01-30 13:48:08.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_translation]  VALUES (N'1355392385093332993', N'BTN_CANCEL', N'按钮_取消', N'chinese', N'取消', N'2021-01-30 13:48:21.0000000', N'1339550467939639299', NULL, NULL)
GO

INSERT INTO [dbo].[sys_translation]  VALUES (N'1355392385093332994', N'BTN_CANCEL', N'按钮_取消', N'english', N'cancel', N'2021-01-30 13:48:21.0000000', N'1339550467939639299', NULL, NULL)
GO


-- ----------------------------
-- Table structure for sys_user
-- ----------------------------
IF EXISTS (SELECT * FROM sys.all_objects WHERE object_id = OBJECT_ID(N'[dbo].[sys_user]') AND type IN ('U'))
	DROP TABLE [dbo].[sys_user]
GO

CREATE TABLE [dbo].[sys_user] (
  [user_id] bigint  NOT NULL,
  [real_name] nvarchar(100) COLLATE Chinese_PRC_CI_AS  NULL,
  [nick_name] nvarchar(50) COLLATE Chinese_PRC_CI_AS  NULL,
  [account] nvarchar(50) COLLATE Chinese_PRC_CI_AS  NOT NULL,
  [password] nvarchar(100) COLLATE Chinese_PRC_CI_AS  NOT NULL,
  [avatar] bigint  NULL,
  [birthday] date  NULL,
  [sex] nchar(1) COLLATE Chinese_PRC_CI_AS  NOT NULL,
  [email] nvarchar(50) COLLATE Chinese_PRC_CI_AS  NULL,
  [phone] nvarchar(50) COLLATE Chinese_PRC_CI_AS  NULL,
  [tel] nvarchar(50) COLLATE Chinese_PRC_CI_AS  NULL,
  [super_admin_flag] nchar(1) COLLATE Chinese_PRC_CI_AS  NOT NULL,
  [status_flag] tinyint  NOT NULL,
  [last_login_ip] nvarchar(100) COLLATE Chinese_PRC_CI_AS  NULL,
  [last_login_time] datetime2(7)  NULL,
  [del_flag] nchar(1) COLLATE Chinese_PRC_CI_AS  NOT NULL,
  [create_time] datetime2(7)  NULL,
  [create_user] bigint  NULL,
  [update_time] datetime2(7)  NULL,
  [update_user] bigint  NULL
)
GO

ALTER TABLE [dbo].[sys_user] SET (LOCK_ESCALATION = TABLE)
GO

EXEC sp_addextendedproperty
'MS_Description', N'主键',
'SCHEMA', N'dbo',
'TABLE', N'sys_user',
'COLUMN', N'user_id'
GO

EXEC sp_addextendedproperty
'MS_Description', N'姓名',
'SCHEMA', N'dbo',
'TABLE', N'sys_user',
'COLUMN', N'real_name'
GO

EXEC sp_addextendedproperty
'MS_Description', N'昵称',
'SCHEMA', N'dbo',
'TABLE', N'sys_user',
'COLUMN', N'nick_name'
GO

EXEC sp_addextendedproperty
'MS_Description', N'账号',
'SCHEMA', N'dbo',
'TABLE', N'sys_user',
'COLUMN', N'account'
GO

EXEC sp_addextendedproperty
'MS_Description', N'密码，加密方式为BCrypt',
'SCHEMA', N'dbo',
'TABLE', N'sys_user',
'COLUMN', N'password'
GO

EXEC sp_addextendedproperty
'MS_Description', N'头像，存的为文件id',
'SCHEMA', N'dbo',
'TABLE', N'sys_user',
'COLUMN', N'avatar'
GO

EXEC sp_addextendedproperty
'MS_Description', N'生日',
'SCHEMA', N'dbo',
'TABLE', N'sys_user',
'COLUMN', N'birthday'
GO

EXEC sp_addextendedproperty
'MS_Description', N'性别：M-男，F-女',
'SCHEMA', N'dbo',
'TABLE', N'sys_user',
'COLUMN', N'sex'
GO

EXEC sp_addextendedproperty
'MS_Description', N'邮箱',
'SCHEMA', N'dbo',
'TABLE', N'sys_user',
'COLUMN', N'email'
GO

EXEC sp_addextendedproperty
'MS_Description', N'手机',
'SCHEMA', N'dbo',
'TABLE', N'sys_user',
'COLUMN', N'phone'
GO

EXEC sp_addextendedproperty
'MS_Description', N'电话',
'SCHEMA', N'dbo',
'TABLE', N'sys_user',
'COLUMN', N'tel'
GO

EXEC sp_addextendedproperty
'MS_Description', N'是否是超级管理员：Y-是，N-否',
'SCHEMA', N'dbo',
'TABLE', N'sys_user',
'COLUMN', N'super_admin_flag'
GO

EXEC sp_addextendedproperty
'MS_Description', N'状态：1-正常，2-冻结',
'SCHEMA', N'dbo',
'TABLE', N'sys_user',
'COLUMN', N'status_flag'
GO

EXEC sp_addextendedproperty
'MS_Description', N'最后登陆IP',
'SCHEMA', N'dbo',
'TABLE', N'sys_user',
'COLUMN', N'last_login_ip'
GO

EXEC sp_addextendedproperty
'MS_Description', N'最后登陆时间',
'SCHEMA', N'dbo',
'TABLE', N'sys_user',
'COLUMN', N'last_login_time'
GO

EXEC sp_addextendedproperty
'MS_Description', N'删除标记：Y-已删除，N-未删除',
'SCHEMA', N'dbo',
'TABLE', N'sys_user',
'COLUMN', N'del_flag'
GO

EXEC sp_addextendedproperty
'MS_Description', N'创建时间',
'SCHEMA', N'dbo',
'TABLE', N'sys_user',
'COLUMN', N'create_time'
GO

EXEC sp_addextendedproperty
'MS_Description', N'创建人',
'SCHEMA', N'dbo',
'TABLE', N'sys_user',
'COLUMN', N'create_user'
GO

EXEC sp_addextendedproperty
'MS_Description', N'更新时间',
'SCHEMA', N'dbo',
'TABLE', N'sys_user',
'COLUMN', N'update_time'
GO

EXEC sp_addextendedproperty
'MS_Description', N'更新人',
'SCHEMA', N'dbo',
'TABLE', N'sys_user',
'COLUMN', N'update_user'
GO

EXEC sp_addextendedproperty
'MS_Description', N'系统用户',
'SCHEMA', N'dbo',
'TABLE', N'sys_user'
GO


-- ----------------------------
-- Records of sys_user
-- ----------------------------
INSERT INTO [dbo].[sys_user]  VALUES (N'1339550467939639299', N'管理员', N'超管', N'admin', N'$2a$10$N/mL91CVAlcuZmW8/m4Fb..BSsimGqhfwpHtIGH3h8NYI41rXhhIq', N'10000', N'2020-12-01', N'M', N'sn93@qq.com', N'18200000000', N'123456', N'Y', N'1', N'127.0.0.1', N'2021-01-13 20:33:06.0000000', N'N', N'2020-12-17 20:40:31.0000000', N'-1', N'2021-01-13 20:33:06.0000000', N'-1')
GO


-- ----------------------------
-- Table structure for sys_user_data_scope
-- ----------------------------
IF EXISTS (SELECT * FROM sys.all_objects WHERE object_id = OBJECT_ID(N'[dbo].[sys_user_data_scope]') AND type IN ('U'))
	DROP TABLE [dbo].[sys_user_data_scope]
GO

CREATE TABLE [dbo].[sys_user_data_scope] (
  [user_data_scope_id] bigint  NOT NULL,
  [user_id] bigint  NOT NULL,
  [org_id] bigint  NOT NULL,
  [create_time] datetime2(7)  NULL,
  [create_user] bigint  NULL,
  [update_time] datetime2(7)  NULL,
  [update_user] bigint  NULL
)
GO

ALTER TABLE [dbo].[sys_user_data_scope] SET (LOCK_ESCALATION = TABLE)
GO

EXEC sp_addextendedproperty
'MS_Description', N'主键',
'SCHEMA', N'dbo',
'TABLE', N'sys_user_data_scope',
'COLUMN', N'user_data_scope_id'
GO

EXEC sp_addextendedproperty
'MS_Description', N'用户id',
'SCHEMA', N'dbo',
'TABLE', N'sys_user_data_scope',
'COLUMN', N'user_id'
GO

EXEC sp_addextendedproperty
'MS_Description', N'机构id',
'SCHEMA', N'dbo',
'TABLE', N'sys_user_data_scope',
'COLUMN', N'org_id'
GO

EXEC sp_addextendedproperty
'MS_Description', N'创建时间',
'SCHEMA', N'dbo',
'TABLE', N'sys_user_data_scope',
'COLUMN', N'create_time'
GO

EXEC sp_addextendedproperty
'MS_Description', N'创建人',
'SCHEMA', N'dbo',
'TABLE', N'sys_user_data_scope',
'COLUMN', N'create_user'
GO

EXEC sp_addextendedproperty
'MS_Description', N'修改时间',
'SCHEMA', N'dbo',
'TABLE', N'sys_user_data_scope',
'COLUMN', N'update_time'
GO

EXEC sp_addextendedproperty
'MS_Description', N'修改人',
'SCHEMA', N'dbo',
'TABLE', N'sys_user_data_scope',
'COLUMN', N'update_user'
GO

EXEC sp_addextendedproperty
'MS_Description', N'用户数据范围',
'SCHEMA', N'dbo',
'TABLE', N'sys_user_data_scope'
GO


-- ----------------------------
-- Table structure for sys_user_org
-- ----------------------------
IF EXISTS (SELECT * FROM sys.all_objects WHERE object_id = OBJECT_ID(N'[dbo].[sys_user_org]') AND type IN ('U'))
	DROP TABLE [dbo].[sys_user_org]
GO

CREATE TABLE [dbo].[sys_user_org] (
  [user_org_id] bigint  NOT NULL,
  [user_id] bigint  NOT NULL,
  [org_id] bigint  NOT NULL,
  [position_id] bigint  NULL,
  [create_time] datetime2(7)  NULL,
  [create_user] bigint  NULL,
  [update_time] datetime2(7)  NULL,
  [update_user] bigint  NULL
)
GO

ALTER TABLE [dbo].[sys_user_org] SET (LOCK_ESCALATION = TABLE)
GO

EXEC sp_addextendedproperty
'MS_Description', N'企业员工主键id',
'SCHEMA', N'dbo',
'TABLE', N'sys_user_org',
'COLUMN', N'user_org_id'
GO

EXEC sp_addextendedproperty
'MS_Description', N'用户id',
'SCHEMA', N'dbo',
'TABLE', N'sys_user_org',
'COLUMN', N'user_id'
GO

EXEC sp_addextendedproperty
'MS_Description', N'所属机构id',
'SCHEMA', N'dbo',
'TABLE', N'sys_user_org',
'COLUMN', N'org_id'
GO

EXEC sp_addextendedproperty
'MS_Description', N'职位id',
'SCHEMA', N'dbo',
'TABLE', N'sys_user_org',
'COLUMN', N'position_id'
GO

EXEC sp_addextendedproperty
'MS_Description', N'添加时间',
'SCHEMA', N'dbo',
'TABLE', N'sys_user_org',
'COLUMN', N'create_time'
GO

EXEC sp_addextendedproperty
'MS_Description', N'添加人',
'SCHEMA', N'dbo',
'TABLE', N'sys_user_org',
'COLUMN', N'create_user'
GO

EXEC sp_addextendedproperty
'MS_Description', N'更新时间',
'SCHEMA', N'dbo',
'TABLE', N'sys_user_org',
'COLUMN', N'update_time'
GO

EXEC sp_addextendedproperty
'MS_Description', N'更新人',
'SCHEMA', N'dbo',
'TABLE', N'sys_user_org',
'COLUMN', N'update_user'
GO

EXEC sp_addextendedproperty
'MS_Description', N'用户组织机构关联',
'SCHEMA', N'dbo',
'TABLE', N'sys_user_org'
GO


-- ----------------------------
-- Records of sys_user_org
-- ----------------------------
INSERT INTO [dbo].[sys_user_org]  VALUES (N'1339554696976781405', N'1339550467939639299', N'1339554696976781407', N'1339554696976781332', NULL, NULL, NULL, NULL)
GO


-- ----------------------------
-- Table structure for sys_user_role
-- ----------------------------
IF EXISTS (SELECT * FROM sys.all_objects WHERE object_id = OBJECT_ID(N'[dbo].[sys_user_role]') AND type IN ('U'))
	DROP TABLE [dbo].[sys_user_role]
GO

CREATE TABLE [dbo].[sys_user_role] (
  [user_role_id] bigint  NOT NULL,
  [user_id] bigint  NOT NULL,
  [role_id] bigint  NOT NULL,
  [create_time] datetime2(7)  NULL,
  [create_user] bigint  NULL,
  [update_time] datetime2(7)  NULL,
  [update_user] bigint  NULL
)
GO

ALTER TABLE [dbo].[sys_user_role] SET (LOCK_ESCALATION = TABLE)
GO

EXEC sp_addextendedproperty
'MS_Description', N'主键',
'SCHEMA', N'dbo',
'TABLE', N'sys_user_role',
'COLUMN', N'user_role_id'
GO

EXEC sp_addextendedproperty
'MS_Description', N'用户id',
'SCHEMA', N'dbo',
'TABLE', N'sys_user_role',
'COLUMN', N'user_id'
GO

EXEC sp_addextendedproperty
'MS_Description', N'角色id',
'SCHEMA', N'dbo',
'TABLE', N'sys_user_role',
'COLUMN', N'role_id'
GO

EXEC sp_addextendedproperty
'MS_Description', N'创建时间',
'SCHEMA', N'dbo',
'TABLE', N'sys_user_role',
'COLUMN', N'create_time'
GO

EXEC sp_addextendedproperty
'MS_Description', N'创建人',
'SCHEMA', N'dbo',
'TABLE', N'sys_user_role',
'COLUMN', N'create_user'
GO

EXEC sp_addextendedproperty
'MS_Description', N'修改时间',
'SCHEMA', N'dbo',
'TABLE', N'sys_user_role',
'COLUMN', N'update_time'
GO

EXEC sp_addextendedproperty
'MS_Description', N'修改人',
'SCHEMA', N'dbo',
'TABLE', N'sys_user_role',
'COLUMN', N'update_user'
GO

EXEC sp_addextendedproperty
'MS_Description', N'用户角色关联',
'SCHEMA', N'dbo',
'TABLE', N'sys_user_role'
GO


-- ----------------------------
-- Records of sys_user_role
-- ----------------------------
INSERT INTO [dbo].[sys_user_role]  VALUES (N'1339554696976781379', N'1339550467939639299', N'1339550467939639303', N'2020-12-17 20:57:31.0000000', NULL, NULL, NULL)
GO


-- ----------------------------
-- Indexes structure for table flyway_schema_history
-- ----------------------------
CREATE NONCLUSTERED INDEX [flyway_schema_history_s_idx]
ON [dbo].[flyway_schema_history] (
  [success] ASC
)
GO


-- ----------------------------
-- Primary Key structure for table flyway_schema_history
-- ----------------------------
ALTER TABLE [dbo].[flyway_schema_history] ADD CONSTRAINT [PK__flyway_s__A1286B1C00200768] PRIMARY KEY CLUSTERED ([installed_rank])
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON)  
ON [PRIMARY]
GO


-- ----------------------------
-- Primary Key structure for table hr_organization
-- ----------------------------
ALTER TABLE [dbo].[hr_organization] ADD CONSTRAINT [PK__hr_organ__F6AD801202FC7413] PRIMARY KEY CLUSTERED ([org_id])
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON)  
ON [PRIMARY]
GO


-- ----------------------------
-- Primary Key structure for table hr_position
-- ----------------------------
ALTER TABLE [dbo].[hr_position] ADD CONSTRAINT [PK__hr_posit__99A0E7A405D8E0BE] PRIMARY KEY CLUSTERED ([position_id])
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON)  
ON [PRIMARY]
GO


-- ----------------------------
-- Indexes structure for table sys_app
-- ----------------------------
CREATE NONCLUSTERED INDEX [APP_CODE_UNIQUE]
ON [dbo].[sys_app] (
  [app_code] ASC
)
GO

EXEC sp_addextendedproperty
'MS_Description', N'app编码唯一',
'SCHEMA', N'dbo',
'TABLE', N'sys_app',
'INDEX', N'APP_CODE_UNIQUE'
GO


-- ----------------------------
-- Primary Key structure for table sys_app
-- ----------------------------
ALTER TABLE [dbo].[sys_app] ADD CONSTRAINT [PK__sys_app__6F8A0A3408B54D69] PRIMARY KEY CLUSTERED ([app_id])
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON)  
ON [PRIMARY]
GO


-- ----------------------------
-- Indexes structure for table sys_config
-- ----------------------------
CREATE NONCLUSTERED INDEX [code_unique]
ON [dbo].[sys_config] (
  [config_code] ASC
)
GO

EXEC sp_addextendedproperty
'MS_Description', N'配置编码唯一索引',
'SCHEMA', N'dbo',
'TABLE', N'sys_config',
'INDEX', N'code_unique'
GO


-- ----------------------------
-- Primary Key structure for table sys_config
-- ----------------------------
ALTER TABLE [dbo].[sys_config] ADD CONSTRAINT [PK__sys_conf__4AD1BFF10B91BA14] PRIMARY KEY CLUSTERED ([config_id])
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON)  
ON [PRIMARY]
GO


-- ----------------------------
-- Primary Key structure for table sys_database_info
-- ----------------------------
ALTER TABLE [dbo].[sys_database_info] ADD CONSTRAINT [PK__sys_data__831C96520E6E26BF] PRIMARY KEY CLUSTERED ([db_id])
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON)  
ON [PRIMARY]
GO


-- ----------------------------
-- Primary Key structure for table sys_dict
-- ----------------------------
ALTER TABLE [dbo].[sys_dict] ADD CONSTRAINT [PK__sys_dict__3BD4186C114A936A] PRIMARY KEY CLUSTERED ([dict_id])
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON)  
ON [PRIMARY]
GO


-- ----------------------------
-- Primary Key structure for table sys_dict_type
-- ----------------------------
ALTER TABLE [dbo].[sys_dict_type] ADD CONSTRAINT [PK__sys_dict__3E54237114270015] PRIMARY KEY CLUSTERED ([dict_type_id])
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON)  
ON [PRIMARY]
GO


-- ----------------------------
-- Primary Key structure for table sys_file_info
-- ----------------------------
ALTER TABLE [dbo].[sys_file_info] ADD CONSTRAINT [PK__sys_file__07D884C617036CC0] PRIMARY KEY CLUSTERED ([file_id])
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON)  
ON [PRIMARY]
GO


-- ----------------------------
-- Primary Key structure for table sys_log
-- ----------------------------
ALTER TABLE [dbo].[sys_log] ADD CONSTRAINT [PK__sys_log__9E2397E019DFD96B] PRIMARY KEY CLUSTERED ([log_id])
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON)  
ON [PRIMARY]
GO


-- ----------------------------
-- Primary Key structure for table sys_login_log
-- ----------------------------
ALTER TABLE [dbo].[sys_login_log] ADD CONSTRAINT [PK__sys_logi__9414A3791CBC4616] PRIMARY KEY CLUSTERED ([llg_id])
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON)  
ON [PRIMARY]
GO


-- ----------------------------
-- Primary Key structure for table sys_menu
-- ----------------------------
ALTER TABLE [dbo].[sys_menu] ADD CONSTRAINT [PK__sys_menu__4CA0FADC1F98B2C1] PRIMARY KEY CLUSTERED ([menu_id])
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON)  
ON [PRIMARY]
GO


-- ----------------------------
-- Primary Key structure for table sys_menu_button
-- ----------------------------
ALTER TABLE [dbo].[sys_menu_button] ADD CONSTRAINT [PK__sys_menu__D288541B22751F6C] PRIMARY KEY CLUSTERED ([button_id])
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON)  
ON [PRIMARY]
GO


-- ----------------------------
-- Primary Key structure for table sys_message
-- ----------------------------
ALTER TABLE [dbo].[sys_message] ADD CONSTRAINT [PK__sys_mess__0BBF6EE625518C17] PRIMARY KEY CLUSTERED ([message_id])
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON)  
ON [PRIMARY]
GO


-- ----------------------------
-- Primary Key structure for table sys_notice
-- ----------------------------
ALTER TABLE [dbo].[sys_notice] ADD CONSTRAINT [PK__sys_noti__3E82A5DB282DF8C2] PRIMARY KEY CLUSTERED ([notice_id])
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON)  
ON [PRIMARY]
GO


-- ----------------------------
-- Primary Key structure for table sys_resource
-- ----------------------------
ALTER TABLE [dbo].[sys_resource] ADD CONSTRAINT [PK__sys_reso__4985FC732B0A656D] PRIMARY KEY CLUSTERED ([resource_id])
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON)  
ON [PRIMARY]
GO


-- ----------------------------
-- Primary Key structure for table sys_role
-- ----------------------------
ALTER TABLE [dbo].[sys_role] ADD CONSTRAINT [PK__sys_role__760965CC2DE6D218] PRIMARY KEY CLUSTERED ([role_id])
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON)  
ON [PRIMARY]
GO


-- ----------------------------
-- Primary Key structure for table sys_role_data_scope
-- ----------------------------
ALTER TABLE [dbo].[sys_role_data_scope] ADD CONSTRAINT [PK__sys_role__2B41778230C33EC3] PRIMARY KEY CLUSTERED ([role_data_scope_id])
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON)  
ON [PRIMARY]
GO


-- ----------------------------
-- Primary Key structure for table sys_role_menu
-- ----------------------------
ALTER TABLE [dbo].[sys_role_menu] ADD CONSTRAINT [PK__sys_role__7101AE8A339FAB6E] PRIMARY KEY CLUSTERED ([role_menu_id])
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON)  
ON [PRIMARY]
GO


-- ----------------------------
-- Primary Key structure for table sys_role_menu_button
-- ----------------------------
ALTER TABLE [dbo].[sys_role_menu_button] ADD CONSTRAINT [PK__sys_role__C9997DED367C1819] PRIMARY KEY CLUSTERED ([role_button_id])
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON)  
ON [PRIMARY]
GO


-- ----------------------------
-- Primary Key structure for table sys_role_resource
-- ----------------------------
ALTER TABLE [dbo].[sys_role_resource] ADD CONSTRAINT [PK__sys_role__09A13087395884C4] PRIMARY KEY CLUSTERED ([role_resource_id])
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON)  
ON [PRIMARY]
GO


-- ----------------------------
-- Primary Key structure for table sys_sms
-- ----------------------------
ALTER TABLE [dbo].[sys_sms] ADD CONSTRAINT [PK__sys_sms__72F6EB0E3C34F16F] PRIMARY KEY CLUSTERED ([sms_id])
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON)  
ON [PRIMARY]
GO


-- ----------------------------
-- Primary Key structure for table sys_timers
-- ----------------------------
ALTER TABLE [dbo].[sys_timers] ADD CONSTRAINT [PK__sys_time__923C2DD53F115E1A] PRIMARY KEY CLUSTERED ([timer_id])
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON)  
ON [PRIMARY]
GO


-- ----------------------------
-- Primary Key structure for table sys_translation
-- ----------------------------
ALTER TABLE [dbo].[sys_translation] ADD CONSTRAINT [PK__sys_tran__A67F8A2041EDCAC5] PRIMARY KEY CLUSTERED ([tran_id])
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON)  
ON [PRIMARY]
GO


-- ----------------------------
-- Primary Key structure for table sys_user
-- ----------------------------
ALTER TABLE [dbo].[sys_user] ADD CONSTRAINT [PK__sys_user__B9BE370F44CA3770] PRIMARY KEY CLUSTERED ([user_id])
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON)  
ON [PRIMARY]
GO


-- ----------------------------
-- Primary Key structure for table sys_user_data_scope
-- ----------------------------
ALTER TABLE [dbo].[sys_user_data_scope] ADD CONSTRAINT [PK__sys_user__9F7A056747A6A41B] PRIMARY KEY CLUSTERED ([user_data_scope_id])
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON)  
ON [PRIMARY]
GO


-- ----------------------------
-- Primary Key structure for table sys_user_org
-- ----------------------------
ALTER TABLE [dbo].[sys_user_org] ADD CONSTRAINT [PK__sys_user__252F28AB4A8310C6] PRIMARY KEY CLUSTERED ([user_org_id])
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON)  
ON [PRIMARY]
GO


-- ----------------------------
-- Primary Key structure for table sys_user_role
-- ----------------------------
ALTER TABLE [dbo].[sys_user_role] ADD CONSTRAINT [PK__sys_user__B8D9ABA24D5F7D71] PRIMARY KEY CLUSTERED ([user_role_id])
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON)  
ON [PRIMARY]
GO

