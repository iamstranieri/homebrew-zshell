cask "zshell" do
  version "0.6.2"
  sha256 "aa39acb520cf02ccf8f51e1004d6be218c2333c7d6af72071890b16b34da701e"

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
