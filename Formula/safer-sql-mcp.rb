# Written by the release workflow of culinablaz/safer-sql-mcp from src/bundle/homebrew/safer-sql-mcp.rb
# in that repository. Change it there: an edit made here is overwritten by the next release.
class SaferSqlMcp < Formula
  desc "MCP server that gives AI agents guarded access to MySQL and MariaDB"
  homepage "https://github.com/culinablaz/safer-sql-mcp"
  version "0.9.0"
  license "Apache-2.0"

  # Each bundle carries its own Java runtime, so the formula depends on nothing.
  on_macos do
    on_arm do
      url "https://github.com/culinablaz/safer-sql-mcp/releases/download/v0.9.0/safer-sql-mcp-0.9.0-macos-arm64.tar.gz"
      sha256 "f61d56f8d2109e64a8a79269cc5aa828c3a5d70e8fa594c9d83002107fe80aaa"
    end
    on_intel do
      url "https://github.com/culinablaz/safer-sql-mcp/releases/download/v0.9.0/safer-sql-mcp-0.9.0-macos-x64.tar.gz"
      sha256 "1ef8e80107d12d9237018fb69d31081f062a6e707616c5720c8efa7908926cd0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/culinablaz/safer-sql-mcp/releases/download/v0.9.0/safer-sql-mcp-0.9.0-linux-arm64.tar.gz"
      sha256 "163cdb0eda6feb1a66b31404060deb91992838e39a456e76552e800f9b0a216a"
    end
    on_intel do
      url "https://github.com/culinablaz/safer-sql-mcp/releases/download/v0.9.0/safer-sql-mcp-0.9.0-linux-x64.tar.gz"
      sha256 "a545c9fc0761d7f1e8464439d5c9914f90d196b4a1360b3fe609dc1a17d061e3"
    end
  end

  def install
    libexec.install Dir["*"]
    # Editors run this launcher by its path in Homebrew's bin folder, which stays the same across upgrades.
    # SAFER_SQL_MCP_LAUNCHER tells the setup page to write that path into them.
    (bin/"safer-sql-mcp").write_env_script libexec/"bin/safer-sql-mcp",
      SAFER_SQL_MCP_LAUNCHER: "#{HOMEBREW_PREFIX}/bin/safer-sql-mcp"
    # The command's name before 0.8.0: editors set up with it keep working after `brew upgrade`.
    bin.install_symlink "safer-sql-mcp" => "mysql-mcp-server"
  end

  def caveats
    <<~EOS
      Open the setup page to add a connection and add the server to your editors:
        safer-sql-mcp
    EOS
  end

  test do
    assert_equal "safer-sql-mcp #{version}", shell_output("#{bin}/safer-sql-mcp --version").strip
    assert_equal "safer-sql-mcp #{version}", shell_output("#{bin}/mysql-mcp-server --version").strip
  end
end
