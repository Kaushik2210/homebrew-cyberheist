class Cyberheist < Formula
  include Language::Python::Virtualenv

  desc "Terminal puzzle game set in a fictional cyberpunk city"
  homepage "https://github.com/Kaushik2210/CYBERHEIST"
  url "https://files.pythonhosted.org/packages/source/c/cyberheist/cyberheist-0.9.0.tar.gz"
  sha256 "15b2de27d293032baa37127e67b888c7c0736a4fb697c64b8b68ed61a96ce940"
  license "MIT"

  depends_on "python@3.13"

  def install
    virtualenv_install_with_resources
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cyberheist --version")
  end
end
