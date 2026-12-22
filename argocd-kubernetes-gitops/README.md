# GitOps Application Deployment with ArgoCD and Kubernetes

**Status: Project blueprint / implementation in progress**

## Objective
Demonstrate declarative Kubernetes deployment managed through a GitOps workflow.

## Planned architecture
- Kubernetes cluster (local kind/minikube for development).
- Sample containerized application.
- Kubernetes Deployment and Service manifests.
- ArgoCD application definition tracking a Git repository.
- Git-based configuration updates and reconciliation.

## Planned implementation
1. Containerize a small sample web application.
2. Create Kubernetes manifests and resource limits.
3. Install ArgoCD in a local test cluster.
4. Configure an ArgoCD Application to track the manifests.
5. Change a manifest and verify reconciliation.

## Validation checklist
- [ ] Dockerfile and image build instructions
- [ ] Kubernetes Deployment and Service
- [ ] ArgoCD Application manifest
- [ ] Sync and rollback walkthrough
- [ ] Screenshots or logs of successful deployment
