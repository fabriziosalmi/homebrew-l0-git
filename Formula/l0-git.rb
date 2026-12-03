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
      url "https://github.com/fabriziosalmi/l0-git/releases/download/v0.4.0/lgit-darwin-arm64.tar.gz"
      sha256 "51697636c5f54883d39140ad276223ee7f22180be1bc0d3e9b5a504c1438e604"
    end
    on_intel do
      url "https://github.com/fabriziosalmi/l0-git/releases/download/v0.4.0/lgit-darwin-amd64.tar.gz"
      sha256 "1179df9fd491d219e30410151fe724ff278fc39cbec64f7fe156a4ec85d93b68"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fabriziosalmi/l0-git/releases/download/v0.4.0/lgit-linux-arm64.tar.gz"
      sha256 "066c32c5097df6bee13fc9f3dfb06b288210e7cea1eab26cf33c7680d448f5e8"
    end
    on_intel do
      url "https://github.com/fabriziosalmi/l0-git/releases/download/v0.4.0/lgit-linux-amd64.tar.gz"
      sha256 "a6a95aca34bd810eff0117b77bf0ab7c7df935a7ae3c64f926f8b80cf485885a"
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
