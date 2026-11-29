#!/usr/bin/env bash
set -euo pipefail

NAMESPACE="devops-capstone"
DEPLOYMENT="employee-app"

echo "=========================================================="
echo "📈 Phase 4 Kubernetes Demonstration: Pod Scaling"
echo "=========================================================="

echo "Current replica status:"
kubectl get deployment ${DEPLOYMENT} -n ${NAMESPACE}

echo ""
echo "🚀 Scaling deployment/${DEPLOYMENT} up to 5 replicas..."
kubectl scale deployment/${DEPLOYMENT} --replicas=5 -n ${NAMESPACE}

echo "Watching pods start up..."
kubectl rollout status deployment/${DEPLOYMENT} -n ${NAMESPACE} --timeout=60s

echo ""
echo "Active Pods after scale-up:"
kubectl get pods -n ${NAMESPACE} -l app=employee-app

sleep 2

echo ""
echo "📉 Scaling deployment/${DEPLOYMENT} down to 2 replicas..."
kubectl scale deployment/${DEPLOYMENT} --replicas=2 -n ${NAMESPACE}

echo "Waiting for scale-down..."
sleep 5

echo ""
echo "Active Pods after scale-down:"
kubectl get pods -n ${NAMESPACE} -l app=employee-app
echo "=========================================================="
echo "✅ Scaling demonstration completed successfully!"
echo "=========================================================="
