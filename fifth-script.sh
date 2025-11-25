#!/bin/bash



#######
#hadeed
#11/22/2025
#read servers from the file into an array using mapfile
#######
#reading file
mapfile -t i < servers.txt
#for loop
for i in "${i[@]}"
do
	echo "checking $i"
	#using curl to check
	curl -Is --max-time 5 "http://$i" > /dev/null 2>&1
	#check if its succed or not
	if [ $? -eq 0 ]; then
		echo "$i is reachable"
	else
		echo " $i is not reachable"
	fi
done
