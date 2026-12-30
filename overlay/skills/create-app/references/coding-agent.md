# Coding agent specifics

What is specific to Grok Build: where this plugin's manifest is, and the commands that
update it, sign in to a Kinotic server and add another one.

## Manifest and latest version

- **Installed manifest**, relative to the plugin's root: `.grok-plugin/plugin.json`
- **Latest manifest**:
  `https://raw.githubusercontent.com/kinotic-ai/grok-plugin/main/.grok-plugin/plugin.json`

## Update the plugin

Run `grok plugin update kinotic`. The new version loads in a new session; ask the user to
start one and continue the task there.

## Sign in to the server

Run `/mcps`, select `kinotic-os`, and press `i` to authenticate.

## Add another server

Add the server to `~/.grok/config.toml` with Kinotic's client ID for Grok Build, then
authenticate it from `/mcps`:

```toml
[mcp_servers.kinotic-os-test]
url = "<url>"
oauth_client_id = "https://kinotic.ai/oauth/grok-build-client.json"
```

## Client-metadata URL

The URL a Kinotic server lists in `kinotic.domain.oauth.allowedClientIds`:
`https://kinotic.ai/oauth/grok-build-client.json`
