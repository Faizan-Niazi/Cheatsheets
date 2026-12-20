# Linux Privilege Escalation — Complete Checklist

Authorized labs (HTB, TryHackMe, etc.) ke liye standard enumeration workflow. Har machine par isi order mein checks karne hain, aur har output ko classify karna hai: **normal**, **suspicious**, ya **exploitable**.

**Enumeration workflow:** `www-data → root`

---

## 0. Initial System Enumeration

Sabse pehle machine aur current user ko identify karo.

```bash
whoami
id
hostname
uname -a
cat /etc/os-release
pwd
env
history
```

**Check karna hai:**
- Current user aur groups.
- Linux distribution/version.
- Kernel version.
- Current working directory.
- Environment variables (passwords, API keys, unusual `PATH`) aur bash history.

---

## 1. Sudo Permissions

```bash
sudo -l
```

**Look for:**
- `NOPASSWD`
- `(ALL) ALL`
- Specific commands executable as root.
- `env_keep+=LD_PRELOAD` ya `env_keep+=LD_LIBRARY_PATH` (library hijack possible).
- Unusual environment permissions.

> **Priority:** Very high. Pickle Rick machine par yehi escalation vector mila tha.

---

## 2. SUID Binaries

```bash
find / -type f -perm -4000 2>/dev/null
```

Filter normal Snap paths:

```bash
find / -type f -perm -4000 2>/dev/null | grep -v '/snap/'
```

**Check:**
- Unusual SUID binaries.
- Custom binaries.
- Known vulnerable versions.
- GTFOBins compatibility.

SUID means executable runs with the file owner's effective UID.

- **Reference:** GTFOBins

---

## 3. Linux Capabilities

```bash
getcap -r / 2>/dev/null
```

**Look for dangerous capabilities, especially:**
- `cap_setuid`
- `cap_dac_override`
- `cap_dac_read_search`
- `cap_sys_admin`

Normal `cap_net_raw` on `ping` is generally not an immediate privilege-escalation finding.

---

## 4. Writable Files and Directories

Files:

```bash
find / -writable -type f 2>/dev/null
```

Directories:

```bash
find / -writable -type d 2>/dev/null
```

Check important locations:

```bash
ls -la /etc/passwd /etc/shadow
ls -la /etc
ls -la /var/www
ls -la /opt
ls -la /tmp
ls -la /home
```

**Look for:**
- Writable `/etc/passwd` ya readable `/etc/shadow`.
- Root-owned scripts writable by your user.
- Writable cron scripts ya systemd `.service` files.
- Writable configuration files.
- Custom application files.
- `PATH` hijacking (agar koi SUID/cron script bina full path ke command call karti ho).

> **Note:** `/proc` and `/sys` may produce writable results that aren't useful for escalation.

---

## 5. Cron Jobs and Scheduled Tasks

System cron:

```bash
cat /etc/crontab
ls -la /etc/cron.d/
ls -la /etc/cron.hourly/
ls -la /etc/cron.daily/
```

User cron / Systemd timers:

```bash
crontab -l
systemctl list-timers --all
```

Check running scheduled processes:

```bash
ps aux
```

Look for root-executed scripts (especially in writable directories) aur wildcard injection (`tar *`, `rsync *`).

---

## 6. Processes and Services

```bash
ps aux
```

More detailed:

```bash
ps -ef
```

Check listening services:

```bash
ss -tulpn
```

**Look for:**
- Custom root services.
- Unexpected processes.
- Locally accessible services.
- Misconfigured service permissions.

---

## 7. Users and Groups

```bash
cat /etc/passwd
cat /etc/group
id
```

Check home directories:

```bash
ls -la /home
```

**Look for:**
- Interesting users.
- Privileged groups (`docker`, `lxd`, `disk`, `adm`).
- Unexpected group memberships.
- Accessible user files.
- SSH keys and application credentials.

---

## 8. SSH Keys and Credentials

Check accessible SSH directories:

```bash
find /home -name ".ssh" -type d 2>/dev/null
```

Check for potentially exposed configuration and credential files:

```bash
find /var/www /opt /home -type f \( -name "*.conf" -o -name "*.env" -o -name "*.bak" -o -name "*.php" \) 2>/dev/null
```

**Inspect files you have permission to read for:**
- Database passwords.
- Application credentials.
- SSH private keys.
- Hardcoded secrets.

---

## 9. Kernel Vulnerabilities

Identify kernel:

```bash
uname -r
```

Identify OS:

```bash
cat /etc/os-release
```

Compare versions against known security advisories.

> **Important:** An old kernel does not automatically mean it is exploitable. Check the exact kernel build, distribution patches and exploit prerequisites.

---

## 10. Network and Internal Services

```bash
ip a
ip route
ss -tulpn
cat /etc/exports
```

**Check:**
- Localhost-only services.
- Internal network interfaces.
- Unusual listening ports.
- Service configuration and permissions.
- NFS shares (`no_root_squash`).

---

## 11. Installed Software and Versions

```bash
dpkg -l
```

Check specific software versions:

```bash
sudo -V
apache2 -v
php -v
```

Look for outdated or misconfigured software, then verify whether a vulnerability actually applies.

---

## Recommended Execution Order

1. **Basic enumeration** — `whoami`, `id`, `uname -a`, `/etc/os-release`
2. **Sudo permissions** — `sudo -l`
3. **SUID binaries** — `find / -perm -4000 -type f`
4. **Capabilities** — `getcap -r /`
5. **Writable files and directories** — `find / -writable`
6. **Cron jobs** — `/etc/crontab`, `/etc/cron.d/`
7. **Processes and services** — `ps aux`, `ss -tulpn`
8. **Users and groups** — `/etc/passwd`, `/etc/group`, `/home`
9. **Credentials and SSH** — Application configs, `.env`, `.ssh`
10. **Kernel and software versions** — Check applicable vulnerabilities.

---

## 12. Automated Enumeration Tools

Manual checks ke baad ye tools use kar sakte ho:

| Tool | Purpose |
| :--- | :--- |
| **LinPEAS** | Linux privilege escalation enumeration |
| **Linux Smart Enumeration (lse)** | Linux security checks |
| **Linux Exploit Suggester** | Potential kernel vulnerabilities |
| **pspy** | Observe processes without root |

**Useful references:**
- PEASS-ng / LinPEAS
- Linux Exploit Suggester

---

## Case Study: Pickle Rick Machine — Completed Checks

| Check | Result |
| :--- | :--- |
| **SUID** | No obvious unusual binary |
| **Capabilities** | Mostly normal network capabilities |
| **Writable files** | Initial results mostly `/proc` |
| **Cron** | No suspicious job identified |
| **Sudo** | `NOPASSWD: ALL` |
| **Root access** | Available through `sudo -i` |

> **Important lesson:** Har machine par sab techniques exploit nahi hoti. Hum enumerate karte hain, findings verify karte hain, phir relevant path choose karte hain. Is machine par `sudo -l` ne direct root access expose kar diya, isliye baaki checks ki zaroorat nahi thi.
