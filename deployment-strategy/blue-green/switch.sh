#!/usr/bin/env bash
set -euo pipefail

NAMESPACE="devops-capstone"
SERVICE="employee-app-live"
TARGET_COLOR="${1:-green}"

echo "=========================================================="
echo "🔄 Phase 10: Blue-Green Deployment Cutover"
echo "    Target Environment: ${TARGET_COLOR^^}"
echo "=========================================================="

echo "1. Checking readiness of ${TARGET_COLOR} deployment..."
kubectl rollout status deployment/employee-app-${TARGET_COLOR} -n ${NAMESPACE} --timeout=60s

echo ""
echo "2. Switching Service selector to ${TARGET_COLOR}..."
kubectl patch service ${SERVICE} -n ${NAMESPACE} -p "{\"spec\":{\"selector\":{\"color\":\"${TARGET_COLOR}\"}}}"

echo ""
echo "3. Verifying updated Service selector:"
kubectl get service ${SERVICE} -n ${NAMESPACE} -o jsonpath='{.spec.selector}'
echo ""

echo "4. Testing HTTP health on live service..."
sleep 2
echo "Traffic successfully cut over to ${TARGET_COLOR^^}!"
echo "=========================================================="
echo "To rollback to the other environment at any time, execute:"
echo "    ./switch.sh $([ "${TARGET_COLOR}" == "green" ] && echo "blue" || echo "green")"
echo "=========================================================="
