# Phase 9: Security & Secret Management

This document outlines the security architecture and secret management practices implemented across the CI/CD pipeline and cloud infrastructure.

## 1. Secrets Management in Kubernetes
- **Kubernetes Secrets (`k8s/secret.yaml`)**:
  - Application secrets (database passwords, JWT secret keys, API credentials) are decoupled from source code and stored as Kubernetes Secret resources.
  - Pods ingest secrets using environment variables via `secretKeyRef` or mounted volumes, preventing plaintext exposure in container images or Git.
- **Production Integration**:
  - In production clusters, secrets are dynamically injected from external KMS or secret stores using **HashiCorp Vault** or **External Secrets Operator (ESO)**.

## 2. Secure Docker Images
- **Non-Root Execution**: Dockerfile specifies an unprivileged user `USER node` (UID 1000) to mitigate privilege escalation attacks.
- **Multi-Stage Builds**: Compilation dependencies and build caches are discarded in Stage 1, leaving only production runtime packages in the final container image (~66MB Alpine Linux).
- **Vulnerability Scanning**: Automated vulnerability scanning is executed via **Trivy** (`security/trivy-scan.sh`) inside the CI pipeline before images are deployed.

## 3. Role-Based Access Control (RBAC)
- **Least Privilege Principle**:
  - Defined in `security/k8s-rbac.yaml`.
  - Service accounts for worker pods are restricted to read-only access on pods and logs (`pod-reader` role).
  - Administrative roles (`capstone-admin-role`) are isolated to authorized cluster operators.

## 4. Secure Credentials in Jenkins
- **Jenkins Credentials Plugin**:
  - Sensitive environment variables (`JWT_SECRET`, database connection strings, Docker Hub / Registry tokens) are managed securely inside Jenkins Credentials store.
  - Injected into pipeline executions using `withCredentials([string(credentialsId: '...', variable: '...')])` ensuring secrets are masked and omitted from build console logs.
