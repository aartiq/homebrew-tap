class Nowaikit < Formula
  desc "AI toolkit for ServiceNow: MCP server, AI skills and CLI"
  homepage "https://nowaikit.com"
  url "https://registry.npmjs.org/nowaikit/-/nowaikit-5.5.0.tgz"
  sha256 "4fe15af83af3131c2c12d7cf4fc4bf64014bbcfc8ed23a69a30e08946f6a1836"
  license :cannot_represent

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    assert_match "5.5.0", shell_output("#{bin}/nowaikit --version")
  end
end
