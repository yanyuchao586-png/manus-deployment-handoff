---
name: manus-deployment-handoff
description: Package and hand off web projects for Manus online deployment. Use when the user asks to migrate a project to Manus, deploy through the Manus web app, prepare a Manus upload ZIP, generate Manus deployment prompts, list required environment variables, or convert a local/GitHub project into Manus-ready deployment instructions.
---

# Manus Deployment Handoff

Use this skill to prepare a local or GitHub web project for Manus online deployment. The output should make it easy for the user to give Manus either a GitHub branch/PR or a clean ZIP package plus an exact AI prompt.

## Workflow

1. Inspect the project shape.
   - Identify framework, build command, start command, database, ORM, environment variables, and deployment target.
   - Prefer reading `package.json`, `.env.example`, Docker files, ORM config, README, and existing deployment docs.

2. Choose handoff mode.
   - Prefer GitHub when the project is already pushed or can safely be pushed.
   - Use ZIP when the user needs to upload files directly to the Manus web app.
   - Never include `.env`, secrets, `node_modules`, `dist`, `.git`, `.publish`, logs, caches, or temporary test output.

3. Package the project when ZIP handoff is needed.
   - Use `scripts/package-manus.ps1` on Windows/PowerShell projects when available.
   - Include source code, lockfiles, deployment config, migrations, seed scripts, tests, and documentation.
   - Copy the final ZIP to an easy user-facing location such as Desktop when useful.

4. Prepare Manus instructions.
   - Write a short deployment summary.
   - List required environment variables with placeholder values.
   - Provide install, migration, build, start, and health-check commands.
   - Include a copy-ready prompt the user can paste into Manus.
   - Use the bilingual templates in `references/prompt-templates.md` when the user works in Chinese or asks for a polished handoff.

5. Verify what can be verified locally.
   - Run tests and build commands if dependencies are available.
   - Validate schemas or config when possible.
   - Clearly state what could not be verified, especially database or cloud-only steps.

## Manus Prompt Template

Customize this template with the project's actual stack, commands, env vars, and repository or ZIP details:

```text
Please deploy this project to the Manus online environment.

Project source:
[GitHub repository URL plus branch/PR, or note that I uploaded a ZIP package]

Tech stack:
[for example: React + Vite frontend, Node.js/Express backend, Prisma + MySQL database]

Please complete:
1. Install dependencies: [install command]
2. Configure the database: [database type]
3. Set environment variables: [env var list]
4. Run migrations and seed data: [migration and seed commands]
5. Build the project: [build command]
6. Start the online service: [start command]
7. Verify health checks and core workflows: [health endpoint and smoke tests]

Do not add unrequested features. Deploy the existing system first.
```

## Environment Variable Rules

- Never invent real secrets. Use placeholders such as `replace-with-strong-password` or `generate-a-long-random-secret`.
- Always include database connection variables, session/JWT secrets, app port, public origin/domain, and admin bootstrap credentials when present.
- Tell the user to change default admin passwords before production.

## References

- For a detailed checklist and example prompt, read `references/manus-deployment.md`.
- For English and Chinese copy-ready Manus prompts, read `references/prompt-templates.md`.
- For an end-to-end handoff example, read `examples/example-handoff.md`.
- For ZIP packaging, run `scripts/package-manus.ps1`.
