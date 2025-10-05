#!/bin/bash

# Simple ECS Health Check Script
# Created by: Palak Seth
# This script checks if ECS services are running properly

echo "=== ECS Health Check ==="
echo "Started at: $(date)"
echo ""

# Check ECS clusters
echo "1. Checking ECS Clusters:"
aws ecs list-clusters --query "clusterArns[]" --output table

echo ""

# Check running services
echo "2. Checking ECS Services:"
clusters=$(aws ecs list-clusters --query "clusterArns[]" --output text)

for cluster in $clusters; do
  echo "Cluster: $cluster"
  aws ecs list-services --cluster $cluster --query "serviceArns[]" --output table
done

echo ""

# Check if services have running tasks
echo "3. Checking Service Health:"
for cluster in $clusters; do
  services=$(aws ecs list-services --cluster $cluster --query "serviceArns[]" --output text)
  
  for service in $services; do
    service_name=$(echo $service | awk -F'/' '{print $2}')
    running_count=$(aws ecs describe-services --cluster $cluster --services $service --query "services[0].runningCount" --output text)
    desired_count=$(aws ecs describe-services --cluster $cluster --services $service --query "services[0].desiredCount" --output text)
    
    if [ "$running_count" -eq "$desired_count" ]; then
      echo "✅ Service $service_name: Healthy ($running_count/$desired_count tasks running)"
    else
      echo "❌ Service $service_name: Unhealthy ($running_count/$desired_count tasks running)"
    fi
  done
done

echo ""
echo "=== Health Check Complete ==="