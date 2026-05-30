# Example Manus Handoff

## Project Summary

- Source: `https://github.com/example/acme-dashboard`, branch `main`
- Stack: React + Vite frontend, Express API, Prisma + MySQL
- Handoff mode: GitHub repository preferred; ZIP fallback created at `C:\Users\User\Desktop\acme-dashboard-manus.zip`

## Required Environment Variables

- `DATABASE_URL`: MySQL connection string, use `replace-with-manus-database-url`
- `JWT_SECRET`: session signing secret, use `generate-a-long-random-secret`
- `ADMIN_EMAIL`: first admin account email
- `ADMIN_PASSWORD`: temporary bootstrap credential placeholder, change after deployment

## Commands

```bash
npm install
npm run prisma:generate
npm run prisma:migrate
npm run build
npm start
```

## Verification

- `GET /api/health` returns `200`.
- Admin can log in.
- Create/read/update task flow succeeds.
- Export report flow downloads a file.

## Copy-Ready Prompt

```text
Please deploy this project to the Manus online environment.

Project source:
- Repository: https://github.com/example/acme-dashboard
- Branch: main

Tech stack:
- Frontend: React + Vite
- Backend: Express
- Database/ORM: MySQL + Prisma

Required environment variables:
- DATABASE_URL=replace-with-manus-database-url
- JWT_SECRET=generate-a-long-random-secret
- ADMIN_EMAIL=replace-with-admin-email
- ADMIN_PASSWORD: replace-with-temporary-bootstrap-credential

Deployment steps:
1. Install dependencies: npm install
2. Generate Prisma client: npm run prisma:generate
3. Run migrations: npm run prisma:migrate
4. Build: npm run build
5. Start: npm start

Verification:
- Check GET /api/health.
- Log in with the bootstrap admin account.
- Create and update one task.
- Export one report.

Please deploy the existing system first. Do not add unrequested features before the first working deployment is verified.
```
