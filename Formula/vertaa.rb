class Vertaa < Formula
  desc "VertaaUX CLI — UX, accessibility, and conversion audits from the terminal"
  homepage "https://vertaaux.ai"
  url "https://registry.npmjs.org/@vertaaux/cli/-/cli-0.8.3.tgz"
  sha256 "92ea33193f1cb1e026114f08b173be195da63c2d5ca3c1f471eb3745b7b265e8"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *Language::Node.std_npm_install_args(libexec)
    bin.install_symlink Dir["#{libexec}/bin/vertaa"]
  end

  test do
    assert_match "0.8.3", shell_output("#{bin}/vertaa --version")
  end
end
