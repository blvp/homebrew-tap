class ClaudeFrontmatterLsp < Formula
  desc "LSP server for frontmatter in Claude Code skill, agent and command files"
  homepage "https://github.com/blvp/claude-frontmatter-lsp"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/blvp/claude-frontmatter-lsp/releases/download/v0.2.0/claude-frontmatter-lsp-0.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "f29262f472f32f7a7d533c10a5ed2de345ac8d7186ece0141ad8600c6f52b4af"
    end
    on_intel do
      url "https://github.com/blvp/claude-frontmatter-lsp/releases/download/v0.2.0/claude-frontmatter-lsp-0.2.0-x86_64-apple-darwin.tar.gz"
      sha256 "7d296a5ca537677c98e258d0548f24b1fc3c38c40e4152e5cf5610910238bf73"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/blvp/claude-frontmatter-lsp/releases/download/v0.2.0/claude-frontmatter-lsp-0.2.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "874a4fd01dd8e70299956e44275b18e018340c9311418412fb87c74f0e363ef4"
    end
    on_intel do
      url "https://github.com/blvp/claude-frontmatter-lsp/releases/download/v0.2.0/claude-frontmatter-lsp-0.2.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "36113dfb74ce69d0cef169c220acefaf03e95ff44b26ac62f7b73641c9a6b548"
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
