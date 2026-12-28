class Nowaikit < Formula
  desc "AI toolkit for ServiceNow: MCP server, AI skills and CLI"
  homepage "https://nowaikit.com"
  url "https://registry.npmjs.org/nowaikit/-/nowaikit-5.8.0.tgz"
  sha256 "928ecd3c1f9a9c7ce4b22f02ffff2ff1d00aa492d7bd33dcdaa130911436c5e3"
  license "Elastic-2.0"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    assert_match "5.8.0", shell_output("#{bin}/nowaikit --version")
  end
end
