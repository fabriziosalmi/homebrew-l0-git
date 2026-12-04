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
      url "https://github.com/fabriziosalmi/l0-git/releases/download/v0.4.2/lgit-darwin-arm64.tar.gz"
      sha256 "8a7015db3cbc60b19da3b404f7c518ca7c33790c87526a93aa3e4ce4555cc697"
    end
    on_intel do
      url "https://github.com/fabriziosalmi/l0-git/releases/download/v0.4.2/lgit-darwin-amd64.tar.gz"
      sha256 "ae4d0c4ff47922bc73065afa3546a39ac659043ff060d4ae1253be15694becd1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fabriziosalmi/l0-git/releases/download/v0.4.2/lgit-linux-arm64.tar.gz"
      sha256 "48df7bed5409970aee6d9013481902854b34c0c2599faf5f7211733d8f7ae097"
    end
    on_intel do
      url "https://github.com/fabriziosalmi/l0-git/releases/download/v0.4.2/lgit-linux-amd64.tar.gz"
      sha256 "2e208fac6fef8966c252ecdb2df4e1876d6faa60b624f5426385063f7b1aa15a"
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
