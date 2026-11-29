#!/usr/bin/env bash
set -euo pipefail

NAMESPACE="devops-capstone"
DEPLOYMENT="employee-app"
NEW_IMAGE="employee-management-app:v2.0.0"

echo "=========================================================="
echo "🔄 Phase 4 Kubernetes Demonstration: Zero-Downtime Rolling Update"
echo "=========================================================="

echo "1. Checking current deployment image and rollout history:"
kubectl rollout history deployment/${DEPLOYMENT} -n ${NAMESPACE}

echo ""
echo "2. Triggering Rolling Update to image ${NEW_IMAGE}..."
kubectl set image deployment/${DEPLOYMENT} employee-app=${NEW_IMAGE} -n ${NAMESPACE} --record

echo ""
echo "3. Monitoring live rolling update progress (maxSurge=1, maxUnavailable=0):"
kubectl rollout status deployment/${DEPLOYMENT} -n ${NAMESPACE}

echo ""
echo "4. Updated rollout history:"
kubectl rollout history deployment/${DEPLOYMENT} -n ${NAMESPACE}

echo ""
echo "5. Pod status after rolling update:"
kubectl get pods -n ${NAMESPACE} -l app=employee-app
echo "=========================================================="
echo "✅ Rolling update demonstration completed successfully!"
echo "=========================================================="
