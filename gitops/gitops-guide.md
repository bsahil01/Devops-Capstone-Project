# Phase 11: GitOps with ArgoCD

GitOps is an operational framework that takes DevOps best practices used for application development (version control, collaboration, compliance, and CI/CD) and applies them to infrastructure and deployment automation.

In this project, **Git acts as the single source of truth** for Kubernetes cluster state.

---

## 1. GitOps Architecture

```
+------------------+         Git Commit / PR         +----------------------+
|    Developer     | ------------------------------> |  GitHub Repository   |
+------------------+                                 +----------+-----------+
                                                                |
                                             Auto-Detects Drift / Changes
                                                                v
+------------------+         Applies Manifests       +----------------------+
|  K8s Cluster     | <------------------------------ |     ArgoCD Engine    |
| (devops-capstone)|      (Self-Heal & Prune)        | (argocd namespace)   |
+------------------+                                 +----------------------+
```

---

## 2. Quickstart Guide: Running ArgoCD

### Step 1: Install ArgoCD in Kubernetes
```bash
# Create dedicated namespace
kubectl create namespace argocd

# Install ArgoCD components
kubectl apply -n argocd -f https://raw.githubusercontent.com/argoproj/argo-cd/stable/manifests/install.yaml

# Wait for ArgoCD server pods to be Ready
kubectl wait --for=condition=available deployment/argocd-server -n argocd --timeout=300s
```

### Step 2: Access the ArgoCD Web Dashboard
```bash
# Port-forward the ArgoCD UI
kubectl port-forward svc/argocd-server -n argocd 8080:443
```
Open **`https://localhost:8080`** in your browser.

- **Username**: `admin`
- **Initial Password**: retrieve via CLI:
  ```bash
  kubectl -n argocd get secret argocd-initial-admin-secret -o jsonpath="{.data.password}" | base64 -d && echo
  ```

### Step 3: Deploy Application via GitOps Manifest
```bash
kubectl apply -f gitops/argocd/argocd-app.yaml
```

ArgoCD will automatically clone `https://github.com/bsahil01/Devops-Capstone-Project`, parse the `k8s/` folder, and reconcile all Deployments, Services, ConfigMaps, and Secrets.

---

## 3. Automated Drift Detection & Self-Healing Demonstration

1. **Simulate Configuration Drift**:
   ```bash
   # Manually tamper with replica count in the cluster
   kubectl scale deployment/employee-app -n devops-capstone --replicas=10
   ```
2. **Observe GitOps Self-Healing**:
   - Within seconds, ArgoCD detects that the cluster state (`10` replicas) differs from the Git source of truth (`2` replicas).
   - Because `selfHeal: true` is configured in `argocd-app.yaml`, ArgoCD automatically scales the deployment back to `2` without human intervention.
