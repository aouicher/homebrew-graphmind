class Graphmind < Formula
  desc "Local-first code intelligence CLI with MCP server"
  homepage "https://github.com/aouicher/graphmind"
  license "MIT"
  version "0.3.12"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/aouicher/graphmind/releases/download/v0.3.12/graphmind-cli-macos-arm64"
      sha256 "797a599db6ed8389f7f755a619539e34d7de3964f6118b7550a38cf06be0e236"
    else
      url "https://github.com/aouicher/graphmind/releases/download/v0.3.12/graphmind-cli-macos-x64"
      sha256 "f6da1955d836ccd7ca6a7964b18b84a98366b09e320cf3bbd63defffd69a846e"
    end
  end

  on_linux do
    url "https://github.com/aouicher/graphmind/releases/download/v0.3.12/graphmind-cli-linux-x64"
    sha256 "3de5845f4e46a1f96e32e8be5c2ff1733a021f3e6465075990188346200484c4"
  end

  def install
    binary = Dir["graphmind-*"].first || "graphmind"
    bin.install binary => "graphmind"
  end

  test do
    assert_match "graphmind", shell_output("#{bin}/graphmind --help")
  end
end
