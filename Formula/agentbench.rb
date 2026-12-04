class Agentbench < Formula
  include Language::Python::Virtualenv

  desc "Agentic coding benchmark for local and cloud models"
  homepage "https://github.com/tiagoflino/agentbench"
  url "https://files.pythonhosted.org/packages/2f/57/36e655a427e4fc17362b129c3774d5f30f0a2fc21e1424a36de2e1dd7599/agentbench_ai-0.1.1.tar.gz"
  sha256 "a66bd3ef5a32e996d0eafd3382bf6f283d730d6ed86149929ded06f0576b3625"
  license "MIT"

  depends_on "python@3.12"

  def install
    virtualenv_install_with_resources
  end

  test do
    assert_match "agentbench", shell_output("#{bin}/agentbench --version")
    output = shell_output("#{bin}/agentbench --home #{testpath} list --json")
    assert_match "t26-stream", output
  end
end
