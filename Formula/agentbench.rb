class Agentbench < Formula
  include Language::Python::Virtualenv

  desc "Agentic coding benchmark for local and cloud models"
  homepage "https://github.com/tiagoflino/agentbench"
  url "https://github.com/tiagoflino/agentbench/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "df8025243bf79dd26fff08f3c28b4c8af343a245a7386b09c66b52e43375703e"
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
