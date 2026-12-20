# homebrew-textra

Official Homebrew tap for [Textra](https://github.com/Yi0027/Textra) — a local-first Markdown editor and knowledge base for macOS.

## Install

```bash
brew tap yi0027/textra
brew install --cask yi0027/textra/textra
```

## Upgrade

```bash
brew upgrade --cask yi0027/textra/textra
```

## Uninstall

```bash
brew uninstall --cask textra
brew untap yi0027/textra
```

## Automatic Updates

A GitHub Actions workflow (`.github/workflows/update-cask.yml`) checks [Yi0027/Textra releases](https://github.com/Yi0027/Textra/releases) every 5 hours and automatically updates `Casks/textra.rb` when a new version is published.

### Manual Update Trigger

```bash
gh workflow run update-cask.yml --repo Yi0027/homebrew-textra
```

To force re-hashing even if the version already matches:

```bash
gh workflow run update-cask.yml --repo Yi0027/homebrew-textra -f force=true
```
