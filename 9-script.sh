#!/bin/bash
#
#######
#Name:Hadeed Ahmed
#Date:11/24/2025
#This script is to list the collaborator of repo, who has read access
#######
#

USERNAME=$username
TOKEN=$token

organization=$1
repo=$2

echo " listing the user of of repo who have read access to ${organization}/${repo}"


#git hub api
API_URL="https://api.github.com"

function make_request {
	local x=$1
	local url=${API_URL}/${x}
	curl -s -u ${USERNAME}:${TOKEN} $url
}
function list_users {
	local endpoint=repos/${organization}/${repo}/collaborators
	collaborators=$(make_request $endpoint | jq -r '.[] | select(.permissions.pull == true) | .login')
	if [[ -z "$collaborators" ]]; then
        	echo "No users with read access found for ${organization}/${repo}."
        else
        	echo "Users with read access to ${organization}/${repo}:"
        	echo "$collaborators"
    	fi
}

list_users


