# Scripts

A dedicated directory for reusable lab and CTF helper scripts, kept separate from the theory-based cheatsheets.

## Structure

```text
scripts/
├── web/          # Web testing & HTTP helpers
├── recon/        # Reconnaissance & enumeration helpers
└── automation/   # General workflow automation helpers
```

## Guidelines

- **Avoid duplication:** If two scripts share the same logic, consolidate them into one configurable script.
- **Keep it readable:** Prefer simple, well-commented Bash with minimal dependencies.
- **Make parameters configurable:** Pass targets, headers, and options as arguments or environment variables instead of hardcoding them.
- **Authorized use only:** Only run scripts against environments you own or have explicit permission to test (such as TryHackMe rooms or local intentionally vulnerable labs).

## Inventory

| Script | Category | Purpose | Dependencies |
| :--- | :--- | :--- | :--- |
| `web/http-check.sh` | `web` | Reusable HTTP request & status checker with `getopts`, validation, timeout, and `curl` error handling | `bash`, `curl` |
| `web/test-http-check.sh` | `web` | Local mock HTTP server test suite for `http-check.sh` | `bash`, `curl`, `python3` |
