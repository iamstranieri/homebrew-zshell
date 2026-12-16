cask "zshell" do
  version "0.9.0"
  sha256 "429937fd4c0c773e493bb200141e7181765353c998f629b62a149f07d5daab40"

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
