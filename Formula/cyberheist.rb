class Cyberheist < Formula
  include Language::Python::Virtualenv

  desc "Terminal puzzle game set in a fictional cyberpunk city"
  homepage "https://github.com/Kaushik2210/CYBERHEIST"
  url "https://files.pythonhosted.org/packages/source/c/cyberheist/cyberheist-0.7.0.tar.gz"
  sha256 "a644b045998f27a42ab1c5fc7c1f9a2e68788721b00d2359326bc312d7fc426b"
  license "MIT"

  depends_on "python@3.13"

  def install
    virtualenv_install_with_resources
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cyberheist --version")
  end
end
