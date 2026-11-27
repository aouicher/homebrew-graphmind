class Graphmind < Formula
  desc "Local-first code intelligence CLI with MCP server"
  homepage "https://github.com/aouicher/graphmind"
  license "MIT"
  version "0.3.9"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/aouicher/graphmind/releases/download/v0.3.9/graphmind-cli-macos-arm64"
      sha256 "d119f090fee4f4ca0bd12a90be62faeb5ad2c9bd481df77cb3f62035aa9d8fff"
    else
      url "https://github.com/aouicher/graphmind/releases/download/v0.3.9/graphmind-cli-macos-x64"
      sha256 "4e1cbbd025090f93416946818dcb940253037b77535beb326a6f21cfc6a479ee"
    end
  end

  on_linux do
    url "https://github.com/aouicher/graphmind/releases/download/v0.3.9/graphmind-cli-linux-x64"
    sha256 "1335c9c7f0b1272037a1a30d7c11bfd5de499b999424ac25e735f7fb9bc4df1a"
  end

  def install
    binary = Dir["graphmind-*"].first || "graphmind"
    bin.install binary => "graphmind"
  end

  test do
    assert_match "graphmind", shell_output("#{bin}/graphmind --help")
  end
end
