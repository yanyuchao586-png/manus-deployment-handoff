# Manus Deployment Handoff

A Codex skill for preparing local or GitHub web projects for deployment through Manus.

## What It Does

- Inspects the project stack, commands, environment variables, and deployment shape.
- Chooses a GitHub or ZIP handoff path.
- Creates a clean Manus-ready ZIP package when needed.
- Writes deployment instructions, verification checks, and a copy-ready Manus prompt.
- Avoids packaging secrets, `.env`, `node_modules`, build output, logs, and local caches.

## Included Files

- `SKILL.md`: skill instructions and workflow.
- `scripts/package-manus.ps1`: Windows PowerShell packaging helper.
- `references/manus-deployment.md`: deployment checklist and prompt reference.
- `agents/openai.yaml`: Codex app metadata.

## Install

Copy this folder into your Codex skills directory:

```powershell
Copy-Item -Recurse . "$env:USERPROFILE\.codex\skills\manus-deployment-handoff"
```

## License

MIT
