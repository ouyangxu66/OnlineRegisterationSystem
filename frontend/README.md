# 在线挂号系统 - 前端

## 技术栈

- Vue 3 + TypeScript
- Vue Router 4
- Axios
- Vite 构建

## 启动方式

```bash
npm install
npm run dev
```

默认端口: 5173，已配置代理到后端 8080 端口。

## 页面列表

| 路由 | 页面 | 说明 |
|------|------|------|
| /login | 登录/注册 | 用户登录和注册 |
| /departments | 科室列表 | 展示所有科室 |
| /departments/:id/doctors | 医生列表 | 科室下的医生 |
| /doctors/:id/schedules | 排班列表 | 医生排班和号源 |
| /appointments/create | 创建预约 | 选择就诊人确认预约 |
| /appointments/success | 预约成功 | 预约详情和注意事项 |
| /appointments | 预约记录 | 查看和取消预约 |
| /patients | 就诊人管理 | 添加和管理就诊人 |
