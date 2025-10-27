#!/bin/bash
#
# -----------------------------------------------------------------------------
# Script Name : 02_control_places-prodrds-to-ec2.sh
# Description : Control AWS DMS Tasks
# Author      : RC (rc@dataplor.com)
# Created On  : 2025-03-25
# Last Updated: 2025-10-03
# Version     : 3.0
# -----------------------------------------------------------------------------
# Run this for nstruction: 
#   ./02_control_places-prodrds-to-ec2.sh
#
# -----------------------------------------------------------------------------


# Check if no arguments are passed
if [[ $# -eq 0 ]]; then
  echo ""
  echo ""
  echo "Usage: $0 <region> <beginning range> <control> <start replication task type>"
  echo ""
  echo "Example:"

  echo " $0 us-east-1 nonplaces start "start-replication""
  echo " $0 us-east-1 placedlvr start "start-replication""
  echo " $0 us-east-1 000000000 start "start-replication""
  echo " $0 us-east-1 040000000 start "start-replication""
  echo " $0 us-east-1 080000000 start "start-replication""
  echo " $0 us-east-1 120000000 start "start-replication""
  echo " $0 us-east-1 160000000 start "start-replication""
  echo " $0 us-east-1 200000000 start "start-replication""
  echo " $0 us-east-1 240000000 start "start-replication""
  echo " $0 us-east-1 280000000 start "start-replication""
  echo " $0 us-east-1 320000000 start "start-replication""
  echo " $0 us-east-1 360000000 start "start-replication""
  echo " $0 us-east-1 400000000 start "start-replication""  
  echo ""
  echo " $0 us-east-1 nonplaces start "resume-processing""
  echo " $0 us-east-1 placedlvr start "resume-processing""
  echo " $0 us-east-1 000000000 start "resume-processing""
  echo " $0 us-east-1 040000000 start "resume-processing""
  echo " $0 us-east-1 080000000 start "resume-processing""
  echo " $0 us-east-1 120000000 start "resume-processing""
  echo " $0 us-east-1 160000000 start "resume-processing""
  echo " $0 us-east-1 200000000 start "resume-processing""
  echo " $0 us-east-1 240000000 start "resume-processing""
  echo " $0 us-east-1 280000000 start "resume-processing""
  echo " $0 us-east-1 320000000 start "resume-processing""
  echo " $0 us-east-1 360000000 start "resume-processing""
  echo " $0 us-east-1 400000000 start "resume-processing""
  echo ""
  echo " $0 us-east-1 nonplaces start "reload-target""
  echo " $0 us-east-1 placedlvr start "reload-target""
  echo " $0 us-east-1 000000000 start "reload-target""
  echo " $0 us-east-1 040000000 start "reload-target""
  echo " $0 us-east-1 080000000 start "reload-target""
  echo " $0 us-east-1 120000000 start "reload-target""
  echo " $0 us-east-1 160000000 start "reload-target""
  echo " $0 us-east-1 200000000 start "reload-target""
  echo " $0 us-east-1 240000000 start "reload-target""
  echo " $0 us-east-1 280000000 start "reload-target""
  echo " $0 us-east-1 320000000 start "reload-target""
  echo " $0 us-east-1 360000000 start "reload-target""
  echo " $0 us-east-1 400000000 start "reload-target""
  echo ""
  echo " $0 us-east-1 nonplaces stop"
  echo " $0 us-east-1 placedlvr stop"
  echo " $0 us-east-1 000000000 stop"
  echo " $0 us-east-1 040000000 stop"
  echo " $0 us-east-1 080000000 stop"
  echo " $0 us-east-1 120000000 stop"
  echo " $0 us-east-1 160000000 stop"
  echo " $0 us-east-1 200000000 stop"
  echo " $0 us-east-1 240000000 stop"
  echo " $0 us-east-1 280000000 stop"
  echo " $0 us-east-1 320000000 stop"
  echo " $0 us-east-1 360000000 stop"
  echo " $0 us-east-1 400000000 stop"
  echo ""
  echo " $0 us-east-1 nonplaces delete"
  echo " $0 us-east-1 placedlvr delete"
  echo " $0 us-east-1 000000000 delete"
  echo " $0 us-east-1 040000000 delete"
  echo " $0 us-east-1 080000000 delete"
  echo " $0 us-east-1 120000000 delete"
  echo " $0 us-east-1 160000000 delete"
  echo " $0 us-east-1 200000000 delete"
  echo " $0 us-east-1 240000000 delete"
  echo " $0 us-east-1 280000000 delete"
  echo " $0 us-east-1 320000000 delete"
  echo " $0 us-east-1 360000000 delete"
  echo " $0 us-east-1 400000000 delete"
  echo ""
  echo "Arguments:"
  echo "  region - us-east-1 | us-east-2"
  echo "  beginning range - nonplaces | 000000000-400000000"
  echo "  control - start | stop | delete "
  echo "  start replication task type - start-replication (initialize only) | resume-processing (resume after stop) | reload-target (restart after stop)"
  echo ""
  echo ""
  exit 1
fi



region=$1
beginning_range=$2
control=$3  # First argument passed to the script
startreplicationtasktype=$4

# Possible start-replication-task-type values:
### start-replication is "valid only for tasks running for the first time"
### resume-processing --use if task was created prior then stopped
### reload-target --

if [[ "$control" == "start" ]]; then

	read -p "Is public.places_${beginning_range} truncated on the target instance? (Y/N): " confirm

	case "$confirm" in
	  [Yy]* )
		echo "Proceeding with the script..."

		cmd="
		aws dms start-replication-task \\
		--region ${region} \\
		--replication-task-arn arn:aws:dms:${region}:930917098718:task:places-prodrds-to-ec2-${beginning_range} \\
		--start-replication-task-type ${startreplicationtasktype}"

	    	echo "Command to execute:"
	    	echo "$cmd"
	    	echo ""
	    	echo ""

		# Ask if the user wants to actually run it
		read -p "Proceed to ${startreplicationtasktype} replication task \"places-prodrds-to-ec2-${beginning_range}\"? (Y/N): " run_answer
		run_answer=$(echo "$run_answer" | tr '[:upper:]' '[:lower:]') # normalize to lowercase
		echo ""
		echo ""

		if [[ "$run_answer" == "yes" || "$run_answer" == "y" ]]; then
			echo "Executing command..."
			eval "$cmd"
		else
			echo "Not executing. Test run only."
		fi
	    ;;
	  [Nn]* )
	  	echo "Exiting. Please execute the following on the target instance first."
	  	echo "psql -e -h ec2-52-6-125-65.compute-1.amazonaws.com -U dba places_read -c \"truncate public.places;\""
	  	exit 1
	    ;;
	  * )
	    	echo "Invalid input. Please enter Y or N."
	    	exit 1
	    ;;
	esac

elif [[ "$control" == "stop" ]]; then

	cmd="aws dms stop-replication-task \\
	--region ${region} \\
	--replication-task-arn arn:aws:dms:${region}:930917098718:task:places-prodrds-to-ec2-${beginning_range}"

	echo "Command to execute:"
	echo ""
	echo "$cmd"
	echo ""
	echo ""

	# Ask if the user wants to actually run it
	read -p "Proceed to stop replication task \"places-prodrds-to-ec2-${beginning_range}\"? (yes/y): " run_answer
	run_answer=$(echo "$run_answer" | tr '[:upper:]' '[:lower:]') # normalize to lowercase
	echo ""
	echo ""

	if [[ "$run_answer" == "yes" || "$run_answer" == "y" ]]; then
	  echo "Executing command..."
	echo ""
	  eval "$cmd"
	else
	  echo "Not executing. Test run only."
	fi



elif [[ "$control" == "delete" ]]; then

	cmd="aws dms delete-replication-task \\
	--region ${region} \\
	--replication-task-arn arn:aws:dms:us-east-1:930917098718:task:places-prodrds-to-ec2-${beginning_range}"

	echo "Command to execute:"
	echo "$cmd"
	echo ""
	echo ""

        # Ask if the user wants to actually run it
        read -p "Proceed to delete replication task \"places-prodrds-to-ec2-${beginning_range}\"? (yes/y): " run_answer
        run_answer=$(echo "$run_answer" | tr '[:upper:]' '[:lower:]') # normalize to lowercase
        echo ""
        echo ""

        if [[ "$run_answer" == "yes" || "$run_answer" == "y" ]]; then
          echo "Executing command..."
        echo ""
          eval "$cmd"
        else
          echo "Not executing. Test run only."
        fi

else
    	echo "Invalid action. Use: start or stop."
   	exit 1
fi

echo ""
echo ""
echo ""
echo ${0} complete...










