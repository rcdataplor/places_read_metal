
#!/bin/bash
#
# -----------------------------------------------------------------------------
# Script Name : 00_create_replication_task.sh
# Description : Create AWS DMS tasks
# Author      : RC (rc@dataplor.com)
# Created On  : 2025-03-25
# Last Updated: 2025-10-03
# Version     : 3.0
# -----------------------------------------------------------------------------
# Instruction: 
#   ./00_create_replication_task.sh
#
# -----------------------------------------------------------------------------

rep_instance_name=$1


# Check if no arguments are passed
if [[ $# -eq 0 ]]; then
  echo ""
  echo ""
  echo "Usage: $0 <rep_instance_name>"
  echo ""
  echo "Example:"
  echo " $0 udataplor-api-prod-rds-rep1"
  echo " $0 udataplor-api-prod-rds-rep2"
  echo ""
  echo "Arguments:"
  echo "  replication instance - dataplor-api-prod-rds-rep1 | dataplor-api-prod-rds-rep2"
  echo ""
  echo ""
  exit 1
fi


aws dms create-replication-instance \
    --region us-east-1 \
    --replication-instance-identifier $rep_instance_name \
    --replication-instance-class dms.r6i.24xlarge \
    --allocated-storage 6144 \
    --engine-version 3.5.3 \
    --no-multi-az \
    --publicly-accessible \
    --replication-subnet-group-identifier default-vpc-04570e0745197d675 \
    --vpc-security-group-ids sg-0ebe99561abfef67c sg-08fc4d48b9f117092 \
    --kms-key-id arn:aws:kms:us-east-1:930917098718:key\/98ed7af7-4f34-436a-a041-31ba28bbb915 \
    --no-auto-minor-version-upgrade \
    --tags Key=Name,Value=dataplor-api-prod-ec2-replication-instance \
    --tags Key=stack,Value=places_read \
    --tags Key=stack-type,Value=primary
