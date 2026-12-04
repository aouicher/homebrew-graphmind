class Graphmind < Formula
  desc "Local-first code intelligence CLI with MCP server"
  homepage "https://github.com/aouicher/graphmind"
  license "MIT"
  version "0.3.19"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/aouicher/graphmind/releases/download/v0.3.19/graphmind-cli-macos-arm64"
      sha256 "6001e320204070d3672db2cde0f97888f341a71ef6c3b7242e0f45ca05ac0b34"
    else
      url "https://github.com/aouicher/graphmind/releases/download/v0.3.19/graphmind-cli-macos-x64"
      sha256 "0cc16f17bddcd353d31ba9ac4694480238ff3b4efafdca891566ca91fc94f529"
    end
  end

  on_linux do
    url "https://github.com/aouicher/graphmind/releases/download/v0.3.19/graphmind-cli-linux-x64"
    sha256 "2c82bf83eec4c9a677d7d489056fcb7dc283de48aba19718480ebba46b057c45"
  end

  def install
    binary = Dir["graphmind-*"].first || "graphmind"
    bin.install binary => "graphmind"
  end

  test do
    assert_match "graphmind", shell_output("#{bin}/graphmind --help")
  end
end
