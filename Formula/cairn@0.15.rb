class CairnAT015 < Formula
  desc "Personal objective and task manager: a command line, an MCP server and a board"
  homepage "https://github.com/vonglasow/cairn"
  version "0.15.0"

  on_macos do
    on_arm do
      url "https://github.com/vonglasow/cairn/releases/download/v0.15.0/cairn-v0.15.0-darwin-arm64.tar.gz"
      sha256 "9e9b861cee335f0f08ec32f2d050ca65de76cdbdae35381937a237c6fe31c656"
    end
    on_intel do
      url "https://github.com/vonglasow/cairn/releases/download/v0.15.0/cairn-v0.15.0-darwin-amd64.tar.gz"
      sha256 "9ff095daecdef088964c4ddc7719c15821eacf5377d76114b528b654746edc8d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/vonglasow/cairn/releases/download/v0.15.0/cairn-v0.15.0-linux-arm64.tar.gz"
      sha256 "1f741b90d7558e91bb921e6b08b69d5bc7735c099a7ea9c6a720162b56fbaa69"
    end
    on_intel do
      url "https://github.com/vonglasow/cairn/releases/download/v0.15.0/cairn-v0.15.0-linux-amd64.tar.gz"
      sha256 "90e5cbdcf6d1ecc5930f200e5cdfff8c9321b2224923e0ee8b62c5b230adc660"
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
    assert_match "0.15.0", shell_output("#{bin}/cairn --version")
  end
end
