<p align="center">
  <a href="https://pandause.dev">
    <img src="https://raw.githubusercontent.com/panda-use/pandause/main/assets/pandause-icon.png" alt="PandaUse" width="112">
  </a>
</p>

<h1 align="center">PandaUse Homebrew Tap</h1>

<p align="center">
  Official Homebrew tap for the PandaUse computer-use and browser-use MCP server.
</p>

<p align="center">
  <a href="https://pandause.dev">Website</a> ·
  <a href="https://github.com/panda-use/pandause">MCP Server</a> ·
  <a href="https://github.com/panda-use/benchmarks">Benchmarks</a> ·
  <a href="https://www.npmjs.com/package/@pandause/pandause">npm</a>
</p>

## Install

```bash
brew install panda-use/tap/pandause
```

Supports macOS (Apple Silicon and Intel, bundled with `sg-macos`) and Linux (`arm64` and `x64`).

## Configure (`mcp.json`)

```json
{
  "mcpServers": {
    "pandause": {
      "command": "/opt/homebrew/bin/pandause",
      "env": {
        "BASETEN_API_KEY": "your-baseten-api-key"
      }
    }
  }
}
```

> `GEMINI_API_KEY`, `GOOGLE_API_KEY`, and `OPENAI_API_KEY` also work. On Intel Macs or Linux, check `which pandause` for your binary path.

## Upgrade

```bash
brew upgrade pandause
```

## License

MIT
