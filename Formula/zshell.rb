class Zshell < Formula
  desc "Sci-fi Zsh terminal and configurable system monitor"
  homepage "https://github.com/iamstranieri/zshell"
  url "https://github.com/iamstranieri/zshell/releases/download/v0.2.1/zshell-0.2.1-macos-arm64.tar.gz"
  sha256 "45ee500fb9c79d9b57519ee89ad9b16c89b944807bf95f47575c93bc5d1c0c18"
  license "MIT"

  depends_on arch: :arm64
  depends_on macos: ">= :ventura"

  def install
    libexec.install Dir["*"]
    (bin/"zshell").write <<~EOS
      #!/bin/sh
      exec "#{libexec}/bin/zshell" "$@"
    EOS
    chmod 0755, bin/"zshell"
  end

  test do
    assert_match "zshell 0.2.1", shell_output("#{bin}/zshell --version")
  end
end
