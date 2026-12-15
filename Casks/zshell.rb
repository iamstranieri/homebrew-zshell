cask "zshell" do
  version "0.8.2"
  sha256 "8f595c441a287ae436f91da12407754133c90582274dfe7ae800654bdfb9e806"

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
