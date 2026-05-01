## Sql Server安装

navicat15下载地址： 链接：https://pan.baidu.com/s/1dAC56kft0bF4wF9yKScTdw?pwd=8qsy
提取码：8qsy

### 1.拉取sql server镜像

```shell
docker pull mcr.microsoft.com/mssql/server:2017-latest
```

### 2.查看镜像是否拉取成功

```shell
docker images
```

![](./_images/b31c66f4.png)

### 3.启动sql server容器

这里注意，密码不能设置太简单，否则启动不成功，需要最少8位，大小写字母数字都有

```shell
docker run -d --name sqlserver2017 -p 1433:1433  -e "ACCEPT_EULA=Y" -e "SA_PASSWORD=Abcd1234"  mcr.microsoft.com/mssql/server:2017-latest
```

### 4.查看容器是否启动成功

```shell
docker ps -a
```

![](./_images/6849a3b2.png)

### 5.navicat连接数据库

![](./_images/cf829304.png)

如果navicat连接提示错误：连接SQL Server出现 未发现数据源名称并且未指定默认驱动

解决方式:安装navicat自带sqlncli_x64.msi，就在安装目录下，安装后问题解决

![](./_images/29bbced2.png)

navicat15下载地址： 链接：https://pan.baidu.com/s/1dAC56kft0bF4wF9yKScTdw?pwd=8qsy
提取码：8qsy

### 6.新建guns数据库

右键连接，选择新建数据库：

![](./_images/52b87a45.png)

新建之后的库：

![](./_images/7b448412.png)

## Guns程序适配

### 1.pom中用进入sql server驱动

```xml
<dependency>
    <groupId>net.sourceforge.jtds</groupId>
    <artifactId>jtds</artifactId>
    <version>1.3.1</version>
</dependency>
```

### 2.更改连接配置

打开application-local.yml，修改为oracle的相关配置

```yml
# Sql Server数据库
spring:
  datasource:
    driverClassName: net.sourceforge.jtds.jdbc.Driver
    url: jdbc:jtds:sqlserver://10.40.94.112:1433;DatabaseName=guns
    username: sa
    password: "Abcd1234"

    # 连接池大小根据实际情况调整
    max-active: 100
    max-pool-prepared-statement-per-connection-size: 100
  flyway:
    locations: classpath:db/migration/sqlserver
```

修改配置之后，将db文件夹移动到项目的resources目录中。

### 3.启动程序

启动GunsApplication，flyway会自动初始化脚本。

![](./.1_oracle_images/adb0d3b9.png)

### 4.文件找不到报错

如果报错文件找不到  在主题管理和个人信息，把相关图片都从新替换一下即可

![](_images/6ad1595b.png)
