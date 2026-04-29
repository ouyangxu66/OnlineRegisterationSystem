# 在线挂号系统 - 后端

## 技术栈

- Java 17 + Spring Boot 3.2
- Spring Data JPA + MySQL 8.0
- JWT 认证
- Maven 构建

## 启动方式

```bash
# 1. 初始化数据库（首次运行）
mysql -u root -p < src/main/resources/schema.sql
mysql -u root -p < src/main/resources/data.sql

# 2. 修改数据库配置
# 编辑 src/main/resources/application.yml

# 3. 启动
mvn spring-boot:run
```

默认端口: 8080

## 项目结构

```
src/main/java/com/onlinereg/
├── config/        # JWT工具、CORS配置
├── controller/    # REST API接口
├── dto/           # 请求/响应数据模型
├── entity/        # JPA实体类
├── exception/     # 统一异常处理
├── repository/    # 数据访问层
└── service/       # 业务逻辑层
```
