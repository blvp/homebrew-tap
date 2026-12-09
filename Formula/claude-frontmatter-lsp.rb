class ClaudeFrontmatterLsp < Formula
  desc "LSP server for frontmatter in Claude Code skill, agent and command files"
  homepage "https://github.com/blvp/claude-frontmatter-lsp"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/blvp/claude-frontmatter-lsp/releases/download/v0.3.0/claude-frontmatter-lsp-0.3.0-aarch64-apple-darwin.tar.gz"
      sha256 "37dc72684371f4cacf7f41cf5dbae88afc75a0c0f7c45e5bccb54d980e28a434"
    end
    on_intel do
      url "https://github.com/blvp/claude-frontmatter-lsp/releases/download/v0.3.0/claude-frontmatter-lsp-0.3.0-x86_64-apple-darwin.tar.gz"
      sha256 "465101926a31ee420d2bccf730aedda8fa565cd723d05f83b4ba7c203b114bf5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/blvp/claude-frontmatter-lsp/releases/download/v0.3.0/claude-frontmatter-lsp-0.3.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a5b68da56157d6454d1f6e43c1180ee692b6b7d6aa79b6aa17ade17dc111297d"
    end
    on_intel do
      url "https://github.com/blvp/claude-frontmatter-lsp/releases/download/v0.3.0/claude-frontmatter-lsp-0.3.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "625a91472830c0deb3e4018d916d948526c257ed9de6c6a22f64ff0b8ba7ab2e"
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
