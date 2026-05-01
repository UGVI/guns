---
title: Oracle适配
author: AndrewFeng，stylefeng
---

## oracle安装

### 1.拉取oracle镜像

```shell
docker pull marcocimatti/oracle12.2.0.1-se2
```

### 2.启动oracle容器

```shell
docker run -p 1521:1521 --name oracle12.2se2 -e ORACLE_PWD=guns123456 -d marcocimatti/oracle12.2.0.1-se2
```

![](./.1_oracle_images/fa9466ae.png)

### 3.启动过程比较慢，logs查看进度

```shell
docker logs -f oracle12.2se2
```

![](./.1_oracle_images/2528fa4d.png)

### 4.查看容器是否启动成功

检查是否为up状态，大概8分钟启动成功。

```shell
docker ps -a
```

![](./.1_oracle_images/d839947e.png)

### 5.navicat测试外网连接

navicat15下载地址： 链接：[https://pan.baidu.com/s/19XYTg9bVrwRAbDQ5U82Ecw](https://pan.baidu.com/s/19XYTg9bVrwRAbDQ5U82Ecw)
提取码：xjf4

![](./.1_oracle_images/2744c4e7.png)

### 6.右键数据库连接，打开命令行界面

有可能提示需要sqlplus.exe，sqlplus下载地址： 链接：[https://pan.baidu.com/s/1WIxj5WSteH9eQThWwmo4bg](https://pan.baidu.com/s/1WIxj5WSteH9eQThWwmo4bg)
提取码：0sus

### 7.创建表空间

```shell
create tablespace guns datafile '/opt/oracle/guns.dbf' size 500M AUTOEXTEND ON NEXT 50M MAXSIZE 20480M EXTENT MANAGEMENT LOCAL;
```

![](./.1_oracle_images/ddafc0d5.png)

### 8.创建用户guns，并赋予默认表空间guns

```shell
CREATE USER guns IDENTIFIED BY guns123456 DEFAULT TABLESPACE guns;
```

![](./.1_oracle_images/61abb3e4.png)

### 9.授权guns用户权限

```sql
GRANT DBA,CONNECT,RESOURCE TO guns;
```

![](./.1_oracle_images/4ea42809.png)

### 10.测试新用户连通

![](./.1_oracle_images/5b6dce64.png)

## Guns程序适配

### 1.pom中用加入oracle驱动

```xml
<dependency>
    <groupId>com.oracle</groupId>
    <artifactId>ojdbc6</artifactId>
    <version>11.2.0.3</version>
</dependency>
```

### 2.更改连接配置

先修改application.yml的配置，将flyway的开关改为关闭：

```yml
spring:
  flyway:
    enabled: false
```

打开application-local.yml，修改为oracle的相关配置

```yml
#Oracle配置
spring:
  datasource:
    driverClassName: oracle.jdbc.OracleDriver
    url: jdbc:oracle:thin:@//127.0.0.1:1521/ORCLPDB1
    username: guns
    password: guns123456

    # 连接池大小根据实际情况调整
    maxActive: 100
    maxPoolPreparedStatementPerConnectionSize: 100
```

修改配置之后，将db文件夹移动到项目的resources目录中。

### 3.启动程序

启动GunsApplication，flyway会自动初始化脚本。

![](./.1_oracle_images/adb0d3b9.png)

### 4. 图标问题

如果进去背景和图标看不到，则自行上传一个图标等图片在主题管理中。

![](.1_oracle_images/63b57396.png)