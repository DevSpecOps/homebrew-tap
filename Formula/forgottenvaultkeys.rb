class Forgottenvaultkeys < Formula
  include Language::Python::Virtualenv

  desc "Zero-dependency 2D entropy and Markov secret scanner for repositories and CI"
  homepage "https://https://github.com"
  url "https://files.pythonhosted.org/packages/ab/5d/724e6bec4c8e6ef68c9e7f0e47a8b68d927b52b74df3d2d5d0481535f091/forgottenvaultkeys-1.1.0.tar.gz"
  sha256 "90c694b01800dd98959c475b69143486b459b154bb48c200dd42a7dddbfc6c4c"
  license "MIT"

  depends_on "python@3.12"

  def install
    virtualenv_install_with_resources
  end

  test do
    assert_match "1.1.0", shell_output("#{bin}/fvk --version")
  end
end
