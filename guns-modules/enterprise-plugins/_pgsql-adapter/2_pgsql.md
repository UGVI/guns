## Postgre Sql安装

navicat15下载地址： 链接：https://pan.baidu.com/s/19XYTg9bVrwRAbDQ5U82Ecw
提取码：xjf4

### 1.拉取pgsql镜像

```shell
docker pull postgres:12
```

### 2.检查现有镜像

```shell
docker images
```

![](./_images/f6df2ebb.png)

### 3.启动postgres容器

```shell
docker run -d --name pgsql12 -p 54322:5432 -e "POSTGRES_PASSWORD=123456" postgres:12
```

### 4.查看容器是否启动成功

```shell
docker ps -a
```

![](./_images/4c5d531c.png)

### 5.navicat测试外网连接

密码是123456

![](./_images/04103ae6.png)

### 6.新建一个guns库

![](./_images/f653cfbf.png)

## Guns程序适配

### 1.pom中用进入postgre sql驱动

```xml
<dependency>
    <groupId>org.postgresql</groupId>
    <artifactId>postgresql</artifactId>
    <version>42.2.5</version>
</dependency>
```

### 2.更改连接配置

打开application-local.yml，修改为pgsql的相关配置

```yml
#PostgreSQL配置
spring:
  datasource:
    driverClassName: org.postgresql.Driver
    url: jdbc:postgresql://10.40.94.114:54322/guns
    username: postgres
    password: 123456

    # 连接池大小根据实际情况调整
    max-active: 100
    max-pool-prepared-statement-per-connection-size: 100
  flyway:
    locations: classpath:db/migration/pgsql
```

修改配置之后，将db文件夹移动到项目的resources目录中。

### 3.启动程序

启动GunsApplication，flyway会自动初始化脚本。

### 注意事项

有时候可能查询时候报错，因为没加public前缀，可以在mybatis-plus配置中添加以下配置

```yml
mybatis-plus:
  global-config:
    db-config:
      schema: public
```

