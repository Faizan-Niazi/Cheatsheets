# Security & CTF Cheatsheets

A structured collection of quick-reference cheatsheets for CTF challenges, penetration testing, and web exploitation labs.

## Repository Structure

```text
.
├── README.md
├── recon-and-networking/
│   ├── nmap-scanning.md
│   ├── ports-and-protocols.md
│   ├── network-traffic-analysis.md
│   └── osint-and-dns-recon.md
├── web-and-sqli/
│   ├── web-exploitation.md
│   ├── sql-injection-ctf.md
│   └── sqli-payloads-reference.md
├── system-and-access/
│   ├── linux-privesc.md
│   ├── password-attacks.md
│   └── shells-and-remote-access.md
└── reference/
    ├── ctf-tools-reference.md
    └── glossary-and-misc-terms.md
```

---

## Recon & Networking
- [Nmap Scanning](recon-and-networking/nmap-scanning.md) — Host discovery, port scan types, service/OS detection, and NSE scripts.
- [Ports & Protocols](recon-and-networking/ports-and-protocols.md) — Common ports, services, and protocol notes.
- [Network Traffic Analysis](recon-and-networking/network-traffic-analysis.md) — Packet capture inspection, Wireshark/tshark filters, and traffic analysis.
- [OSINT & DNS Recon](recon-and-networking/osint-and-dns-recon.md) — DNS enumeration, WHOIS, and open-source intelligence techniques.

## Web & SQL Injection
- [Web Exploitation](web-and-sqli/web-exploitation.md) — Common web vulnerabilities, enumeration, and exploitation techniques.
- [SQL Injection (CTF)](web-and-sqli/sql-injection-ctf.md) — SQLite, blind out-of-band (MSSQL/Oracle), and CTF SQLi payloads.
- [SQLi Payloads Reference](web-and-sqli/sqli-payloads-reference.md) — Custom DVWA/PortSwigger exploitation payloads and cross-DB SQLi syntax tables.

## System & Access
- [Linux Privilege Escalation](system-and-access/linux-privesc.md) — Enumeration, SUID/sudo checks, cron jobs, and privesc vectors.
- [Password Attacks](system-and-access/password-attacks.md) — Brute-forcing, hash cracking, and wordlist techniques.
- [Shells & Remote Access](system-and-access/shells-and-remote-access.md) — Reverse shells, shell stabilization, and remote access methods.

## Reference
- [CTF Tools Reference](reference/ctf-tools-reference.md) — Quick reference for common CTF utilities and commands.
- [Glossary & Misc Terms](reference/glossary-and-misc-terms.md) — Key security terminology and miscellaneous notes.
