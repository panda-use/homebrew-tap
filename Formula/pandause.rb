class Pandause < Formula
  desc "Fast local computer-use and browser-use MCP server"
  homepage "https://github.com/panda-use/pandause"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/panda-use/pandause/releases/download/v0.1.0/pandause_0.1.0_darwin_arm64.tar.gz"
      sha256 "5b33a087017d1eb4db390c12737ed3410f40ffe63e9073facfc1627425cf5206"
    end

    on_intel do
      url "https://github.com/panda-use/pandause/releases/download/v0.1.0/pandause_0.1.0_darwin_x64.tar.gz"
      sha256 "088791ae35ad9e8b52ab919fd4fe7bc1c260d869868816f16e0d015518bae140"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/panda-use/pandause/releases/download/v0.1.0/pandause_0.1.0_linux_arm64.tar.gz"
      sha256 "a25b0235701da4d0c056059739fa64a35176e3506a0c9ef422919c294e3a4494"
    end

    on_intel do
      url "https://github.com/panda-use/pandause/releases/download/v0.1.0/pandause_0.1.0_linux_x64.tar.gz"
      sha256 "986d00fe746c6e399482ab6f39305b983829367c328d3aff56f9bb36b90c5587"
    end
  end

  def install
    libexec.install "pandause"
    libexec.install "sg-macos" if OS.mac?
    bin.install_symlink libexec/"pandause"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pandause --version")
  end
end
