# Security Policy

## Scope

This repository may contain source code, documentation, configuration templates, and references to project datasets. Because this repository is public, all committed content is visible to anyone. Never commit credentials or sensitive data, even temporarily.

## Reporting a vulnerability

Report suspected vulnerabilities privately to the repository owner or project mentor. Do not put vulnerability details in public issues or pull requests. Do not open a public issue containing exploit details, tokens, credentials, personal information, or sensitive infrastructure data.

## Contributor requirements

- Never commit API keys, passwords, tokens, private keys, `.env` files, or database dumps.
- Keep secrets in local environment variables or an approved secret manager.
- Use synthetic or anonymised examples in issues, tests, and documentation.
- Treat external datasets and services according to their access terms and licence.
- Revoke and rotate any credential that is accidentally exposed; deleting it in a later commit is not sufficient.
