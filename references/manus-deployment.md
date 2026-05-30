# Manus Deployment Handoff Reference

## Minimum Output

When preparing a Manus deployment handoff, return:

- GitHub repository, branch, and PR URL if available.
- ZIP path and extracted folder path if a ZIP was created.
- Required environment variables.
- Deployment commands.
- Verification checklist.
- A copy-ready Manus prompt.

## Clean ZIP Contents

Include:

- `package.json`, lockfiles, config files.
- Source directories such as `src`, `server`, `api`, `prisma`, `tests`.
- Database migrations and seed scripts.
- `Dockerfile`, `docker-compose.yml`, entrypoint scripts when present.
- `.env.example`, README, deployment notes.

Exclude:

- `.env`, `.git`, `node_modules`, `dist`, `build`, `.publish`, `.cache`, logs, coverage, local test extraction folders, uploaded archives.

## Common Node Full-Stack Commands

```bash
npm install
npm run prisma:generate
npm run prisma:migrate
npm run prisma:seed
npm run build
npm start
```

If there is no Prisma, omit Prisma commands. If the app uses another ORM or migration tool, replace with the project's own commands.

## Common Verification

- `GET /api/health` returns a healthy response when available.
- Login page loads.
- Admin bootstrap account can log in.
- Database tables exist and seed data is present.
- One create/read/update workflow succeeds.
- Role or permission boundaries work for one admin and one normal user.
- File export or backup flow works when provided.

## Manus Prompt Example

```text
Please deploy this project to the Manus online environment.

Project source:
- GitHub repository: [repository URL]
- Branch: [branch name]
- Pull request: [PR URL]

If GitHub access is unavailable, use the ZIP package I uploaded.

Tech stack:
[frontend], [backend], [database/ORM]

Required environment variables:
[ENV_NAME]="[placeholder]"

Deployment commands:
[commands]

Verification checklist:
[checks]

Do not add unrequested features. First deploy the existing system as-is.
```
