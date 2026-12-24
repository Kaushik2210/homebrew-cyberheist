class Cyberheist < Formula
  include Language::Python::Virtualenv

  desc "Terminal puzzle game set in a fictional cyberpunk city"
  homepage "https://github.com/Kaushik2210/CYBERHEIST"
  url "https://files.pythonhosted.org/packages/source/c/cyberheist/cyberheist-0.9.1.tar.gz"
  sha256 "94567a282b731c0f6fe279b3bb02941487e840e5ba28e8d6b7bff7b02ece90d0"
  license "MIT"

  depends_on "python@3.13"

  def install
    virtualenv_install_with_resources
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cyberheist --version")
  end
end
