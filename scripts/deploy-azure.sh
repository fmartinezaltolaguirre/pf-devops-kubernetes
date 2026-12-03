#!/bin/bash

set -e

source environments/azure.env

az login

az aks get-credentials \
 --resource-group $AKS_RESOURCE_GROUP \
 --name $AKS_CLUSTER_NAME \
 --overwrite-existing

kubectl get nodes
