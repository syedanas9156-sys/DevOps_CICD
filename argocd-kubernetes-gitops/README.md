# GitOps Application Deployment with Argo CD and Kubernetes

This repository contains Kubernetes manifests for a two-replica NGINX workload, a ClusterIP service, namespace definition and an Argo CD Application configured for automated sync and self-healing.

## Prerequisites
- Kubernetes cluster and `kubectl` access
- Argo CD installed in the cluster

## Deploy
```bash
kubectl apply -f kubernetes/namespace.yaml
kubectl apply -f kubernetes/deployment.yaml
kubectl apply -f kubernetes/service.yaml
```

Update `repoURL` in `argocd/application.yaml` if you fork this repository, then register the application:
```bash
kubectl apply -f argocd/application.yaml
```

Check status with `kubectl get pods,svc -n gitops-demo` and `kubectl get applications -n argocd`. A successful cluster deployment requires a configured Kubernetes cluster and Argo CD; this repository alone does not imply a live deployment.
