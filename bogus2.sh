#!/bin/bash

hostToCheck=$1
ipToCheck=$2
dnsToUse=$3
		
lookup=$(nslookup $hostToCheck $dnsToUse)

count=$(grep '^Address:' <<< $lookup | grep -c $ipToCheck)
check=1

if [[ $ipToCheck == $dnsToUse ]]; then
	((check++))
fi

#echo $count $check

if [ $count -ge $check ]; then
	echo "Match!"
else
	echo "Doesn't Match!"
fi
