#!/bin/bash

while read line; do
	
	read localip name <<< $line
	
	#echo $line
	
	if [[ -z $line ]]; then
		break
	fi
		
	lookup=$(nslookup $name)
	grep $localip <<< $lookup > /dev/null
	
	check=$?
	
	if [[ $check -ne 0 ]]; then
		echo "Bogus ip for $name in /etc/hosts"
	fi
	
done < /etc/hosts
