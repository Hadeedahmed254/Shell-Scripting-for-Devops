#!/bin/bash


########
#name:hadeed
#date:11/22/2025
#To check the server is reachable or not
########
#listing and saving all variables
servers=$(cat servers.txt)

#Looping through each server

for i in $servers
do
	echo "checking $i"
	#now sending only one ping packet
	ping -c 1 $i > /dev/null 2>&1
	#check if the ping was successfull or not
	if [ $? -eq 0 ];then
		echo "$i is reachable"
	else
		echo "$i is not reachable"

	fi
done
