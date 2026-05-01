## 攻略：制作初始化脚本过程

### 1.打开navicat，找到mysql的库，右键选择逆向数据库到模型

![](./.2_oracle_step_images/03341f18.png)

### 2.选择 文件->模型转化为

![](.2_oracle_step_images/dbf8bf1e.png)

### 3.选择oracle 12c

![](.2_oracle_step_images/4c98b13c.png)

### 4.选择导出sql

![](.2_oracle_step_images/ce8a6701.png)

### 5.选择导出路径，确认导出

![](.2_oracle_step_images/59ab17db.png)

### 6.导出脚本成功

![](.2_oracle_step_images/26888698.png)

### 6.将脚本中的双引号全部去掉，否则会有大小写问题

![](.2_oracle_step_images/5dd73901.png)

### 7.关于数据的迁移

数据的迁移，可以通过navicat在线录入功能。

![](.2_oracle_step_images/75ac5051.png)

![](.2_oracle_step_images/0926ff74.png)

### 8. 脚本上的COPY_字样去掉

### 9. del_flag没加默认值，所有找到所有表都要加上默认值N

变为如下就行：

```sql
  del_flag NCHAR(1) DEFAULT 'N' NOT NULL,
```

### 10. theme表有json，json中需要加上双引号（检查一下防止误删双引号）

### 11. 文件表的三个文件，字符串过长无法上传

需要改为拼接的方式进行，目前找到的方案如下：

```sql
DECLARE
  buf BLOB; 
BEGIN
  dbms_lob.createtemporary(buf, FALSE);
  dbms_lob.append(buf, HEXTORAW('0EC1D7FA6B411DA58149'));
  --...lots of hex data...
  dbms_lob.append(buf, HEXTORAW('0EC1D7FA6B411DA58149'));
  UPDATE MyTable
     SET blobData = buf
   WHERE ID = 123;
END;
```


## 其他攻略：oracle mapping文件适配

sql编写时，尽量使用4种数据都认可的语法

### 1.|| 改为 or

编写sql时， || 在mysql中是或的意思，但是使用or可以兼容性更好

## 2.like字符串拼接

在mysql中，like经常和concat函数使用

例如：

```sql
#
mysql
like concat('%',
#{sysUserRequest.statusFlag},
'%'
)
```

但是在oracle中，不能用concat拼接了，需要改为||连接符

```sql
#
oracle
like '%' ||
#{sysUserRequest.statusFlag}
||
'%'
```

## 3.时间查询条件

以前直接拼装的字符串类型的时间查询条件，现在要改为Date类型，不能拼接字符串

```java
queryWrapper.between(ObjectUtil.isAllNotEmpty(beginDateTime,endDateTime),SysLog::getCreateTime,beginDateTime+" 00:00:00",endDateTime+" 23:59:59");
```

### 4.file和user都是oracle关键字

file和user都是oracle关键字，尽量在sql中不要用，如果必须用，需要用""双引号包起来