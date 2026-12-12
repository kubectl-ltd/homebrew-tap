class KubectlThrottled < Formula
  desc "Audit Pending pods, OOMKilled containers, and cAdvisor CFS CPU throttling"
  homepage "https://kubectl.ltd/kubectl-throttled.html"
  version "0.1.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/kubectl-ltd/kubectl-throttled/releases/download/v0.1.0/kubectl-throttled_v0.1.0_darwin_arm64.tar.gz"
      sha256 "60e831dcf0ce88f28061da8ce50e05dc038580d63b911d3323574b86b7f73de2"
    else
      url "https://github.com/kubectl-ltd/kubectl-throttled/releases/download/v0.1.0/kubectl-throttled_v0.1.0_darwin_amd64.tar.gz"
      sha256 "f8e583b8b191a63d3decbdb8ec1414b4df0595f269cf3dd32d45e6e1675f1c4e"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/kubectl-ltd/kubectl-throttled/releases/download/v0.1.0/kubectl-throttled_v0.1.0_linux_arm64.tar.gz"
      sha256 "b4087c87a78d689ad32e96cb2b9e60bfd145a33063154f124030493d6ef325d9"
    else
      url "https://github.com/kubectl-ltd/kubectl-throttled/releases/download/v0.1.0/kubectl-throttled_v0.1.0_linux_amd64.tar.gz"
      sha256 "bfc6fac8bcbbb162460762a1fff77fe5e235362a24e51059fd6b8afd70640b9b"
    end
  end

  def install
    bin.install "kubectl-throttled"
  end

  test do
    assert_match "v0.1.0", shell_output("#{bin}/kubectl-throttled --version")
  end
end
