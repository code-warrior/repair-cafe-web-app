# Contributing to Repair Café Web App

Thank you for helping build tools for the Repair Café community! Whether you are fixing a bug, improving accessibility for event attendees, or adding features for fixers and organizers, we welcome your pull requests.

## License & Developer Certificate of Origin (DCO)

This project is licensed under the **GNU Affero General Public License v3.0 (AGPL-3.0)** — see the [LICENSE](LICENSE) file for details. By submitting a contribution, you agree that your work will be licensed under the same AGPL-3.0 terms.

### Sign-Off Requirement (DCO)

To keep contributing straightforward without Contributor License Agreements (CLAs), we use the [Developer Certificate of Origin (DCO)](https://developercertificate.org).

Every commit in a pull request **must** include a `Signed-off-by` line with your name and email address:

```text
Signed-off-by: Jane Doe <jane.doe@example.com>
```

#### How to sign off your commits

1. Configure your Git identity (if you haven't already):
   ```bash
   git config user.name "Your Name"
   git config user.email "you@example.com"
   ```

2. Use the `-s` flag on every commit:
   ```bash
   git commit -s -m "Add repair queue status filter"
   ```

#### Forgot to sign off?

If the DCO check fails on your pull request, amend your commit(s) and force-push:

```bash
# Amend the latest commit:
git commit --amend -s --no-edit
git push --force-with-lease

# Or sign off the last N commits (e.g., last 3):
git rebase HEAD~3 --signoff
git push --force-with-lease
```

## Local Development Setup

### Prerequisites
- **PHP** (8.1+)
- **MySQL** (8.0+) or MariaDB
- **Node.js & npm** (for compiling SCSS/JS assets with Gulp)

### Getting Started

1. **Fork and clone the repository:**
   ```bash
   git clone https://github.com
   cd repair-cafe-web-app
   ```

2. **Install frontend dependencies and build assets:**
   ```bash
   npm install
   npx gulp
   ```

3. **Set up the database:**
   - Create a local MySQL database (e.g., `repair_cafe`).
   - Import the schema and seed data from `/database/` (adjust path if needed).
   - Copy the sample environment/config file and add your local database credentials.

4. **Start the local development server:**
   ```bash
   npx gulp serve
   ```
   *(Or run PHP's built-in server pointing to your public directory and router script.)*

## How to Submit a Pull Request

1. Create a descriptive branch from `main`:
   ```bash
   git checkout -b feat/item-check-in-form
   ```
2. Keep changes focused on a single feature or bug fix.
3. Test your changes across roles (e.g., volunteer, fixer, workshop presenter, leader) and verify there are no PHP notices or SQL errors.
4. Ensure any compiled asset changes follow the project's Gulp build pipeline (do not manually edit compiled files if they are git-ignored or generated via manifest).
5. Commit with sign-off (`git commit -s`) and open a Pull Request against `main`.

## Reporting Bugs & Suggesting Features

- **Bugs:** Open an issue with steps to reproduce, expected behavior, actual behavior, and your PHP/MySQL versions.
- **Features:** Open an issue describing the Repair Café workflow problem you're solving before starting large changes so we can align on design and database schema updates.

## Code of Conduct

Repair Cafés are built on community, patience, and mutual aid. Please bring that same spirit to all issues, discussions, and code reviews.
