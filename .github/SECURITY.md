# Security Policy

Thank you for helping keep the Repair Café Web App and its self-hosting community safe. Because local Repair Cafés store volunteer, fixer, and visitor contact information, we take security vulnerabilities seriously.

## Supported Versions

Only the latest release on the `master` branch actively receives security updates. If you are self-hosting an older version, please upgrade before reporting an issue.

| Version | Supported          |
| ------- | ------------------ |
| Latest (`master`) | :white_check_mark: |
| Older commits / forks | :x: |

## Reporting a Vulnerability

**Please do not report security vulnerabilities through public GitHub Issues, Discussions, or Pull Requests.**

Instead, please report them privately using one of the following methods:

### 1. GitHub Private Vulnerability Reporting (Preferred)
1. Go to the **Security** tab of this repository.
2. Click **Advisories** → **Report a vulnerability**.
3. Fill out the form with details about the issue and steps to reproduce it.

### 2. Email Contact (Alternative)
If you cannot use GitHub's advisory tool, email the maintainers directly at **[roy.vanegas@gmail.com]** with the subject line `[Security] Repair Café Web App`.

### What to include in your report
To help us triage and fix the issue quickly, please include:
- A clear description of the vulnerability and its potential impact (e.g., SQL injection, XSS, session hijacking, broken role-based access control).
- Step-by-step instructions or a proof-of-concept to reproduce the issue.
- Your environment details (PHP version, MySQL/MariaDB version, web server).

## What to Expect

- **Acknowledgment:** We aim to acknowledge receipt of your report within **3 – 5 business days**.
- **Updates & Fix:** Once verified, we will work on a patch privately and keep you updated on our progress.
- **Disclosure:** After a fix is released, we will publish a security advisory crediting you (unless you prefer to remain anonymous) so self-hosting Repair Café chapters know to update their installations.

## Security Best Practices for Self-Hosters

If you are deploying this web app for your local Repair Café:
- Always serve the application over **HTTPS**.
- Keep database credentials and session secrets outside your web root (never commit real `.env` or config files to Git).
- Use a dedicated MySQL database user with least-privilege permissions (`SELECT`, `INSERT`, `UPDATE`—and `DELETE` only where strictly required).
- Keep PHP, MySQL/MariaDB, and your OS packages up to date.
