#!/bin/bash
if [[ $# != 2 ]]; then
	echo "Insert TWO arguments: 'name' and 'IP' of the machine."
	exit 1
fi
if ! [[ $2 =~ ^[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}$ ]]; then
	echo "The IP address is not valid"
	exit 1
fi
     
machinename=$1
ipadd=$2
 
if ! [[ -e ~/htb-machines/"$machinename" ]]; then
	mkdir -p ~/htb-machines/"$machinename"
        mkdir ~/htb-machines/"$machinename"/nmap
        mkdir ~/htb-machines/"$machinename"/loot
        mkdir ~/htb-machines/"$machinename"/exploit
        touch ~/htb-machines/"$machinename"/note.md
	echo " $machinename $ipadd " >> ~/htb-machines/"$machinename"/note.md
	echo " $machinename $ipadd" >> ~/htb-machines/note.md
	cp ~/htb-machines/"$machinename"/note.md ~/htb-machines/note.md
	echo " $ipadd $machinename " >> /etc/hosts
	printf "CREATED: \n~/htb-machines/%s \n~/htb-machines/%s/nmap \n~/htb-machines/%s/loot \n~/htb-machines/%s/exploit \n~/htb-machines/%s/note.md \n /htb-machines/%s/note.md \n NEW BOX MADE... \n ...added IP to /etc/hosts! \n" "$machinename" "$machinename" "$machinename" "$machinename" "$machinename" "$machinename"
else
	echo "This machine already exists! Exiting without saving..."
	exit 1
fi

