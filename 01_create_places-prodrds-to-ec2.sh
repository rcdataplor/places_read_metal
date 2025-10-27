#!/bin/bash
#
# -----------------------------------------------------------------------------
# Script Name : 01_create_places-prodrds-to-ec2.sh
# Description : Create AWS DMS tasks 
# Author      : RC (rc@dataplor.com)
# Created On  : 2025-03-25
# Last Updated: 2025-10-03
# Version     : 3.0
# -----------------------------------------------------------------------------
# Run this for instruction:  
#   ./01_create_places-prodrds-to-ec2.sh 
#
# -----------------------------------------------------------------------------


script_dir="/opt/dba/aws/dms/rdsprod_to_ec2placesreadmetal/json"

region=$1
replication_task_settings=$2
repinstance=$3
source_endpoint=$4
beginning_range=$5

  if [[ "$replication_task_settings" == "ddl" && "$beginning_range" == "nonplaces" ]]; then
	replication_task_settings_file="file://${script_dir}/tasksettings/nonplaces_ddl.json"

elif [[ "$replication_task_settings" == "ddl" && "$beginning_range" == "placedlvr" ]]; then
        replication_task_settings_file="file://${script_dir}/tasksettings/place_deliveries_ddl.json"

elif [[ "$replication_task_settings" == "ddl" ]]; then
	replication_task_settings_file="file://${script_dir}/tasksettings/places_ddl.json"

else
	replication_task_settings_file="file://${script_dir}/tasksettings/places_noddl.json"
fi

echo "region=$1"
echo "replication_task_settings=$2"
echo "beginning_range=$3"
echo ${0} $1 $2 $3 $4 $5 starting...
echo ""
echo ""

active_sessions=$(psql -e -h dataplor-api.csmbeii1hyqa.us-east-1.rds.amazonaws.com -U dba dataplor_production -c "select usename,datname,state,count(*) from pg_stat_activity group by 1,2,3;")

# Check if no arguments are passed
if [[ $# -eq 0 ]]; then
  echo ""
  echo ""
  echo "Active sessions: ${active_sessions}"
  echo ""
  echo ""
  echo "Usage: $0 <region> <rep_task_setting> <rep_instance> <source_endpoint> <beginning_range>"
  echo ""
  echo "Example:"
  echo " $0 us-east-1 ddl   dataplor-api-prod-rds-rep1 dataplor-api-prod nonplaces"
  echo " $0 us-east-1 ddl   dataplor-api-prod-rds-rep1 dataplor-api-prod placedlvr"
  echo " $0 us-east-1 ddl   dataplor-api-prod-rds-rep1 dataplor-api-prod 000000000"
  echo " $0 us-east-1 noddl dataplor-api-prod-rds-rep1 dataplor-api-prod 040000000"
  echo " $0 us-east-1 noddl dataplor-api-prod-rds-rep1 dataplor-api-prod 080000000"
  echo " $0 us-east-1 noddl dataplor-api-prod-rds-rep1 dataplor-api-prod 120000000"
  echo " $0 us-east-1 noddl dataplor-api-prod-rds-rep1 dataplor-api-prod 160000000"
  echo " $0 us-east-1 noddl dataplor-api-prod-rds-rep2 dataplor-api-prod 200000000"
  echo " $0 us-east-1 noddl dataplor-api-prod-rds-rep2 dataplor-api-prod 240000000"
  echo " $0 us-east-1 noddl dataplor-api-prod-rds-rep2 dataplor-api-prod 280000000"
  echo " $0 us-east-1 noddl dataplor-api-prod-rds-rep2 dataplor-api-prod 320000000"
  echo " $0 us-east-1 noddl dataplor-api-prod-rds-rep2 dataplor-api-prod 360000000"
  echo " $0 us-east-1 noddl dataplor-api-prod-rds-rep2 dataplor-api-prod 400000000"
  echo ""
  echo "Arguments:"
  echo "  region - us-east-1 | us-east-2"
  echo "  replication task setting - ddl | noddl"
  echo "  replication instance - dataplor-api-stage-rds-replication-instance | dataplor-api-prod-rds-rep1 | dataplor-api-prod-rds-rep2"
  echo "  source endpoint - dataplor-api-staging | dataplor-api-prod"
  echo "  beginning range - nonplaces | 000000000-400000000"
  echo ""
  echo ""
  exit 1
fi


cmd="aws dms create-replication-task \\
--region ${region} \\
--migration-type full-load-and-cdc \\
--replication-instance-arn    arn:aws:dms:${region}:930917098718:rep:${repinstance} \\
--source-endpoint-arn         arn:aws:dms:${region}:930917098718:endpoint:${source_endpoint} \\
--target-endpoint-arn         arn:aws:dms:${region}:930917098718:endpoint:dataplor-api-placesread-ec2 \\
--replication-task-settings   $replication_task_settings_file \\
--table-mappings              file://${script_dir}/mappingrules/load_${beginning_range}.json \\
--replication-task-identifier places-prodrds-to-ec2-${beginning_range} \\
--resource-identifier         places-prodrds-to-ec2-${beginning_range}"

echo "Command to execute:"
echo "$cmd"
echo ""
echo ""


# Ask if the user wants to actually run it
read -p "Proceed to execute replication task \"places-prodrds-to-ec2-${beginning_range}\"? (yes/y): " run_answer
run_answer=$(echo "$run_answer" | tr '[:upper:]' '[:lower:]') # normalize to lowercase
echo ""
echo ""

if [[ "$run_answer" == "yes" || "$run_answer" == "y" ]]; then
  echo "Executing command..."
  eval "$cmd"
else
  echo "Not executing. Test run only."
fi

echo ""
echo ""
echo ""
echo ${0} complete...
echo ""
echo ""
echo ""
