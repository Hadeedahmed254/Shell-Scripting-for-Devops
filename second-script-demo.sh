#!/bin/bash


#########
# Author: Hadeed Ahmed
# Date: 11/21/2025
# Making this script to check free disk space, vanact memory, real time running process. Additionlly to fetch specific 	PID of users. At the last, see log for ERRORS
#########

set -x #debug mode
set -o #for pipeline failure
set -e #for command failure

df
free
nproc
ps -ef | grep "hadeed12" | awk -F" " '{print $2}'
