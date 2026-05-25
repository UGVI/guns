UPDATE sys_app
SET
  icon_type = IF(icon_type IS NULL, 2, icon_type),
  icon_file_id = IF(icon_file_id IS NULL, app_icon, icon_file_id)
WHERE
  del_flag = 'N';