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

## Beta versions

For people who like to test, some tools also have a cask with the newest release, before it goes to everyone: `aibus@beta`,
`ai-bus-local@beta` and `mcp-gateway@beta`.

A tool can only be installed as one of the two, and both use the same data. To switch to the beta:

```sh
brew uninstall --cask aibus
brew install --cask thevoscache/tap/aibus@beta
```

Use the two names the other way around to go back. If you used `service:install`, run `service:uninstall` before you switch.

## Layout

- `Casks/`: CLI tools and desktop apps, one `<name>.rb` each. A CLI cask stops its running service before an upgrade or uninstall
- `Formula/`: empty, the tools are casks
- `.github/workflows/`: tests and bottle publishing

## Development

Commit and push changes from your own clone, then run `brew update` to pull them into Homebrew's copy of the tap.

Check the tap with:

```sh
brew style Casks
brew audit --strict --online --tap thevoscache/tap
```

The online audit reports "differs from … retrieved by livecheck" for a normal cask while a newer release is still in beta. That is expected.
