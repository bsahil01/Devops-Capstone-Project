#!/usr/bin/env bash
set -euo pipefail

echo "=========================================================="
echo "☸️  Deploying Employee Management System to Kubernetes"
echo "=========================================================="

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
K8S_DIR="$(cd "${SCRIPT_DIR}/.." && pwd)"

echo "1. Creating Namespace..."
kubectl apply -f "${K8S_DIR}/namespace.yaml"

echo "2. Applying ConfigMap & Secret..."
kubectl apply -f "${K8S_DIR}/configmap.yaml"
kubectl apply -f "${K8S_DIR}/secret.yaml"

echo "3. Provisioning Storage (PV & PVC)..."
kubectl apply -f "${K8S_DIR}/pv-pvc.yaml"

echo "4. Deploying PostgreSQL Database..."
kubectl apply -f "${K8S_DIR}/postgres-deployment.yaml"
kubectl apply -f "${K8S_DIR}/postgres-service.yaml"

echo "⏳ Waiting for PostgreSQL pod to become Ready..."
kubectl rollout status deployment/postgres -n devops-capstone --timeout=90s || true

echo "5. Deploying Application..."
kubectl apply -f "${K8S_DIR}/app-deployment.yaml"
kubectl apply -f "${K8S_DIR}/app-service.yaml"

echo "6. Applying Ingress & HPA..."
kubectl apply -f "${K8S_DIR}/ingress.yaml"
kubectl apply -f "${K8S_DIR}/hpa.yaml"

echo "⏳ Waiting for Employee App pods to become Ready..."
kubectl rollout status deployment/employee-app -n devops-capstone --timeout=120s || true

echo "=========================================================="
echo "✅ Deployment Complete! Current Cluster Status:"
echo "=========================================================="
kubectl get all -n devops-capstone
echo "=========================================================="
