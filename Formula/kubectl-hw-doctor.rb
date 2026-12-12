class KubectlHwDoctor < Formula
  desc "Audit Kubernetes bare-metal CPU pinning, NUMA, CFS throttling, and NVIDIA GPUs"
  homepage "https://kubectl.ltd/kubectl-hw-doctor.html"
  version "0.1.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/kubectl-ltd/kubectl-hw-doctor/releases/download/v0.1.0/kubectl-hw-doctor_v0.1.0_darwin_arm64.tar.gz"
      sha256 "ea97b2a8cccb39cc0144d95a32246d5d4ae0059f8ef433830f6c3751abc9afcd"
    else
      url "https://github.com/kubectl-ltd/kubectl-hw-doctor/releases/download/v0.1.0/kubectl-hw-doctor_v0.1.0_darwin_amd64.tar.gz"
      sha256 "5bda477216420d096a74be01a988579391af15c602af6079bc70ac93ffc2d8e7"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/kubectl-ltd/kubectl-hw-doctor/releases/download/v0.1.0/kubectl-hw-doctor_v0.1.0_linux_arm64.tar.gz"
      sha256 "73413c040c80e123a79720c0a2ec5a115d14d6d45a40311a60e07bd0723c3779"
    else
      url "https://github.com/kubectl-ltd/kubectl-hw-doctor/releases/download/v0.1.0/kubectl-hw-doctor_v0.1.0_linux_amd64.tar.gz"
      sha256 "cd4cea6521d677cd0d98cd32f80925e2076334211382e2624a99dfdcb1871617"
    end
  end

  def install
    bin.install "kubectl-hw_doctor"
  end
end
