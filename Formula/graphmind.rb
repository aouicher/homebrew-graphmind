class Graphmind < Formula
  desc "Local-first code intelligence CLI with MCP server"
  homepage "https://github.com/aouicher/graphmind"
  license "MIT"
  version "0.3.21"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/aouicher/graphmind/releases/download/v0.3.21/graphmind-cli-macos-arm64"
      sha256 "1085905f44d2e2c6831ec3fc0000344fe550f094e2dc8e52941fa6cdfef1268b"
    else
      url "https://github.com/aouicher/graphmind/releases/download/v0.3.21/graphmind-cli-macos-x64"
      sha256 "85ec51920c4352f5dcb7bf470717985cbbd301e9f07e16d24e8cc7e59601fa16"
    end
  end

  on_linux do
    url "https://github.com/aouicher/graphmind/releases/download/v0.3.21/graphmind-cli-linux-x64"
    sha256 "de5f1b6ec09136ecf0624f2eadb1e9b76f9217e949b5571bf0eb594edf607420"
  end

  def install
    binary = Dir["graphmind-*"].first || "graphmind"
    bin.install binary => "graphmind"
  end

  test do
    assert_match "graphmind", shell_output("#{bin}/graphmind --help")
  end
end
