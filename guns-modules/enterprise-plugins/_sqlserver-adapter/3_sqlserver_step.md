## Sql Server脚本的制作

使用navicat15，通过数据传输功能，可以迁移从mysql转义到sql server

## 默认值问题

脚本转化过程中后，mysql中有默认值的设置，在pgsql脚本中没设置得手动设置

## 程序适配问题

sql server中，select count(1) 之后不能跟order by，否则会报错

```sql
# 错误写法
select count(1) from users order by status 
```

## like语句

like语句，内容中包含[]的，sql server可能会识别为关键字，所以要转义一下

```sql
# 之前的写法
like CONCAT('%[',#{sysUserRequest.orgId},']%')

# 新的写法
like CONCAT('%$[',#{sysUserRequest.orgId},'$]%') escape '$'
```

并且，这么写之后mysql也完全兼容，所以mysql和sql server的语句一般都可以用一套

注意：escape '$'一定要写在concat函数后边