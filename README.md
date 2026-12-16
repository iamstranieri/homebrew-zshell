# Homebrew tap for ZShell

```bash
brew tap iamstranieri/zshell
brew trust iamstranieri/zshell
brew install --cask iamstranieri/zshell/zshell
```

Requires macOS 13 or newer on Apple Silicon. The cask installs ZShell.app into /Applications and links the zshell CLI, so no Node.js or Xcode Command Line Tools are needed. The app is ad-hoc signed, so the cask clears the quarantine attribute during install.

The cask ships ZShell 0.9.0 with the in-widget file editor, the Port Forwarding widget for local, remote and dynamic SSH tunnels, in-widget configuration forms for every configurable widget, the SSH Vault with saved passwords and remote OS detection, the Serial console, full-config workspaces, the Classic interface, the first-run setup wizard and incident rules:

```bash
zshell theme matrix
zshell workspace ops
zshell workspace auto
zshell widget add timer --w 3 --h 2
```

Intel Macs can use the Intel DMG from the GitHub release. The npm package remains available as `@11metrics/zshell`.
