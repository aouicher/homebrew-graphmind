class Graphmind < Formula
  desc "Local-first code intelligence CLI with MCP server"
  homepage "https://github.com/aouicher/graphmind"
  license "MIT"
  version "0.3.14"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/aouicher/graphmind/releases/download/v0.3.14/graphmind-cli-macos-arm64"
      sha256 "61ae4e394c621915ee976188c3cbf4fc16d5cd5369b42265ad29571ab0648909"
    else
      url "https://github.com/aouicher/graphmind/releases/download/v0.3.14/graphmind-cli-macos-x64"
      sha256 "e3b44d2b1c3ff4a39e563d489817ad46a6b726dfb9155c45e06be6e8816a0ece"
    end
  end

  on_linux do
    url "https://github.com/aouicher/graphmind/releases/download/v0.3.14/graphmind-cli-linux-x64"
    sha256 "8fe167c19881ffb50a59755cb45884e29b9e35745ff74573dd148ca35595fb69"
  end

  def install
    binary = Dir["graphmind-*"].first || "graphmind"
    bin.install binary => "graphmind"
  end

  test do
    assert_match "graphmind", shell_output("#{bin}/graphmind --help")
  end
end
