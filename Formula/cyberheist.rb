class Cyberheist < Formula
  include Language::Python::Virtualenv

  desc "Terminal puzzle game set in a fictional cyberpunk city"
  homepage "https://github.com/Kaushik2210/CYBERHEIST"
  url "https://files.pythonhosted.org/packages/source/c/cyberheist/cyberheist-0.9.2.tar.gz"
  sha256 "961f1df95901ecf433a6374504316e62112a06c90c1a824e6b71c407cd10bbbb"
  license "MIT"

  depends_on "python@3.13"

  def install
    virtualenv_install_with_resources
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cyberheist --version")
  end
end
