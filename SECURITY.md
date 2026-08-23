# Security Policy

## Project status

This repository is a legacy third-party fork and is not presented as actively
maintained. It may handle Notion integration secrets, user content, uploaded
files, and credentials for external AI services.

## Reporting a vulnerability

Do not disclose vulnerabilities or credentials in a public issue. Use GitHub's
private security advisory feature for this repository when available, or contact
the repository owner privately through their GitHub profile.

Include the affected commit, component, reproduction steps, impact, and
mitigation if known. Use synthetic test data only.

## Safe deployment

Use a dedicated least-privilege Notion integration, keep secrets in ignored
environment files or a secret manager, restrict the server to trusted networks,
and review logs and uploaded-file retention. Rotate any credential that may have
been committed, logged, or shared. Review the original upstream project
separately for maintained releases and security guidance.
