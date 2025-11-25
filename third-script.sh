#!/bin/bash



##########
#name:hadeed
#date:11/22/2025
#we are using bashh arrays to store servers then ping and check which one we able to access
##########


#create a server array
servers=('google.com' 'facebook.com' 'amazon.com')
#set -x
#creating a for loop
for i in "${servers[@]}"
do
	echo "checking $i"
	#send one ping packet
	#ping -c 1 i$ > /dev/null 2>&1
	curl -Is --max-time 5 "https://$i" > /dev/null 2>&1
	#check if its succeds or not
	if [ $? -eq 0 ]; then
		echo "$i is reachable"
	else
		echo "$i is not reachable"
	fi
done
