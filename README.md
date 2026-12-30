# Kinotic Plugin for Grok Build

Build [Kinotic](https://kinotic.ai) applications with xAI's Grok Build. The plugin connects
Grok Build to Kinotic OS through the platform's MCP server and teaches it the Kinotic
programming model, so you can go from nothing to a working application: sign up, create an
application and its project, and develop and deploy entities, services, and frontends.

For Claude and Codex, use [kinotic-ai/agent-plugin](https://github.com/kinotic-ai/agent-plugin).

## Installation

```
grok plugin install kinotic-ai/grok-plugin --trust
```

If you installed the plugin from `kinotic-ai/agent-plugin`, uninstall that one first:

```
grok plugin uninstall kinotic
```

Then run `/mcps` in Grok Build, select `kinotic-os`, and press `i` to sign in. Your browser
opens the Kinotic OS login page, where you can also sign up. To start an application, ask for
one or run `/new-app`.

The plugin connects to Kinotic Cloud (`https://api.kinotic.ai/mcp`). To use a self-hosted or
local Kinotic OS, see "Add another server" in
[coding-agent.md](skills/create-app/references/coding-agent.md).

## Maintaining this plugin

**Do not edit `skills/` or `commands/` here.** They are copied from
[kinotic-ai/agent-plugin](https://github.com/kinotic-ai/agent-plugin), and the next sync
overwrites them. Change them there.

| Path | Edited in |
|---|---|
| `skills/`, `commands/`, the version in `.grok-plugin/plugin.json` | `agent-plugin`; copied here |
| `overlay/` | Here. Each file replaces the copied file at the same path |
| The rest of `.grok-plugin/plugin.json`, this README | Here |

The **Sync from agent-plugin** workflow runs every day, and on demand from the Actions tab.
When `agent-plugin`'s `main` has changed, it opens a pull request, or updates the one that is
open; merging it releases the version. The workflow needs **Settings → Actions → General →
Allow GitHub Actions to create and approve pull requests**. GitHub turns off scheduled
workflows in a public repository after 60 days without activity; turn it back on in the
Actions tab.

To sync by hand, run `scripts/sync.sh`. It needs `git` and `jq`.

The manifest names the OAuth client Grok Build signs in with,
`https://kinotic.ai/oauth/grok-build-client.json`, because Grok Build has no client metadata
document of its own. Do not add a root `plugin.json`: Grok Build would read it in place of
`.grok-plugin/plugin.json`.
