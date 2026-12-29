class Nowaikit < Formula
  desc "AI toolkit for ServiceNow: MCP server, AI skills and CLI"
  homepage "https://nowaikit.com"
  url "https://registry.npmjs.org/nowaikit/-/nowaikit-5.9.0.tgz"
  sha256 "73ebb636599010a1099d506defd8b75de4c88d122d495495c8cf80083fc1d98e"
  license "Elastic-2.0"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    assert_match "5.9.0", shell_output("#{bin}/nowaikit --version")
  end
end
