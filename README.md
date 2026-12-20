<div align="center">

# ⚡ Cheatsheets: Zero Fluff, Just Shells & Payloads

![Cybersecurity](https://img.shields.io/badge/Focus-OffSec_%26_CTF-0d1117?style=for-the-badge&logo=kalilinux&logoColor=557C94)
![Status](https://img.shields.io/badge/Status-Locked_In-0d1117?style=for-the-badge&logo=hackthebox&logoColor=9FEF00)
![Maintainer](https://img.shields.io/badge/By-FK--NIAZIII-0d1117?style=for-the-badge&logo=github&logoColor=white)

*No 10-page theory essays. Just the exact commands, payloads, and shortcuts needed when you're mid-lab, mid-CTF, or watching a WAF sleep on the job.*

</div>

---

## 🕶️ The Arsenal

```text
Cheatsheets/
├── recon-and-networking/      # Nmap, ports, PCAPs & OSINT
├── web-and-sqli/              # Web exploits, CTF SQLi & custom lab payloads
├── system-and-access/         # Linux privesc, hash cracking & reverse shells
├── scripts/                   # Reusable lab & CTF helper scripts (web, recon, automation)
└── reference/                 # CTF tools & security glossary
```

---

## 🛰️ Recon & Networking
*Map the target before throwing packets at it.*

| Cheatsheet | What's Inside |
| :--- | :--- |
| 🔍 [Nmap Scanning](recon-and-networking/nmap-scanning.md) | Host discovery, stealth/FIN/Xmas scans, timing flags & NSE scripts |
| 🔌 [Ports & Protocols](recon-and-networking/ports-and-protocols.md) | Common ports, default services & what to poke first |
| 🦈 [Network Traffic Analysis](recon-and-networking/network-traffic-analysis.md) | Wireshark / `tshark` filters & catching sus traffic in PCAPs |
| 🌐 [OSINT & DNS Recon](recon-and-networking/osint-and-dns-recon.md) | DNS enum, WHOIS & passive recon tricks |

---

## 🕸️ Web & SQL Injection
*Making backends confess and databases fold.*

| Cheatsheet | What's Inside |
| :--- | :--- |
| 💥 [Web Exploitation](web-and-sqli/web-exploitation.md) | Common web vulns, enumeration & exploitation patterns |
| 💉 [SQL Injection (CTF)](web-and-sqli/sql-injection-ctf.md) | SQLite enum & blind `ORDER BY`/`CASE WHEN`, MySQL Union/Auth Bypass/Boolean/Time-Based, OOB exfil (MySQL, MSSQL, Oracle) |
| 🌶️ [SQLi Payloads Reference](web-and-sqli/sqli-payloads-reference.md) | Custom DVWA/PortSwigger payloads, MySQL `LIKE`/UNION, SQLite quick ref, OOB `LOAD_FILE`/`xp_cmdshell` & listener cheat tables |

---

## 🐚 System & Access
*Getting in, stabilizing the shell, and owning root.*

| Cheatsheet | What's Inside |
| :--- | :--- |
| 🐧 [Linux Privilege Escalation](system-and-access/linux-privesc.md) | SUID binaries, `sudo -l`, cron jobs & local enum checklists |
| 🔓 [Password Attacks](system-and-access/password-attacks.md) | Brute-forcing, hash cracking & wordlist workflows |
| 🐚 [Shells & Remote Access](system-and-access/shells-and-remote-access.md) | Reverse shells, TTY upgrades & remote access one-liners |

---

## 📚 Reference
*Quick lookups when your brain blanks mid-box.*

| Cheatsheet | What's Inside |
| :--- | :--- |
| 🧰 [CTF Tools Reference](reference/ctf-tools-reference.md) | Fast command reference for go-to CTF utilities |
| 📖 [Glossary & Misc Terms](reference/glossary-and-misc-terms.md) | Core infosec terms, acronyms & quick notes |

---

<div align="center">

*Built by **Muhammad Faizan Khan (FK-NIAZIII)** — 4th-semester Cybersecurity student @ Air University Islamabad.*  
*Also check out: [security-writeups](https://github.com/Faizan-Niazi/security-writeups) 💀*

</div>
