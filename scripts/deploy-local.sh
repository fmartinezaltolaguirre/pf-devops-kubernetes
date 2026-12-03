#!/bin/bash

set -e

echo "[INFO] Deploying TechWave to Docker Desktop"

kubectl config use-context docker-desktop

kubectl apply -f app/k8s/namespace.yaml
kubectl apply -f app/k8s/configmap.yaml
kubectl apply -f app/k8s/secret.yaml
kubectl apply -f app/k8s/deployment-blue.yaml
kubectl apply -f app/k8s/deployment-green.yaml
kubectl apply -f app/k8s/service.yaml

kubectl get all -n techwave
