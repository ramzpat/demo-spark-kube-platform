# Tutorial 1: Prerequisites

Before provisioning the platform, ensure you have the following tools installed:

1.  **Rancher Desktop** (or any local Kubernetes cluster like Minikube, Docker Desktop)
    *   Enable Kubernetes in settings.
    *   Ensure `kubectl` context is set to your cluster (e.g., `kubectl config use-context rancher-desktop`).

2.  **Terraform**
    *   Install via Homebrew: `brew install terraform`
    *   Verify: `terraform -version`

3.  **kubectl**
    *   Install via Homebrew: `brew install kubectl` (or via Rancher Desktop)
    *   Verify: `kubectl version --client`

4.  **Helm**
    *   Install via Homebrew: `brew install helm`
    *   Verify: `helm version`

## Verify Access
Run the following to check if you can talk to your cluster:
```bash
kubectl get nodes
```
You should see at least one node.
