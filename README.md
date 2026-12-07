# claude-config

Sursa unică pentru configurarea Claude Code (CLI în WSL + Desktop → Code în sesiuni WSL) și pentru skills urcate în claude.ai.

| Item | Consumat de |
|---|---|
| `CLAUDE.md` | `~/.claude/CLAUDE.md` (symlink) |
| `settings.json` | `~/.claude/settings.json` (symlink, doar dacă există în repo) |
| `agents/`, `skills/`, `commands/` | `~/.claude/...` (symlink) |
| `skills/` | + `dist/*.skill` → upload în claude.ai |
| `mcp/servers.md` | inventar: unde e definit fiecare server MCP |

## Instalare (în WSL)
```bash
bash /mnt/c/Users/Cristi/claude-config/scripts/link.sh
```
Scriptul importă în repo ce există deja în `~/.claude` (agents/skills/commands/settings.json), face backup și pune symlink-urile.

## Flux zilnic
1. Editezi în repo → `git commit`.
2. Ai modificat un skill folosit și în chat → `bash scripts/package-skills.sh` → urci `dist/<nume>.skill` în claude.ai.
3. Ai modificat MCP în `claude_desktop_config.json` → în WSL: `claude mcp add-from-claude-desktop`.

## Reguli
- Desktop → Code: doar sesiuni **WSL** (aceeași `~/.claude` ca CLI-ul).
- Pluginurile nu merg în sesiunile WSL din Desktop → agents/skills/hooks ca fișiere aici, nu ca plugin.
- Nu intră în repo: `~/.claude.json`, `.credentials.json`, `projects/`, history.
- Reguli de comunicare/implementare modificate în `CLAUDE.md` → actualizează și preferințele din claude.ai (Settings → Instructions for Claude). Sursa de adevăr e `CLAUDE.md`; în chat ajung doar Comunicare + Implementare, fără Workflow.
- Skill-uri claude.ai fără rost în cod: dezactivate prin `skillOverrides` în `settings.json`; reactivare per proiect în `.claude/settings.local.json`.
