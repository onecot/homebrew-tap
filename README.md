# onecot/homebrew-tap

Personal [Homebrew](https://brew.sh) tap for macOS apps and CLI tools by [@onecot](https://github.com/onecot).

## Usage

Tap once:

```sh
brew tap onecot/tap
```

Or install any package directly with `onecot/tap/<name>`.

## Casks (macOS Apps)

| Cask | Description | Install |
|---|---|---|
| [**uribridge**](https://github.com/onecot/uribridge) | Zero-idle-RAM native Swift URL router for macOS | `brew install --cask --no-quarantine onecot/tap/uribridge` |

## Updating & Uninstalling

```sh
brew upgrade --cask onecot/tap/<name>
brew uninstall --cask onecot/tap/<name>
```
