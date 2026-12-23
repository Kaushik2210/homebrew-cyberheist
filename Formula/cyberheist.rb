class Cyberheist < Formula
  include Language::Python::Virtualenv

  desc "Terminal puzzle game set in a fictional cyberpunk city"
  homepage "https://github.com/Kaushik2210/CYBERHEIST"
  url "https://files.pythonhosted.org/packages/source/c/cyberheist/cyberheist-0.8.1.tar.gz"
  sha256 "ff23a443cdc58c682115198c27c8151b065ac0d20909f9969cd35e98c73ac78d"
  license "MIT"

  depends_on "python@3.13"

  def install
    virtualenv_install_with_resources
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cyberheist --version")
  end
end
