# Written by the release workflow of culinablaz/mysql-mcp-server from src/bundle/homebrew/mysql-mcp-server.rb
# in that repository. Change it there: an edit made here is overwritten by the next release.
class MysqlMcpServer < Formula
  desc "MCP server that gives AI agents guarded access to MySQL and MariaDB"
  homepage "https://github.com/culinablaz/mysql-mcp-server"
  version "0.6.0"
  license "Apache-2.0"

  # Each bundle carries its own Java runtime, so the formula depends on nothing.
  on_macos do
    on_arm do
      url "https://github.com/culinablaz/mysql-mcp-server/releases/download/v0.6.0/mysql-mcp-server-0.6.0-macos-arm64.tar.gz"
      sha256 "925d1fc32ac7a8c1697cc65473c61187d3f81e5c532335a04874f7ac448b328a"
    end
    on_intel do
      url "https://github.com/culinablaz/mysql-mcp-server/releases/download/v0.6.0/mysql-mcp-server-0.6.0-macos-x64.tar.gz"
      sha256 "6a2cd23e074561508cb76f5ed0ca595cafcbea9096435f5365b44cea03d549f5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/culinablaz/mysql-mcp-server/releases/download/v0.6.0/mysql-mcp-server-0.6.0-linux-arm64.tar.gz"
      sha256 "8fea878e8280973fc6623e7f4d2c6eb80fb099424ebe7769b92ec79586f180e5"
    end
    on_intel do
      url "https://github.com/culinablaz/mysql-mcp-server/releases/download/v0.6.0/mysql-mcp-server-0.6.0-linux-x64.tar.gz"
      sha256 "45c13a5dca4ab2b4e5f2ce424e4e6e1c245801385d709be006de71a5d5af4af8"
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
