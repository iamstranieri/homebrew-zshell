# Homebrew tap for ZShell

```bash
brew tap iamstranieri/zshell
brew trust iamstranieri/zshell
brew install --cask iamstranieri/zshell/zshell
```

Requires macOS 13 or newer on Apple Silicon. The cask installs a self-contained CLI tarball, so no Node.js or Xcode Command Line Tools are needed.

The app is ad-hoc signed, so the cask clears the quarantine attribute during install.

The npm package remains available as `@11metrics/zshell`.
