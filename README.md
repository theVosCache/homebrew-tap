# theVosCache Homebrew Tap

CLI tools and desktop apps by theVosCache, as Homebrew casks.

| Cask | What it is |
| --- | --- |
| `aibus` | [Local task bus between AI agents](https://github.com/theVosCache/ai-bus-mcp) |
| `ai-bus-local` | [Desktop app for aibus](https://github.com/theVosCache/mcp-suite-ai-bus-mcp-local) (Apple silicon) |
| `mcp-gateway` | [One local MCP entry for every client](https://github.com/theVosCache/mcp-suite-gateway) |
| `securenotes` | [Encrypted notes in projects and spaces](https://github.com/theVosCache/mcp-suite-secure-notes-mcp) |
| `togglmultitimer` | [Toggl timers in several workspaces side by side](https://github.com/theVosCache/mcp-suite-toggl-multi-timer-mcp) |

## Installing

Use the full name. Homebrew then adds this tap and trusts only the package you install:

```sh
brew install --cask thevoscache/tap/<cask>
```

In a `Brewfile`:

```ruby
cask "thevoscache/tap/<cask>", trusted: true
```

## Layout

- `Casks/`: CLI tools and desktop apps, one `<name>.rb` each. A CLI cask stops its running service before an upgrade or uninstall
- `Formula/`: empty, the tools are casks
- `.github/workflows/`: tests, daily version bumps and bottle publishing

## Development

Commit and push changes from your own clone, then run `brew update` to pull them into Homebrew's copy of the tap.

Check the tap with:

```sh
brew style thevoscache/tap
brew audit --strict --online --tap thevoscache/tap
```
