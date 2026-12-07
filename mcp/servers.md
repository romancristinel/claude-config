# Inventar MCP

Regulă: un server = un singur loc de definire.

| Server | Definit în | Disponibil în | Note |
|---|---|---|---|
| Claude Docs | connector claude.ai | Chat, Cowork, Code (CLI + Desktop) | sincronizat prin cont |
| Google Drive | connector claude.ai | Chat, Cowork, Code (CLI + Desktop) | sincronizat prin cont |
| Slack | plugin `slack@claude-plugins-official` (`settings.json` → `enabledPlugins`) | CLI | pluginurile nu merg în sesiunile WSL din Desktop; în chat Slack vine ca connector claude.ai |

Fără MCP local: `claude_desktop_config.json` nu există; niciun `.mcp.json` în proiecte (verificat 2026-12-07).

## Adăugare server nou
- SaaS/remote → connector în claude.ai (apare automat peste tot).
- Doar pentru un proiect → `.mcp.json` în repo-ul proiectului (commit).
- Local, pentru toate proiectele din WSL → `claude mcp add --scope user …` și notat aici.
