class Agentbench < Formula
  include Language::Python::Virtualenv

  desc "Agentic coding benchmark for local and cloud models"
  homepage "https://github.com/tiagoflino/agentbench"
  url "https://files.pythonhosted.org/packages/f2/87/82f039b12da6a44167366e49739c21e1547c8997730617dba356988cf211/agentbench_ai-0.6.0.tar.gz"
  sha256 "9cf95b226d5d2a542d5463cefa1042a79253a07fcaa88f14737ec420ebef386d"
  license "MIT"

  depends_on "python@3.12"

  resource "rich" do
    url "https://files.pythonhosted.org/packages/19/71/39c7c0d87f8d4e6c020a393182060eaefeeae6c01dab6a84ec346f2567df/rich-13.9.4-py3-none-any.whl"
    sha256 "6049d5e6ec054bf2779ab3358186963bac2ea89175919d699e378b99738c2a90"
  end

  resource "markdown-it-py" do
    url "https://files.pythonhosted.org/packages/42/d7/1ec15b46af6af88f19b8e5ffea08fa375d433c998b8a7639e76935c14f1f/markdown_it_py-3.0.0-py3-none-any.whl"
    sha256 "355216845c60bd96232cd8d8c40e8f9765cc86f46880e43a8fd22dc1a1a8cab1"
  end

  resource "mdurl" do
    url "https://files.pythonhosted.org/packages/b3/38/89ba8ad64ae25be8de66a6d463314cf1eb366222074cfda9ee839c56a4b4/mdurl-0.1.2-py3-none-any.whl"
    sha256 "84008a41e51615a49fc9966191ff91509e3c40b939176e643fd50a5c2196b8f8"
  end

  resource "pygments" do
    url "https://files.pythonhosted.org/packages/f7/3f/01c8b82017c199075f8f788d0d906b9ffbbc5a47dc9918a945e13d5a2bda/pygments-2.18.0-py3-none-any.whl"
    sha256 "b8e6aca0523f3ab76fee51799c488e38782ac06eafcf95e7ba832985c8e7b13a"
  end

  def install
    virtualenv_install_with_resources
  end

  test do
    assert_match "agentbench", shell_output("#{bin}/agentbench --version")
    output = shell_output("#{bin}/agentbench --home #{testpath} list --json")
    assert_match "t26-stream", output
    system libexec/"bin/python", "-c", "import rich, agentbench"
  end
end
