ALTER TABLE `sys_dict`
ADD COLUMN `dict_background_color` varchar(50) NULL COMMENT '标签背景颜色（十六进制，如：#000FFF）' AFTER `dict_sort`,
ADD COLUMN `dict_font_color` varchar(50) NULL COMMENT '标签字体颜色（十六进制，如：#000FFF）' AFTER `dict_background_color`,
ADD COLUMN `dict_border_color` varchar(50) NULL COMMENT '标签边框颜色（十六进制，如：#000FFF）' AFTER `dict_font_color`;