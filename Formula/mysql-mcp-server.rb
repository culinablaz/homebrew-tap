# Written by the release workflow of culinablaz/mysql-mcp-server from src/bundle/homebrew/mysql-mcp-server.rb
# in that repository. Change it there: an edit made here is overwritten by the next release.
class MysqlMcpServer < Formula
  desc "MCP server that gives AI agents guarded access to MySQL and MariaDB"
  homepage "https://github.com/culinablaz/mysql-mcp-server"
  version "0.2.1"
  license "Apache-2.0"

  # Each bundle carries its own Java runtime, so the formula depends on nothing.
  on_macos do
    on_arm do
      url "https://github.com/culinablaz/mysql-mcp-server/releases/download/v0.2.1/mysql-mcp-server-0.2.1-macos-arm64.tar.gz"
      sha256 "69a2fcdc5d1b02796def8b13bbba4863e8157e2a61d9916e459ee9b69917dc98"
    end
    on_intel do
      url "https://github.com/culinablaz/mysql-mcp-server/releases/download/v0.2.1/mysql-mcp-server-0.2.1-macos-x64.tar.gz"
      sha256 "b6e4cca3179cb2c335174aadbfe081d450c327a2823cc6e4132d3f0491272634"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/culinablaz/mysql-mcp-server/releases/download/v0.2.1/mysql-mcp-server-0.2.1-linux-arm64.tar.gz"
      sha256 "c57e86612041060f568cd32f0f2ba85afc65632b263e16640ba89acae897b558"
    end
    on_intel do
      url "https://github.com/culinablaz/mysql-mcp-server/releases/download/v0.2.1/mysql-mcp-server-0.2.1-linux-x64.tar.gz"
      sha256 "a027c90cab73ae78627838b2200a51cdcf09f5a986e41cb65e0aa4238f33ea27"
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
        mysql-mcp-server --ui
    EOS
  end

  test do
    assert_equal "mysql-mcp-server #{version}", shell_output("#{bin}/mysql-mcp-server --version").strip
  end
end
