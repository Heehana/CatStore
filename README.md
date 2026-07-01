# 猫咪商店 (Cat Store)

一个基于Java Servlet/JSP的猫咪及猫咪用品在线商城系统。

## 项目简介

猫咪商店是一个完整的电子商务平台，提供猫咪和猫咪用品的在线销售服务。系统采用MVC架构设计，使用Java Web技术栈开发，具备完整的用户管理、商品管理、购物车、订单处理和管理后台功能。

## 技术栈

- **后端**: Java Servlet, JSP, JavaBean
- **数据库**: MySQL
- **连接池**: c3p0
- **前端**: HTML, CSS, JavaScript, jQuery
- **邮件服务**: Jakarta Mail
- **报表导出**: Apache POI
- **服务器**: Tomcat (支持Servlet 3.1)
- **构建工具**: Maven/IDE直接构建

## 功能模块

### 一、前台用户功能

#### 1. 首页展示
- 精美的动画效果首页
- 商品分类展示（猫咪商城、猫咪用品商城）
- 响应式导航栏

#### 2. 用户管理
- **用户注册**: 新用户注册功能
- **Cookie记忆**: 自动记住用户邮箱信息
- **个人信息管理**: 填写/修改收货地址、联系方式等
- **邮件订阅**: 用户可以订阅商城邮件通知

#### 3. 商品浏览
- **商品分类浏览**:
  - 猫咪商城: 展示各种猫咪品种
  - 猫咪用品商城: 展示猫咪相关用品
- **商品详情**: 查看商品详细信息、价格、折扣等
- **商品图片**: 支持商品图片展示

#### 4. 购物车功能
- **添加商品**: 将商品添加到购物车
- **修改数量**: 调整购物车商品数量
- **删除商品**: 从购物车移除商品
- **查看购物车**: 查看已选商品列表和总价

#### 5. 订单功能
- **订单确认**: 填写收货信息和支付信息
- **订单生成**: 自动生成订单号和订单详情
- **邮件通知**: 订单完成后自动发送确认邮件
- **订单查看**: 查看订单详情

### 二、后台管理功能

#### 1. 商品管理
- **商品列表**: 查看所有商品信息
- **添加商品**: 
  - 添加新商品信息
  - 上传商品图片（支持JPG/PNG，最大2MB）
  - 设置商品价格、原价、折扣标签
  - 设置商品分类和描述
- **编辑商品**: 修改商品信息
- **删除商品**: 下架商品（软删除）
- **重新上架**: 恢复已下架商品

#### 2. 订单管理
- **订单列表**: 查看所有未处理订单
- **订单详情**: 查看订单详细信息
- **订单处理**: 处理客户订单

#### 3. 报表管理
- **用户邮箱报表**: 导出所有用户邮箱信息（Excel格式）
- **下载明细报表**: 按时间范围导出商品下载记录（Excel格式）

#### 4. 参数设置
- 系统参数配置

### 三、安全功能

- **表单认证**: 基于表单的用户认证
- **角色授权**: 
  - service角色: 客服人员
  - programmer角色: 程序员
- **受保护资源**: /admin/* 路径下的所有资源需要认证
- **Session管理**: 基于Cookie的Session跟踪

### 四、其他功能

- **错误处理**:
  - 404错误页面
  - Java异常错误页面
  - SQL错误页面
- **下载记录**: 记录用户的商品下载行为
- **Cookie管理**: 删除用户Cookie功能

## 项目结构

```
catstore/
├── src/main/
│   ├── java/
│   │   └── catstore/
│   │       ├── business/          # 业务实体类
│   │       │   ├── Cart.java           # 购物车
│   │       │   ├── Download.java       # 下载记录
│   │       │   ├── Invoice.java        # 订单
│   │       │   ├── LineItem.java       # 订单项
│   │       │   ├── Product.java        # 商品
│   │       │   └── User.java           # 用户
│   │       ├── controllers/       # 控制器(Servlet)
│   │       │   ├── AdminController.java     # 管理员控制器
│   │       │   ├── CatalogController.java   # 商品目录控制器
│   │       │   ├── OrderController.java     # 订单控制器
│   │       │   └── UserController.java      # 用户控制器
│   │       ├── data/               # 数据访问层
│   │       │   ├── DBUtil.java             # 数据库工具类
│   │       │   ├── DataSourceUtils.java    # 数据源工具
│   │       │   ├── DownloadDB.java         # 下载数据访问
│   │       │   ├── InvoiceDB.java          # 订单数据访问
│   │       │   ├── LineItemDB.java         # 订单项数据访问
│   │       │   ├── ProductDB.java          # 商品数据访问
│   │       │   ├── ReportDB.java           # 报表数据访问
│   │       │   ├── SQLUtil.java            # SQL工具类
│   │       │   └── UserDB.java              # 用户数据访问
│   │       └── util/              # 工具类
│   │           ├── CookieUtil.java         # Cookie工具
│   │           ├── MailUtil.java           # 邮件工具
│   │           └── MusicStoreContextListener.java
│   └── webapp/
│       ├── admin/                 # 管理后台页面
│       │   ├── index.jsp              # 管理首页
│       │   ├── addProduct.jsp         # 添加商品页面
│       │   ├── adminProducts.jsp      # 商品管理页面
│       │   ├── invoice.jsp            # 订单详情页面
│       │   ├── invoices.jsp           # 订单列表页面
│       │   ├── parameters.jsp          # 参数设置页面
│       │   └── reports.jsp            # 报表页面
│       ├── cart/                  # 购物车相关页面
│       │   ├── cart.jsp               # 购物车页面
│       │   ├── complete.jsp           # 订单完成页面
│       │   ├── credit_card.jsp        # 支付信息页面
│       │   ├── invoice.jsp            # 订单确认页面
│       │   └── user.jsp              # 用户信息页面
│       ├── catalog/               # 商品目录页面
│       │   ├── index.jsp              # 商城首页
│       │   ├── register.jsp           # 注册页面
│       │   ├── cats/                  # 猫咪分类
│       │   │   └── index.jsp
│       │   └── products/              # 用品分类
│       │       └── index.jsp
│       ├── common/                # 公共组件
│       │   ├── navbar.jsp            # 导航栏
│       │   ├── footer.jsp            # 页脚
│       │   └── footer2.jsp           # 页脚2
│       ├── customer_service/       # 客服页面
│       │   └── index.jsp
│       ├── email/                 # 邮件订阅页面
│       │   ├── index.jsp
│       │   └── thanks.jsp
│       ├── images/                # 图片资源
│       ├── scripts/               # JavaScript脚本
│       │   ├── common.js
│       │   ├── functions.js
│       │   └── data/
│       ├── styles/                # 样式文件
│       │   ├── base.css
│       │   ├── main1.css
│       │   ├── main2.css
│       │   └── ...
│       ├── WEB-INF/
│       │   ├── web.xml               # Web配置文件
│       │   ├── lib/                  # 依赖库
│       │   ├── jsp/
│       │   └── tags/
│       ├── index.jsp                # 网站首页
│       ├── login.jsp                # 登录页面
│       ├── login_error.jsp          # 登录错误页面
│       ├── delete_cookies.jsp       # 删除Cookie页面
│       ├── error_404.jsp           # 404错误页面
│       ├── error_java.jsp          # Java异常页面
│       └── error_sql.jsp           # SQL错误页面
└── sql_Script/                   # 数据库脚本
    ├── createTableDownload.sql
    ├── createTableInvoice.sql
    ├── createTableLineitem.sql
    ├── createTableProduct.sql
    ├── createTableUser.sql
    └── insertTableProduct.sql
```

## 数据库设计

系统包含以下主要数据表：

1. **Products表**: 商品信息
   - 商品编码、名称、分类、价格、原价、折扣标签、描述、图片、是否收藏、是否上架

2. **User表**: 用户信息
   - 用户ID、姓名、邮箱、公司名、地址、城市、州/省、邮编、国家、信用卡信息

3. **Invoice表**: 订单信息
   - 订单号、用户ID、订单日期、是否处理

4. **LineItem表**: 订单项
   - 订单项ID、订单号、商品编码、数量

5. **Download表**: 下载记录
   - 下载ID、用户ID、商品编码、下载日期

## 安装和运行

### 前置要求
- JDK 8 或更高版本
- Tomcat 8.5 或更高版本
- MySQL 5.7 或更高版本

### 安装步骤

1. **克隆或下载项目到本地**

2. **创建数据库**
   ```sql
   CREATE DATABASE catstore;
   USE catstore;
   ```
   
3. **执行数据库脚本**
   - 按顺序执行 `sql_Script/` 目录下的SQL文件
   - 先创建表，再插入初始数据

4. **配置数据库连接**
   - 修改 `src/main/java/c3p0-config.xml`
   - 配置数据库连接信息（URL、用户名、密码）

5. **配置邮件服务**
   - 修改 `MailUtil.java` 中的邮件服务器配置
   - 配置SMTP服务器地址和认证信息

6. **配置管理员账户**
   - 在Tomcat的 `tomcat-users.xml` 中添加管理员角色和用户
   ```xml
   <role rolename="service"/>
   <role rolename="programmer"/>
   <user username="admin" password="your_password" roles="service,programmer"/>
   ```

7. **部署项目**
   - 使用IDE（如Eclipse、IntelliJ IDEA）部署到Tomcat
   - 或构建WAR包后部署到Tomcat

8. **启动Tomcat服务器**

9. **访问应用**
   - 前台首页: `http://localhost:8080/catstore/`
   - 后台管理: `http://localhost:8080/catstore/admin/`

## 主要依赖

项目使用的第三方库（位于 `WEB-INF/lib/` 目录）：

- **c3p0-0.9.5.5.jar**: 数据库连接池
- **mysql-connector-j-9.3.0.jar**: MySQL驱动
- **jakarta.mail-2.0.1.jar**: 邮件服务
- **jakarta.servlet.jsp.jstl-3.0.1.jar**: JSTL标签库
- **poi-5.4.1.jar**: Excel报表生成
- **log4j-api-2.24.3.jar**: 日志框架
- **commons-io-2.19.0.jar**: IO工具

## 主要特性

- **MVC架构**: 清晰的分层设计
- **连接池管理**: 使用c3p0提高数据库性能
- **表单验证**: 前后端双重验证
- **安全认证**: 基于角色的访问控制
- **文件上传**: 支持商品图片上传
- **邮件通知**: 自动发送订单确认邮件
- **报表导出**: Excel格式报表下载
- **错误处理**: 友好的错误提示页面
- **响应式设计**: 适配不同设备

## 开发者信息

本项目为学习和演示用途开发，展示了Java Web开发的主要技术和最佳实践。

## 版本历史

- v1.0: 基础商城功能
  - 用户注册、登录
  - 商品浏览、购物车
  - 订单管理
  - 管理后台

## 许可证

本项目仅供学习和研究使用。