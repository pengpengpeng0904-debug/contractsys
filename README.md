# ContractSys

企业内部合同管理系统（ToB）初步可运行平台结构。

## 目录
- `backend/` Spring Boot 后端（含健康检查接口）
- `frontend/` Vue3 + Element Plus 前端（登录页 + 合同台账静态页）
- `infra/` PostgreSQL + Redis 本地依赖

## 本地启动
1. 启动基础依赖：
   ```bash
   cd infra && docker compose up -d
   ```
2. 启动后端：
   ```bash
   cd backend && mvn spring-boot:run
   ```
   健康检查：`http://localhost:8080/api/system/health`
3. 启动前端：
   ```bash
   cd frontend && npm install && npm run dev
   ```

## SQL
- MVP 表结构：`backend/src/main/resources/db/mvp_schema.sql`
