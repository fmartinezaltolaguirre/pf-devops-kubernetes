#!/bin/bash

echo
echo "=== HEALTH ==="
curl -s http://localhost:8080/health

echo
echo
echo "=== VERSION ==="
curl -s http://localhost:8080/version

echo
