#!/usr/bin/env bash
set -euo pipefail

NAMESPACE="devops-capstone"
DEPLOYMENT="employee-app"

echo "=========================================================="
echo "⏪ Phase 4 Kubernetes Demonstration: Rollback & Recovery"
echo "=========================================================="

echo "1. Checking rollout history before rollback:"
kubectl rollout history deployment/${DEPLOYMENT} -n ${NAMESPACE}

echo ""
echo "2. Executing rollback to previous stable revision (undo):"
kubectl rollout undo deployment/${DEPLOYMENT} -n ${NAMESPACE}

echo ""
echo "3. Monitoring rollback progress:"
kubectl rollout status deployment/${DEPLOYMENT} -n ${NAMESPACE}

echo ""
echo "4. Revision details after rollback:"
kubectl rollout history deployment/${DEPLOYMENT} -n ${NAMESPACE}

echo ""
echo "5. Active Pods running rolled-back revision:"
kubectl get pods -n ${NAMESPACE} -l app=employee-app
echo "=========================================================="
echo "✅ Rollback demonstration completed successfully!"
echo "=========================================================="
