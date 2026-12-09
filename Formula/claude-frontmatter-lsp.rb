class ClaudeFrontmatterLsp < Formula
  desc "LSP server for frontmatter in Claude Code skill, agent and command files"
  homepage "https://github.com/blvp/claude-frontmatter-lsp"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/blvp/claude-frontmatter-lsp/releases/download/v0.1.0/claude-frontmatter-lsp-0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "9e3414937fd82305995723518a055cdf52243ee2b3c0db8bbae134e21975da1f"
    end
    on_intel do
      url "https://github.com/blvp/claude-frontmatter-lsp/releases/download/v0.1.0/claude-frontmatter-lsp-0.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "3cb955a830f43190a7b38eb032e3fa31a7cf64abe7ca6be6fa37343eab951c54"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/blvp/claude-frontmatter-lsp/releases/download/v0.1.0/claude-frontmatter-lsp-0.1.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b3c20d2e77238f89dfcaa9008fb627b180068cf8dd579c0dae073202852277e8"
    end
    on_intel do
      url "https://github.com/blvp/claude-frontmatter-lsp/releases/download/v0.1.0/claude-frontmatter-lsp-0.1.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3513caff657c01bdb306230840826c227c89efce2635e6a04680387391315bd5"
    end
  end

  def install
    bin.install "claude-frontmatter-lsp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/claude-frontmatter-lsp --version")

    body = <<~JSON.chomp
      {"jsonrpc":"2.0","id":1,"method":"initialize","params":{"processId":null,"rootUri":null,"capabilities":{}}}
    JSON
    output = pipe_output(bin/"claude-frontmatter-lsp", "Content-Length: #{body.bytesize}\r\n\r\n#{body}", 0)
    assert_match "\"hoverProvider\":true", output
    assert_match "\"name\":\"claude-frontmatter-lsp\"", output
  end
end
