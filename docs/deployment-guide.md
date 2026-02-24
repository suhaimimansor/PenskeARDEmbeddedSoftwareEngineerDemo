# Deployment Guide

## Overview

This guide covers deploying the Fleet Vehicle Diagnostics & Telematics Platform locally and to a Kubernetes cluster.

## Prerequisites

- Docker 24+ and Docker Compose v2
- Kubernetes cluster (minikube, k3s, or cloud provider)
- Helm 3
- kubectl configured for your cluster

## Local Development (Docker Compose)

```bash
# Start all services
docker-compose up -d

# View logs
docker-compose logs -f

# Stop all services
docker-compose down
```

## Kubernetes Deployment

### Using Helm

```bash
# Add any required Helm repos
# helm repo add ...

# Install the application
helm install ard-platform kubernetes/helm-chart/ \
  --namespace ard \
  --create-namespace

# Check status
kubectl get pods -n ard
```

### Using Kustomize

```bash
# Development overlay
kubectl apply -k kubernetes/overlays/dev/

# Production overlay
kubectl apply -k kubernetes/overlays/prod/
```

## Environment Configuration

*TODO: Document required environment variables for each service.*

## Monitoring Setup

*TODO: Document Prometheus/Grafana deployment and configuration.*
