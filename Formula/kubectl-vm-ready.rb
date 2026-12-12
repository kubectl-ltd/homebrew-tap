class KubectlVmReady < Formula
  desc "Preflight check for KubeVirt and VMware-to-Kubernetes bare-metal migrations"
  homepage "https://kubectl.ltd/kubectl-vm-ready.html"
  version "0.1.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/kubectl-ltd/kubectl-vm-ready/releases/download/v0.1.0/kubectl-vm-ready_v0.1.0_darwin_arm64.tar.gz"
      sha256 "a695b09d460279d88da0974d98c52be48edd6a67d4a24dff57a650385832240f"
    else
      url "https://github.com/kubectl-ltd/kubectl-vm-ready/releases/download/v0.1.0/kubectl-vm-ready_v0.1.0_darwin_amd64.tar.gz"
      sha256 "737d0c0e2eccbf0d2bd13bf5016f63539f9172d71207a22a2c5556446b46a150"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/kubectl-ltd/kubectl-vm-ready/releases/download/v0.1.0/kubectl-vm-ready_v0.1.0_linux_arm64.tar.gz"
      sha256 "e62c5ec0a7c555a066a9da882f3e8bc2bcb121fbcc1559aa42e102dc889f803a"
    else
      url "https://github.com/kubectl-ltd/kubectl-vm-ready/releases/download/v0.1.0/kubectl-vm-ready_v0.1.0_linux_amd64.tar.gz"
      sha256 "01300d35e18484036e9508ebd4067ecea1959ee139a5e9a14b47c39f6b5e2b45"
    end
  end

  def install
    bin.install "kubectl-vm-ready" => "kubectl-vm_ready"
    bin.install_symlink "kubectl-vm_ready" => "kubectl-vm-ready"
  end

  test do
    assert_match "v0.1.0", shell_output("#{bin}/kubectl-vm_ready --version")
  end
end
