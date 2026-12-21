# Written by the release workflow of culinablaz/mysql-mcp-server from src/bundle/homebrew/mysql-mcp-server.rb
# in that repository. Change it there: an edit made here is overwritten by the next release.
class MysqlMcpServer < Formula
  desc "MCP server that gives AI agents guarded access to MySQL and MariaDB"
  homepage "https://github.com/culinablaz/mysql-mcp-server"
  version "0.5.1"
  license "Apache-2.0"

  # Each bundle carries its own Java runtime, so the formula depends on nothing.
  on_macos do
    on_arm do
      url "https://github.com/culinablaz/mysql-mcp-server/releases/download/v0.5.1/mysql-mcp-server-0.5.1-macos-arm64.tar.gz"
      sha256 "3411972d56919d3445f3b371b3cbdd881629d915cb7f90320f450237b3665cbe"
    end
    on_intel do
      url "https://github.com/culinablaz/mysql-mcp-server/releases/download/v0.5.1/mysql-mcp-server-0.5.1-macos-x64.tar.gz"
      sha256 "3e50aedef7c40ba8c5020f2395a530db19e8d33e168c9978eb72048bdc574a5b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/culinablaz/mysql-mcp-server/releases/download/v0.5.1/mysql-mcp-server-0.5.1-linux-arm64.tar.gz"
      sha256 "9b3ee8967fc3972dfa6156b1eaa01d028cc2e25c3d5e5bdd9549425fc86328bd"
    end
    on_intel do
      url "https://github.com/culinablaz/mysql-mcp-server/releases/download/v0.5.1/mysql-mcp-server-0.5.1-linux-x64.tar.gz"
      sha256 "0a90fdd237d2d58d7feaf0661d76be7417baf21b1bbab1166c0241dd10353c69"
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
