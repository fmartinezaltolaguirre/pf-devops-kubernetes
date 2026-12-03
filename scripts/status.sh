#!/bin/bash

echo
echo "=== DEPLOYMENTS ==="
kubectl get deployments -n techwave

echo
echo "=== PODS ==="
kubectl get pods -n techwave

echo
echo "=== SERVICES ==="
kubectl get svc -n techwave

echo
echo "=== ENDPOINTS ==="
kubectl get endpoints -n techwave
