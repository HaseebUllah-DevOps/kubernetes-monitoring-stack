#!/usr/bin/env bash
set -euo pipefail
kubectl create ns monitoring || true
kubectl apply -f manifests/prometheus/prometheus-server.yaml
kubectl apply -f manifests/grafana/grafana-deployment.yaml
echo "Monitoring manifests applied."
