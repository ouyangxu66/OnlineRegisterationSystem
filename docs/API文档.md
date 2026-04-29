# API 接口文档

## 基本信息

- **Base URL**: `http://localhost:8080/api`
- **Content-Type**: `application/json`
- **认证方式**: Bearer Token（在 Header 中携带 `Authorization: Bearer <token>`）

## 状态码说明

| 状态码 | 说明 |
|--------|------|
| 200 | 请求成功 |
| 201 | 创建成功 |
| 400 | 业务错误（参数校验失败、业务规则冲突等） |
| 401 | 未登录或 Token 无效 |
| 500 | 服务器内部错误 |

## 通用响应格式

```json
{
  "code": 200,
  "message": "success",
  "data": { ... }
}
```

---

## 一、用户模块

### 1.1 用户注册

`POST /user/register`

**请求参数：**

```json
{
  "username": "zhangsan",
  "password": "123456",
  "phone": "13800138000",
  "email": "zhangsan@example.com"
}
```

**响应示例：**

```json
{
  "code": 200,
  "message": "注册成功",
  "data": {
    "token": "eyJhbGciOiJIUzI1NiJ9...",
    "userId": 1,
    "username": "zhangsan"
  }
}
```

### 1.2 用户登录

`POST /user/login`

**请求参数：**

```json
{
  "username": "zhangsan",
  "password": "123456"
}
```

**响应示例：**

```json
{
  "code": 200,
  "message": "登录成功",
  "data": {
    "token": "eyJhbGciOiJIUzI1NiJ9...",
    "userId": 1,
    "username": "zhangsan"
  }
}
```

---

## 二、科室模块

### 2.1 获取科室列表

`GET /departments`

**响应示例：**

```json
{
  "code": 200,
  "message": "success",
  "data": [
    {
      "id": 1,
      "name": "内科",
      "description": "诊治内科系统常见病、多发病及疑难危重疾病"
    },
    {
      "id": 2,
      "name": "外科",
      "description": "开展各类外科手术及术后康复治疗"
    }
  ]
}
```

---

## 三、医生模块

### 3.1 获取科室下的医生列表

`GET /departments/{departmentId}/doctors`

**响应示例：**

```json
{
  "code": 200,
  "message": "success",
  "data": [
    {
      "id": 1,
      "name": "张明",
      "title": "主任医师",
      "specialty": "高血压、冠心病、心力衰竭",
      "introduction": "从事内科临床工作30余年，对心血管疾病有丰富经验"
    }
  ]
}
```

### 3.2 获取医生排班

`GET /doctors/{doctorId}/schedules`

**响应示例：**

```json
{
  "code": 200,
  "message": "success",
  "data": [
    {
      "id": 1,
      "doctorId": 1,
      "scheduleDate": "2026-04-30",
      "timeSlot": "MORNING",
      "totalQuota": 15,
      "availableQuota": 13,
      "status": "AVAILABLE"
    }
  ]
}
```

---

## 四、就诊人模块（需登录）

### 4.1 获取就诊人列表

`GET /patients`

**响应示例：**

```json
{
  "code": 200,
  "message": "success",
  "data": [
    {
      "id": 1,
      "name": "张三",
      "idCard": "110101199001011234",
      "phone": "13800138000",
      "createdAt": "2026-04-29 10:00:00"
    }
  ]
}
```

### 4.2 添加就诊人

`POST /patients`

**请求参数：**

```json
{
  "name": "张三",
  "idCard": "110101199001011234",
  "phone": "13800138000"
}
```

---

## 五、预约模块（需登录）

### 5.1 提交预约

`POST /appointments`

**请求参数：**

```json
{
  "patientId": 1,
  "scheduleId": 1
}
```

**响应示例：**

```json
{
  "code": 200,
  "message": "预约成功",
  "data": {
    "id": 1,
    "appointmentNo": "GH20260429A1B2C3D4",
    "patientName": "张三",
    "patientIdCard": "110101199001011234",
    "doctorName": "张明",
    "doctorTitle": "主任医师",
    "departmentName": "内科",
    "appointmentDate": "2026-04-30",
    "timeSlot": "上午",
    "status": "待就诊",
    "createdAt": "2026-04-29 10:30:00"
  }
}
```

### 5.2 获取预约记录

`GET /appointments`

### 5.3 取消预约

`PUT /appointments/{id}/cancel`

**响应示例：**

```json
{
  "code": 200,
  "message": "取消成功",
  "data": null
}
```

---

## 完整业务流程API调用顺序

1. `POST /user/register` 或 `POST /user/login` → 获取 token
2. `GET /departments` → 获取科室列表
3. `GET /departments/{id}/doctors` → 获取科室下的医生
4. `GET /doctors/{id}/schedules` → 获取医生的排班
5. `GET /patients` → 获取就诊人列表
6. `POST /patients` → 添加就诊人（如需）
7. `POST /appointments` → 提交预约
8. `GET /appointments` → 查看预约记录
9. `PUT /appointments/{id}/cancel` → 取消预约
