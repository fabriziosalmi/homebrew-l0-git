# Homebrew formula for l0-git: deterministic project-hygiene gates.
#
# Installs the pre-built release binary as `lgit`. On macOS the binary is
# signed with a Developer ID and notarized. The url and sha256 lines are
# bumped by the l0-git release workflow on every stable tag: do not edit them
# by hand.
class L0Git < Formula
  desc "Deterministic project-hygiene gates for the shell, the editor and MCP"
  homepage "https://fabriziosalmi.github.io/l0-git/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fabriziosalmi/l0-git/releases/download/v0.4.3/lgit-darwin-arm64.tar.gz"
      sha256 "b8ca1bdc0b62699839980bbd8135e96f8c26ee47ca2b3645fcf0eaa577612649"
    end
    on_intel do
      url "https://github.com/fabriziosalmi/l0-git/releases/download/v0.4.3/lgit-darwin-amd64.tar.gz"
      sha256 "0c15793b16399753c48d1bad5928c9c178359d7a5e792a42538bc3c8de75eb37"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fabriziosalmi/l0-git/releases/download/v0.4.3/lgit-linux-arm64.tar.gz"
      sha256 "a84ecbc29285188f7a21e6a4b4e3cf1902f6442a29d8b77ecfb8788897feb2cc"
    end
    on_intel do
      url "https://github.com/fabriziosalmi/l0-git/releases/download/v0.4.3/lgit-linux-amd64.tar.gz"
      sha256 "1b85caa70f86792860f96111c93eb753848643507d79cd18eb4ed7e885bcd480"
    end
  end

  def install
    # Each archive holds a single file named after its target, e.g.
    # lgit-darwin-arm64.
    bin.install Dir["lgit-*"].first => "lgit"
  end

  def caveats
    <<~EOS
      To use l0-git from Claude Code over MCP:
        claude mcp add -s user l0-git #{opt_bin}/lgit mcp
    EOS
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/lgit version").strip
    # A real run: the gates execute against an empty repository and persist
    # into a store under the test HOME.
    system "git", "init", "-q", testpath/"repo"
    out = shell_output("#{bin}/lgit check #{testpath}/repo")
    assert_match "readme_present", out
  end
end
