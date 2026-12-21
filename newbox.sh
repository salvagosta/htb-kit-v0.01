#!/bin/bash
if [[ $# != 2 ]]; then
	echo "Insert TWO arguments: "name" and "IP" of the machine."
	exit 1
fi
if ! [[ $2 =~ ^[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}$ ]]; then
	echo "The IP address is not valid"
	exit 1
fi
     
machinename=$1
ipadd=$2
 
if ! [[ -e ~/htb-machines/"$machinename" ]]; then
        mkdir ~/htb-machines/
	mkdir ~/htb-machines/"$machinename"
        mkdir ~/htb-machines/"$machinename"/nmap
        mkdir ~/htb-machines/"$machinename"/loot
        mkdir ~/htb-machines/"$machinename"/exploit
        touch ~/htb-machines/"$machinename"/note.md
	echo " $machinename $ipadd " >> ~/htb-machines/"$machinename"/note.md
	cp ~/htb-machines/"$machinename"/note.md ~/htb-machines/note.md
	echo " $ipadd $machinename " >> /etc/hosts
	echo "CREATED: ~/htb/$name \n ~/htb/$name/nmap \n ~/htb/
	$name/loot \n ~/htb/$name/exploit \n ~/htb/$name/note.md \n NEW BOX MADE and added IP to /etc/hosts !"
else
	echo "This machine already exists! Exiting without saving..."
	exit 1
fi

