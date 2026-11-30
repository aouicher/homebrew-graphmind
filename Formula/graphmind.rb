class Graphmind < Formula
  desc "Local-first code intelligence CLI with MCP server"
  homepage "https://github.com/aouicher/graphmind"
  license "MIT"
  version "0.3.15"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/aouicher/graphmind/releases/download/v0.3.15/graphmind-cli-macos-arm64"
      sha256 "ece631f3af58f6b5ae4f0742fc054d1fa018af75164a78a009ab74b3d2596430"
    else
      url "https://github.com/aouicher/graphmind/releases/download/v0.3.15/graphmind-cli-macos-x64"
      sha256 "f3827f8926612ce5fd46c60599b74424de1ce12eae6fac02ed4ef1fa0bbc4044"
    end
  end

  on_linux do
    url "https://github.com/aouicher/graphmind/releases/download/v0.3.15/graphmind-cli-linux-x64"
    sha256 "1874d365b54287d4243b00a9c0513bae63e68c61764a6e746473eab3d893d4f9"
  end

  def install
    binary = Dir["graphmind-*"].first || "graphmind"
    bin.install binary => "graphmind"
  end

  test do
    assert_match "graphmind", shell_output("#{bin}/graphmind --help")
  end
end
