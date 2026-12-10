cask "zshell" do
  version "0.2.1"
  sha256 "6d8e041abc399cd285df277a224220dad32c859103767b500767667a8395aab9"

  url "https://github.com/iamstranieri/zshell/releases/download/v#{version}/zshell-#{version}-macos-arm64.tar.gz"
  name "ZShell"
  desc "Sci-fi Zsh terminal and configurable system monitor"
  homepage "https://github.com/iamstranieri/zshell"

  depends_on arch: :arm64

  binary "bin/zshell"

  # The app is ad-hoc signed. Clear Gatekeeper quarantine for this tap install.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{staged_path}}/ZShell.app"]
  end
end
