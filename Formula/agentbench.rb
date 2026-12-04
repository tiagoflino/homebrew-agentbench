class Agentbench < Formula
  include Language::Python::Virtualenv

  desc "Agentic coding benchmark for local and cloud models"
  homepage "https://github.com/tiagoflino/agentbench"
  url "https://files.pythonhosted.org/packages/a8/6b/4a42a7a581aec080b375af12454b49b8fb31b39237459856d07d2289d246/agentbench_ai-0.1.0.tar.gz"
  sha256 "e0f612a1b83b739eb0fa4dd8ab799e32c30a91a5455443e84b4b60c47a8867e0"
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
