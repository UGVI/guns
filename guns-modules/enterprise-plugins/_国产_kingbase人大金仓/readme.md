## 人大金仓数据库

人大金仓数据库和pgsql基本一致

## SQL脚本初始化

还是先准备一个mysql数据库，让Guns自动初始化它完毕后

使用navicat15，通过数据传输功能，可以迁移从mysql转义到海量数据库

**脚本转化过程中后，mysql中有默认值的设置，在pgsql脚本中没设置得手动设置**

## 数据库连接

使用navicat 创建pgsql的连接即可

![](_images/7d508f42.png)

新建一个guns库

![](_images/f653cfbf.png)

**将`人大金仓-sql初始化脚本.sql`执行并导入到这个库中**

## Guns程序适配

### 1.pom中用进入人大金仓驱动

```xml
<!--人大金仓-->
<dependency>
    <groupId>cn.com.kingbase</groupId>
    <artifactId>kingbase8</artifactId>
    <version>8.6.0</version>
</dependency>
```

### 2.更改连接配置

**关闭`application.yml`中的flyway的配置开关，设置为**

```yml
spring:
  flyway:
    enabled: false
```

打开`application-local.yml`修改为海量数据库的连接配置

```yml
#人大金仓配置
spring:
  datasource:
    driverClassName: com.kingbase8.Driver
    url: jdbc:kingbase8://172.39.187.62:54321/test
    username: system
    password: 12345678ab

    # 连接池大小根据实际情况调整
    maxActive: 100
    maxPoolPreparedStatementPerConnectionSize: 100
```
### 3.启动程序

启动GunsApplication即可

### 注意事项

有时候可能查询时候报错，因为没加public前缀，可以在mybatis-plus配置中添加以下配置

```yml
mybatis-plus:
  global-config:
    db-config:
      schema: public
```
