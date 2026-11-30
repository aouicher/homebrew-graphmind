class Graphmind < Formula
  desc "Local-first code intelligence CLI with MCP server"
  homepage "https://github.com/aouicher/graphmind"
  license "MIT"
  version "0.3.10"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/aouicher/graphmind/releases/download/v0.3.10/graphmind-cli-macos-arm64"
      sha256 "860a465ed86aaf74ec0b074fa9f17a942335720cab3fc4b4b5acca523efa57da"
    else
      url "https://github.com/aouicher/graphmind/releases/download/v0.3.10/graphmind-cli-macos-x64"
      sha256 "d84daf951115f0f880a7c15b26d8a368cf0e46b0a1c1ed678e3cebf00b948d38"
    end
  end

  on_linux do
    url "https://github.com/aouicher/graphmind/releases/download/v0.3.10/graphmind-cli-linux-x64"
    sha256 "5691bc1731f20ac5e63a5c7ce46f45ae34b03c824e67c892e6488be0cb397874"
  end

  def install
    binary = Dir["graphmind-*"].first || "graphmind"
    bin.install binary => "graphmind"
  end

  test do
    assert_match "graphmind", shell_output("#{bin}/graphmind --help")
  end
end
