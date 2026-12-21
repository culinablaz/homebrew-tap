# Written by the release workflow of culinablaz/mysql-mcp-server from src/bundle/homebrew/mysql-mcp-server.rb
# in that repository. Change it there: an edit made here is overwritten by the next release.
class MysqlMcpServer < Formula
  desc "MCP server that gives AI agents guarded access to MySQL and MariaDB"
  homepage "https://github.com/culinablaz/mysql-mcp-server"
  version "0.4.0"
  license "Apache-2.0"

  # Each bundle carries its own Java runtime, so the formula depends on nothing.
  on_macos do
    on_arm do
      url "https://github.com/culinablaz/mysql-mcp-server/releases/download/v0.4.0/mysql-mcp-server-0.4.0-macos-arm64.tar.gz"
      sha256 "c303cfeee47b3564f68d5c0a49fc41ab65e7f99f5128d4146a7bb00a98fa6185"
    end
    on_intel do
      url "https://github.com/culinablaz/mysql-mcp-server/releases/download/v0.4.0/mysql-mcp-server-0.4.0-macos-x64.tar.gz"
      sha256 "aafd230d1dc1155a36c5ce9603e3829d34996456bfb108e03e0b49ae633dbb02"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/culinablaz/mysql-mcp-server/releases/download/v0.4.0/mysql-mcp-server-0.4.0-linux-arm64.tar.gz"
      sha256 "79f75f5a12e2b5529d78f5a21f18186b874d20de5f15830d1fe93c709ac9a909"
    end
    on_intel do
      url "https://github.com/culinablaz/mysql-mcp-server/releases/download/v0.4.0/mysql-mcp-server-0.4.0-linux-x64.tar.gz"
      sha256 "fb1bea46e8f5ad6b91fbd509840ee92443f77728485c6b13ec016d7f51ed89ca"
    end
  end

  def install
    libexec.install Dir["*"]
    # Editors run this launcher by its path in Homebrew's bin folder, which stays the same across upgrades.
    # MYSQL_MCP_LAUNCHER tells the setup page to write that path into them.
    (bin/"mysql-mcp-server").write_env_script libexec/"bin/mysql-mcp-server",
      MYSQL_MCP_LAUNCHER: "#{HOMEBREW_PREFIX}/bin/mysql-mcp-server"
  end

  def caveats
    <<~EOS
      Open the setup page to add a connection and add the server to your editors:
        mysql-mcp-server
    EOS
  end

  test do
    assert_equal "mysql-mcp-server #{version}", shell_output("#{bin}/mysql-mcp-server --version").strip
  end
end
