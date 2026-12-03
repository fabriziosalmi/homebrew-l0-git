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
      url "https://github.com/fabriziosalmi/l0-git/releases/download/v0.4.1/lgit-darwin-arm64.tar.gz"
      sha256 "72f27727e856356a3011a880a3cf5bcc7fa5efce9ffa244e2146833105d35e90"
    end
    on_intel do
      url "https://github.com/fabriziosalmi/l0-git/releases/download/v0.4.1/lgit-darwin-amd64.tar.gz"
      sha256 "c40601392fb231e2b38841b3ad9914537fa95e45030149814534a2dd651efa61"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fabriziosalmi/l0-git/releases/download/v0.4.1/lgit-linux-arm64.tar.gz"
      sha256 "a903b662a178d6a46783bc75d9f42632069d702b75d73dd79f235abd8efdebca"
    end
    on_intel do
      url "https://github.com/fabriziosalmi/l0-git/releases/download/v0.4.1/lgit-linux-amd64.tar.gz"
      sha256 "457a22727ba74056dae7aed62ebe7c6277002d03d37d85f3a207a07505fd846c"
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
