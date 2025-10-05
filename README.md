# plantuml devcontainer

This is my personal setups as devcontainer when I work on PlantUML files.

## Setup

Open this directory by VSCode. The devcontainer has plantuml and claude so that we can take advantage of AI agent coding on `puml` files.
This devcontaienr expects the auth token is stored in 1Password, but you can ignore this and use the token as a string if you need.

### 1Password CLI

Signin on `op` command:

```
eval $(op signin)
```

## Claude Code

NOTE: Update `op://Private/Foo/credential` as where your API key is stored.

```
ANTHROPIC_AUTH_TOKEN=$(op read "op://Private/Foo/credential") claude
```

If you are using LLM Gateway, use these variables also, for example:

```
ANTHROPIC_AUTH_TOKEN=$(op read "op://Private/Foo/credential") \
ANTHROPIC_BASE_URL="https://your-own-server" \
ANTHROPIC_MODEL=anthropic/claude-sonnet-4-20250514 \
claude
```

## Plant UML preview

This devcontainer uses plantuml server running on container and [PlantUML](https://marketplace.visualstudio.com/items?itemName=jebbs.plantuml) extension. (see devcontainer.json)
You can preview the puml file by opening the preview window by this extension. The keyboard shortcut is `alt + D`.