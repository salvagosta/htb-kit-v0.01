#!/bin/bash
if [[ $# != 2 ]]; then
	echo "Insert only arguments: "name" and "IP" of the machine."
	exit 1
fi
if [[ $2 != ^[0-9]{1,3}.[0-9]{1,3}.[0-9]{1,3}.[0-9]{1,3}$ ]]; then
	echo "The IP address is not valid"
	exit 1
fi
