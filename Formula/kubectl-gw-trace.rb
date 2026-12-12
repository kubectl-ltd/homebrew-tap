class KubectlGwTrace < Formula
  desc "Trace Kubernetes Gateway API routes and bare-metal/cloud LoadBalancer health"
  homepage "https://kubectl.ltd/kubectl-gw-trace.html"
  version "0.1.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/kubectl-ltd/kubectl-gw-trace/releases/download/v0.1.0/kubectl-gw-trace_v0.1.0_darwin_arm64.tar.gz"
      sha256 "d58f6bb7e33b644c2ac8a96944a49af18ed8652276ef15aab6620d25c3e1217f"
    else
      url "https://github.com/kubectl-ltd/kubectl-gw-trace/releases/download/v0.1.0/kubectl-gw-trace_v0.1.0_darwin_amd64.tar.gz"
      sha256 "e2ba5d78fad2c7d0981d63cf101db8b7abb0860b8e21e8778f5c2a243523bbad"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/kubectl-ltd/kubectl-gw-trace/releases/download/v0.1.0/kubectl-gw-trace_v0.1.0_linux_arm64.tar.gz"
      sha256 "e37b00b5e03fcc77e892dbee172c08865246084783d7673df0934242a8b037c9"
    else
      url "https://github.com/kubectl-ltd/kubectl-gw-trace/releases/download/v0.1.0/kubectl-gw-trace_v0.1.0_linux_amd64.tar.gz"
      sha256 "3a4965b3dd4ce23ad702051827241c12af7e400ed61e0fe5e0a6cf5cbb706c55"
    end
  end

  def install
    bin.install "kubectl-gw_trace"
  end

  test do
    assert_match "v0.1.0", shell_output("#{bin}/kubectl-gw_trace --version")
  end
end
