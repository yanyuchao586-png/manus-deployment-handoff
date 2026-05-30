# Manus Prompt Templates

Use these templates after replacing every bracketed placeholder with project-specific information. Keep secrets as placeholders.

## English

```text
Please deploy this project to the Manus online environment.

Project source:
- Repository or ZIP: [repository URL, branch, PR, or uploaded ZIP name]
- Target branch: [branch name]

Tech stack:
- Frontend: [framework]
- Backend: [framework/runtime]
- Database/ORM: [database and ORM]

Required environment variables:
- [ENV_NAME]=[placeholder value and purpose]

Deployment steps:
1. Install dependencies: [command]
2. Configure the database: [command or manual step]
3. Run migrations/seeds: [command]
4. Build: [command]
5. Start: [command]

Verification:
- [health check]
- [login or core workflow]
- [database or export check]

Please deploy the existing system first. Do not add unrequested features before the first working deployment is verified.
```

## Chinese

```text
请把这个项目部署到 Manus 线上环境。

项目来源：
- 仓库或 ZIP：[仓库地址、分支、PR，或已上传的 ZIP 文件名]
- 目标分支：[分支名]

技术栈：
- 前端：[框架]
- 后端：[框架或运行时]
- 数据库/ORM：[数据库和 ORM]

需要配置的环境变量：
- [ENV_NAME]=[占位值和用途说明]

部署步骤：
1. 安装依赖：[命令]
2. 配置数据库：[命令或人工步骤]
3. 执行迁移/初始化数据：[命令]
4. 构建项目：[命令]
5. 启动服务：[命令]

验证清单：
- [健康检查]
- [登录或核心业务流程]
- [数据库或导出检查]

请先部署现有系统并验证可用。首版部署前不要添加未请求的新功能。
```
