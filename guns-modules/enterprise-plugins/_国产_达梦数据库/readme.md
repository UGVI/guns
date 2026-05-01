### 安装过程

https://eco.dameng.com/document/dm/zh-cn/pm/install-uninstall.html#2.2.2.1%20%E5%9B%BE%E5%BD%A2%E5%8C%96%E5%AE%89%E8%A3%85

参考官网的安装文档，很详细，有windows的有linux的，基本都是下一步下一步即可。

设置用户的密码为123456

![](_images/d4a6ddd3.png)

![](_images/16368e4a.png)

注意安装的时候选全部安装，包括服务器和组件。

### 初始化数据库

安装完成后会提示初始化数据库，如下：

![](_images/2dadd98b.png)

下面开始初始化实例，选择utf-8的编码，关闭大小写敏感：

![](_images/9915c9e9.png)

密码使用统一口令，例如Aa123456：

![](_images/3dd7c6dd.png)

完成后即可初始化实例：

![](_images/ccc29697.png)

![](_images/67a9d53f.png)

### 数据库迁移

使用达梦自带的DTS工具即可将mysql的数据库迁移到达梦数据库中。

打开DTS工具，新建一个工程如下：

![](_images/cf6e2755.png)

然后右键迁移，新建一个迁移：

![](_images/f6735aec.png)

选择mysql迁移到达梦：

![](_images/709f49e6.png)

输入mysql服务器连接信息，然后输入达梦的链接配置信息，进入到配置界面如下：

注意勾选保持对象名的小写配置，字符集转化选utf-8到utf-8

![](_images/c5239561.png)

如果没有失败项即代表迁移成功。

![](_images/57c1f85e.png)

## Guns程序适配

### 1.pom中用进入达梦数据库驱动

```xml
<dependency>
    <groupId>com.dameng</groupId>
    <artifactId>Dm8JdbcDriver18</artifactId>
    <version>8.1.1.49</version>
</dependency>
```

### 2.更改连接配置

打开application-local.yml，修改为oracle的相关配置

重点设置一下SCHEMA参数为数据库的名称。

```yml
# 达梦数据库
spring:
  datasource:
    driverClassName: dm.jdbc.driver.DmDriver
    url: jdbc:dm://192.168.254.129:5236?SCHEMA=GUNS&useUnicode=true&useJDBCCompliantTimezoneShift=true&useLegacyDatetimeCode=false&serverTimezone=Asia/Shanghai&useSSL=true&characterEncoding=UTF-8
    username: SYSDBA
    password: Aa123456

    # 连接池大小根据实际情况调整
    maxActive: 100
    maxPoolPreparedStatementPerConnectionSize: 100

    # 去掉wall的监控，只开启stat
    filters: stat
```

flyway不支持达梦数据库，所以关掉flyway的配置，在application.yml中，设置flyway为false

```yml
spring:
  flyway:
    enabled: false
```

### 3.启动程序


