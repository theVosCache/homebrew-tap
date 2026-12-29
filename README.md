# theVosCache Homebrew Tap

Homebrew formulae (CLI tools) and casks (desktop apps) by theVosCache.

## Installing

Use the full name. Homebrew then adds this tap and trusts only the package you install:

```sh
brew install thevoscache/tap/<formula>
brew install --cask thevoscache/tap/<cask>
```

In a `Brewfile`:

```ruby
brew "thevoscache/tap/<formula>", trusted: true
cask "thevoscache/tap/<cask>", trusted: true
```

## Layout

- `Formula/`: CLI tools, one `<name>.rb` per tool
- `Casks/`: desktop apps, one `<name>.rb` per app
- `.github/workflows/`: tests, daily version bumps and bottle publishing

## Development

Commit and push changes from your own clone, then run `brew update` to pull them into Homebrew's copy of the tap.

Check the tap with:

```sh
brew install --build-from-source thevoscache/tap/<formula>
brew audit --strict --online --tap thevoscache/tap
```
