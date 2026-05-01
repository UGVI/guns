## openGauss

openGauss数据库适配和pgsql基本一致

## SQL脚本初始化

还是先准备一个mysql数据库，让Guns自动初始化它完毕后

使用navicat15，通过数据传输功能，可以迁移从mysql转义到openGauss

**脚本转化过程中后，mysql中有默认值的设置，在pgsql脚本中没设置得手动设置**

## 数据库连接

使用navicat 创建pgsql的连接即可

账号密码和数据库写您安装数据库时候的配置即可

![](_images/0fd02949.png)

新建一个guns库

![](_images/db11160b.png)

**将`openGauss-初始化脚本.sql`执行并导入到这个库中**

## Guns程序适配

### 1.pom中需要使用openGauss的数据库连接驱动

```xml
<dependency>
    <groupId>org.opengauss</groupId>
    <artifactId>opengauss-jdbc</artifactId>
    <version>5.0.0-og</version>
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
# openGauss数据库配置
spring:
  datasource:
    driver-class-name: org.opengauss.Driver
    url: jdbc:opengauss://192.168.31.228:5432/omm
    username: gaussdb
    password: Enmo@123

    # 连接池大小根据实际情况调整
    maxActive: 100
    maxPoolPreparedStatementPerConnectionSize: 100
```
### 3.启动程序

启动GunsApplication即可


