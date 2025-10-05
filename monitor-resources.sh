#!/bin/bash

# Simple AWS Resource Monitor
# Created by: Palak Seth
# This script monitors basic AWS resources

echo "=== AWS Resource Monitor ==="
echo "Checked at: $(date)"
echo ""

# Check EC2 instances
echo "1. EC2 Instances:"
aws ec2 describe-instances --query 'Reservations[].Instances[].{InstanceID:InstanceId, State:State.Name, Type:InstanceType}' --output table

echo ""

# Check S3 buckets
echo "2. S3 Buckets:"
aws s3api list-buckets --query 'Buckets[].{Name:Name, Created:CreationDate}' --output table

echo ""

# Check EBS volumes
echo "3. EBS Volumes:"
aws ec2 describe-volumes --query 'Volumes[].{VolumeID:VolumeId, Size:Size, State:State}' --output table

echo ""

# Check CloudWatch alarms
echo "4. CloudWatch Alarms:"
aws cloudwatch describe-alarms --query 'MetricAlarms[].{AlarmName:AlarmName, State:StateValue}' --output table

echo ""

echo "=== Monitoring Complete ==="