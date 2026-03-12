# Local Ops Memory (Nanobot)

Last updated: 2026-03-12

## Runtime Setup
- Deployment: Docker Compose
- Service: `nanobot-gateway`
- Provider/Model: `zhipu` + `glm-4-flash`
- `maxTokens`: `4096`
- `contextWindowTokens`: `32768`
- Feishu: enabled (Long Connection), currently `allowFrom: ["*"]`

## Important Behavior
- Feishu receives a `THUMBSUP` reaction while processing.
- Reaction is auto-removed after final reply.
- Implementation file: `nanobot/channels/feishu.py`

## Critical Deployment Note
- Source code is **not bind-mounted** into running `nanobot-gateway`.
- After Python code edits, rebuild + recreate is required.

## Common Commands
- One-shot reload:
  - `./scripts/reload_gateway.sh`
- Manual reload:
  - `docker compose build nanobot-gateway`
  - `docker compose up -d --force-recreate nanobot-gateway`
- Logs:
  - `docker compose logs -f nanobot-gateway`
- Feishu reaction debug:
  - `docker compose logs -f nanobot-gateway | grep -Ei "tracking reaction|no reaction_id|add.*reaction|remove.*reaction|failed to remove reaction|error removing reaction"`

## Security Reminder
- Keep API secrets only in `~/.nanobot/config.json`.
- Do not commit secrets to repository files.

## TODO
- Add Feishu Drive/Doc capability:
  - Create a Feishu document directly under a target Drive folder URL/token.
  - Initial target path: `ECNU研三(下)/everyday/26.03月` (`folder token: W01IfgBP2lK9UidJCsFc7TaqnOh`).
