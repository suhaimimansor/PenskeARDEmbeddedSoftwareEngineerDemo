#!/usr/bin/env bash
# Deploy script for Fleet Vehicle Diagnostics & Telematics Platform
# Usage: ./scripts/deploy.sh [dev|prod]

set -euo pipefail

ENVIRONMENT="${1:-dev}"

echo "=============================================="
echo " ARD Fleet Diagnostics - Kubernetes Deployment"
echo " Environment: ${ENVIRONMENT}"
echo "=============================================="

# Validate environment
if [[ "$ENVIRONMENT" != "dev" && "$ENVIRONMENT" != "prod" ]]; then
    echo "ERROR: Invalid environment. Use 'dev' or 'prod'."
    exit 1
fi

# Check prerequisites
command -v kubectl >/dev/null 2>&1 || { echo "ERROR: kubectl is required."; exit 1; }
command -v helm >/dev/null 2>&1 || { echo "ERROR: Helm is required."; exit 1; }

echo ""
echo "[1/3] Building container images..."
docker-compose build

echo ""
echo "[2/3] Applying Kubernetes manifests..."
kubectl apply -k "kubernetes/overlays/${ENVIRONMENT}/"

echo ""
echo "[3/3] Verifying deployment..."
kubectl get pods -n ard-${ENVIRONMENT}

echo ""
echo "Deployment to ${ENVIRONMENT} complete!"
