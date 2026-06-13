class QuantumMemoryGraph < Formula
  include Language::Python::Virtualenv

  desc "Knowledge graph + QAOA subgraph optimization for AI agent memory"
  homepage "https://github.com/Dustin-a11y/quantum-memory-graph"
  url "https://files.pythonhosted.org/packages/8d/fb/040bc77a93d5f41ebf092bdc2dffd1eab4404a3cf83d6ad6e4e6d0dcb7ab/quantum_memory_graph-1.2.1.tar.gz"
  sha256 "a60593ffe80cde8ce6881c46793e986ebb25d2a1813d151b6c818854c65ed23d"
  license "MIT"

  depends_on "python@3.12"

  def install
    virtualenv_install_with_resources
  end

  test do
    system libexec/"bin/python", "-c", "from quantum_memory_graph import __version__; print(__version__)"
  end
end
