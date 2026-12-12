# KubeCTL Ltd Official Homebrew Tap

Zero-agent, open-source `kubectl` diagnostic plugins for **Gateway API**, **MetalLB / Cilium BGP**, **KubeVirt VMware migrations**, **Static CPUManager / NUMA pinning**, and **CFS CPU throttling** — maintained by [KubeCTL Ltd](https://kubectl.ltd/open-source.html).

## Quick Install (macOS & Linux)

```bash
brew tap kubectl-ltd/tap

brew install kubectl-ltd/tap/kubectl-gw-trace
brew install kubectl-ltd/tap/kubectl-cpu-pin
brew install kubectl-ltd/tap/kubectl-hw-doctor
brew install kubectl-ltd/tap/kubectl-throttled
brew install kubectl-ltd/tap/kubectl-vm-ready
```

## Available Formulas

| Formula | `kubectl` Command | Purpose |
| :--- | :--- | :--- |
| `kubectl-gw-trace` | `kubectl gw-trace` | Trace Kubernetes Gateway API routes (`HTTPRoute`/`GRPCRoute`/`ReferenceGrant`) & `<pending>` MetalLB/Cilium LoadBalancers |
| `kubectl-cpu-pin` | `kubectl cpu-pin` | Inspect Kubelet `Static` CPUManager, `single-numa-node` TopologyManager, `1Gi` HugePages & cAdvisor CFS throttling |
| `kubectl-hw-doctor` | `kubectl hw-doctor` | Bare-metal CPU/NUMA + NVIDIA GPU (`Pending`, NVML mismatch, Xid faults) hardware diagnostics |
| `kubectl-throttled` | `kubectl throttled` | Cluster-wide audit of `Pending` pods, `OOMKilled` containers, and CFS CPU throttling |
| `kubectl-vm-ready` | `kubectl vm-ready` | KubeVirt & VMware-to-Kubernetes preflight check (`/dev/kvm`, HugePages, CPUManager, RWX live-migration CSI) |
