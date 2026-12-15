cask "zshell" do
  version "0.6.0"
  sha256 "06d6bce67a97814deca2e75e7e8086fd890ead77256d97e6f7b3c13b5a050915"

  url "https://github.com/iamstranieri/zshell/releases/download/v#{version}/zshell-#{version}-macos-arm64.tar.gz"
  name "ZShell"
  desc "Sci-fi Zsh terminal and configurable system monitor"
  homepage "https://zshell.11metrics.me"

  depends_on arch: :arm64

  app "ZShell.app"
  binary "bin/zshell"

  # The app is ad-hoc signed. Clear Gatekeeper quarantine for this tap install.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{staged_path}}"]
  end
end
