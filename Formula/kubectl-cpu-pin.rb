class KubectlCpuPin < Formula
  desc "Inspect Kubernetes Static CPUManager pinning, NUMA, HugePages & CFS throttling"
  homepage "https://kubectl.ltd/kubectl-cpu-pin.html"
  version "0.1.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/kubectl-ltd/kubectl-cpu-pin/releases/download/v0.1.0/kubectl-cpu-pin_v0.1.0_darwin_arm64.tar.gz"
      sha256 "f4a3c66181169c88f5095eb8afa50ea9ec1b0ee409644342cabf7f03d7563d86"
    else
      url "https://github.com/kubectl-ltd/kubectl-cpu-pin/releases/download/v0.1.0/kubectl-cpu-pin_v0.1.0_darwin_amd64.tar.gz"
      sha256 "adec3a1308c7471652100357d80147a1664e231cae64458f2c8842a61dff560b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/kubectl-ltd/kubectl-cpu-pin/releases/download/v0.1.0/kubectl-cpu-pin_v0.1.0_linux_arm64.tar.gz"
      sha256 "8376cdaa87dd9df6cfda96760769fc4185c2c9595e6abcba7c27e1a6525b7fc2"
    else
      url "https://github.com/kubectl-ltd/kubectl-cpu-pin/releases/download/v0.1.0/kubectl-cpu-pin_v0.1.0_linux_amd64.tar.gz"
      sha256 "aaaa8d5322d2d091c631e26bb7322afc9718c2661f2e719a7ce704b254b31a13"
    end
  end

  def install
    bin.install "kubectl-cpu_pin"
  end
end
