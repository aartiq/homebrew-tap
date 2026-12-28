class Nowaikit < Formula
  desc "AI toolkit for ServiceNow: MCP server, AI skills and CLI"
  homepage "https://nowaikit.com"
  url "https://registry.npmjs.org/nowaikit/-/nowaikit-5.6.0.tgz"
  sha256 "e6c330eedc16f31ff0ded250034498858b5edb217ee826f6f27fe3b123d0bbb2"
  license "Elastic-2.0"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    assert_match "5.6.0", shell_output("#{bin}/nowaikit --version")
  end
end
