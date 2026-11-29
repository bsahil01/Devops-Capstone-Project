#!/usr/bin/env bash
set -euo pipefail

NAMESPACE="devops-capstone"
echo "Cleaning up all Kubernetes resources in namespace ${NAMESPACE}..."
kubectl delete namespace ${NAMESPACE} --timeout=60s || true
kubectl delete pv postgres-pv --timeout=30s || true
echo "Cleanup completed."
