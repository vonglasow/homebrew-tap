class CairnAT015 < Formula
  desc "Personal objective and task manager: a command line, an MCP server and a board"
  homepage "https://github.com/vonglasow/cairn"
  version "0.15.1"

  on_macos do
    on_arm do
      url "https://github.com/vonglasow/cairn/releases/download/v0.15.1/cairn-v0.15.1-darwin-arm64.tar.gz"
      sha256 "be05d46eb9fc57d5d1ada08d516fbf7d41767ffd37492b39b50345354009a051"
    end
    on_intel do
      url "https://github.com/vonglasow/cairn/releases/download/v0.15.1/cairn-v0.15.1-darwin-amd64.tar.gz"
      sha256 "944e7822d23080410f36f7ab1ef0b5f005a6fa3c4b2a0777c4bcd211c3944e48"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/vonglasow/cairn/releases/download/v0.15.1/cairn-v0.15.1-linux-arm64.tar.gz"
      sha256 "db4e829e8b8e60025bd024dc014ff35639812182cf22301b30525b6a85d9290b"
    end
    on_intel do
      url "https://github.com/vonglasow/cairn/releases/download/v0.15.1/cairn-v0.15.1-linux-amd64.tar.gz"
      sha256 "a555a7dff5ff8cd387f7e3732163ad131a9685ba227f8082f6f57d5e1b45549e"
    end
  end

  def install
    bin.install "cairn"
  end

  def caveats
    <<~EOS
      cairn carries its Claude Code plugin. To use it, once:
        cairn plugin write
      then add the folder it names in Claude Code, as it says. cairn keeps
      that plugin at its own version from then on: after an upgrade, the
      next Claude Code session brings it up to date.
    EOS
  end

  test do
    assert_match "0.15.1", shell_output("#{bin}/cairn --version")
  end
end
