<div align="center">

# 🏠 huji · 户籍管理系统

**基于 SSM（Spring + SpringMVC + MyBatis + JSP）的户籍信息管理 · 课程设计 / 学习项目**

<img src="https://img.shields.io/badge/Java-8-ED8B00?style=for-the-badge&logo=openjdk&logoColor=white" alt="java" />
<img src="https://img.shields.io/badge/Spring-4.3.6-6DB33F?style=for-the-badge&logo=spring&logoColor=white" alt="spring" />
<img src="https://img.shields.io/badge/MyBatis-3.4.6-C71A36?style=for-the-badge" alt="mybatis" />
<img src="https://img.shields.io/badge/JSP-JSTL-FF5E1A?style=for-the-badge" alt="jsp" />
<img src="https://img.shields.io/badge/MySQL-5.7-4479A1?style=for-the-badge&logo=mysql&logoColor=white" alt="mysql" />
<img src="https://img.shields.io/badge/Tomcat-8.5%20%2F%209-F8D847?style=for-the-badge&logo=apachetomcat&logoColor=141321" alt="tomcat" />

</div>

## 📖 项目简介

一个典型的 **SSM + JSP 后台管理系统**：围绕「户籍、迁入、迁出、反馈、公告、用户」六个模块做增删改查、搜索与分页，带图形验证码登录、登录拦截器和角色区分（管理员 / 普通用户）。代码结构简单直白，适合作为 SSM 入门、课设模板或 CRUD 练习参考。

## ✨ 功能模块

- 🔐 登录 / 注册 / 注销，图形验证码校验
- 🪪 户籍管理：户籍列表、新增、编辑、详情、删除、按姓名搜索
- ➡️ 迁入管理：迁入登记、列表、编辑、删除
- ⬅️ 迁出管理：迁出登记、列表、编辑、删除
- 📢 公告管理：公告列表、新增、编辑、删除
- 💬 反馈管理：反馈列表、新增、编辑、删除
- 👥 用户管理：用户列表、新增、编辑、删除，区分「管理员 / 普通用户」
- 🔒 `LoginInterceptor` 登录拦截、角色权限控制
- 📄 通用分页 `PageBean`

## 🧱 技术栈

| 分类 | 技术 |
| :--- | :--- |
| 后端框架 | Spring 4.3.6、Spring MVC、MyBatis 3.4.6 + mybatis-spring 1.3.2 |
| 视图层 | JSP、JSTL、CSS（无前端框架） |
| 数据库 | MySQL 5.7（`mysql-connector-java 5.1.47`，库名 `huji`） |
| 其他 | fastjson 1.2.75、Servlet 3.1、Log4j |
| 构建 / 运行 | Maven（war 包）、Tomcat 8.5 / 9、JDK 8 |

## 📁 目录结构

```text
huji-household-ssm/
├── pom.xml
├── sql/
│   └── huji.sql                     # 数据库脚本（原项目未提供，已按 Mapper 补全）
└── src/main/
    ├── java/com/demo/
    │   ├── controller/              # Auth / User / Household / Immigration / Outmigration / Notice / Feedback
    │   ├── service/ + service/impl/ # 业务层
    │   ├── dao/                     # MyBatis Mapper 接口
    │   ├── vo/                      # 实体：User、Household、Immigration、Outmigration、Notice、Feedback
    │   └── util/                    # LoginInterceptor、PageBean、Util
    ├── resources/
    │   ├── applicationContext.xml   # Spring + 数据源 + MyBatis 配置
    │   ├── springmvc-config.xml     # Spring MVC 配置
    │   ├── mybatis-config.xml
    │   └── mapper/*.xml             # SQL 映射文件
    └── webapp/                      # JSP 页面（login.jsp、*_list.jsp、*_add.jsp 等）与静态资源
```

## 🚀 快速开始

### 1. 准备环境

- JDK 8
- Maven 3.x
- MySQL 5.7（MySQL 8 也可运行，建议使用 `mysql-connector-java 8.x`）
- Tomcat 8.5 / 9.x

### 2. 导入数据库

| 说明 | 原项目目录中**没有** `.sql` 文件。本仓库根据 `mapper/*.xml` 和实体类整理补全了 `sql/huji.sql`，已包含 6 张表的结构和示例数据。 |
| :--- | :--- |

在 MySQL 中直接执行 `sql/huji.sql`，会自动创建 `huji` 数据库。

### 3. 修改数据库配置

编辑 `src/main/resources/applicationContext.xml`（原项目默认 root / root）：

```xml
<property name="url" value="jdbc:mysql://localhost:3306/huji?useUnicode=true&amp;characterEncoding=utf-8&amp;useSSL=false&amp;serverTimezone=Asia/Shanghai" />
<property name="username" value="root" />
<property name="password" value="root" />
```

### 4. 启动项目

Maven 打包 `war` 后部署到 Tomcat，或在 IDEA 中配置 Tomcat 运行（Application context 设为 `/huji`）：

| 入口 | 地址 |
| :--- | :--- |
| 登录页 | http://localhost:8080/huji/ （`web.xml` 默认页为 `login.jsp`） |

### 5. 内置账号

| 角色 | 账号 | 密码 |
| :--- | :--- | :--- |
| 管理员 | `admin` | `123456` |
| 普通用户 | `user` | `123456` |

> 只有 `user_type = '管理员'` 的用户可以新增/编辑数据（JSP 中按钮会按角色禁用）。

## ⚠️ 注意事项 / 已知问题

- 这是一个较早期的课程练习项目（Spring 4 + JSP + 明文密码），**仅供学习参考**，请勿直接用于生产或原样提交毕业设计。
- 原项目注册逻辑中 `vo.setUserType("普通用户")` 被注释掉了，页面注册的新账号 `user_type` 为空。本仓库的 `sql/huji.sql` 已内置管理员账号；如需把注册账号设为管理员：
  ```sql
  UPDATE T_USER SET user_type = '管理员' WHERE username = '你的账号';
  ```
- 密码为明文存储与比对，登录接口包含图形验证码校验，仅适合本地练习。
- `showSQL` 和日志输出在 `applicationContext.xml` / `log4j` 中按需调整。
- 仓库已剔除 `target/` 等编译产物和 IDE 配置。

## 📜 声明

- 本项目为个人在校期间的课程练习整理存档，**仅供学习交流**，请勿用于商业用途。
- 补充的 `sql/huji.sql` 仅根据项目 Mapper 反推生成，字段长度/类型可能与原有库略有差异，如有原库请以原库为准。

## ☕ 支持一下

<p align="center">
  <i>代码不易，如果这个项目帮到了你，欢迎请我喝杯咖啡、给我加个油 ⚡</i>
</p>

<p align="center">
  <img src="./assets/reward-code.png" width="190" alt="微信赞赏码" />
</p>

<p align="center">
  <sub>📱 微信扫一扫 · 金额随意 · 感谢每一份支持 💛</sub>
</p>

---

<div align="center"><sub>整理自早期课程练习 · 仓库维护：<a href="https://github.com/zcs44944">zcs44944</a></sub></div>
