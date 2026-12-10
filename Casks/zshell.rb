cask "zshell" do
  version "0.4.0"
  sha256 "fca374db23d43f39766ab531cc825e90d994878634cb000341927c8808f8f463"

  url "https://github.com/iamstranieri/zshell/releases/download/v#{version}/zshell-#{version}-macos-arm64.tar.gz"
  name "ZShell"
  desc "Sci-fi Zsh terminal and configurable system monitor"
  homepage "https://zshell.11metrics.me"

  depends_on arch: :arm64

  binary "bin/zshell"

  # The app is ad-hoc signed. Clear Gatekeeper quarantine for this tap install.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{staged_path}}"]
  end
end
