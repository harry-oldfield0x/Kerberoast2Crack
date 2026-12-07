# Keberoast2crack

A bash script that automates the full Kerberoasting workflow: enumerate SPN accounts, request their TGS hashes and crack them — all in one command instead of doing each step by hand.

## Requirements

- `impacket` (`impacket-GetUserSPNs`)
- `hashcat`
- A wordlist (defaults to `/usr/share/wordlists/rockyou.txt`)

## Usage

```bash
./Kerberoast2crack.sh -d <domain> -u <username> -p <password> -i <dc-ip>
```

## With custom wordlist

```bash
./Kerberoast2crack.sh -d <domain> -u <username> -p <password> -i <dc-ip> -w </path/to/wordlist>

```

**Example:**

```bash
./Kerberoast2crack.sh -d corp.local -u svc_sql -p SqlPassword123! -i 10.10.155.26
```

## Output

- `kerberoast_<timestamp>.txt` — raw hashcat-formatted hashes


## Disclaimer 
For use against systems you own or are authorized to test, not for unauthorized use.

Still in testing phase