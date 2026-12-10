# Mentor playbook

## Before onboarding contributors

1. Confirm the person, task, and data / publication permissions.
2. Keep repository write access limited to trusted maintainers. Ordinary contributors should use public forks and pull requests; do not grant write access merely to enable contributions.
3. Confirm that the proposed code, datasets, maps, screenshots, and outputs are approved for public release.
4. Point the contributor to `CONTRIBUTING.md` and create / assign a scoped issue.

## Provision the personal branch

After reviewing the contributor's initial README-only proposal PR, create a branch named exactly after their GitHub username from the approved `main` commit. The script `scripts/New-ContributorBranch.ps1` performs this operation using GitHub CLI. Check that the branch does not already exist and that the username is correct before running it.

## Review and integration

- Initial proposal PRs target `main`, use the title prefix `[Initial Proposal]`, and contain only the implementation plan in `README.md`.
- Later contributor PRs target their personal branch, not `main`.
- Mentor promotion PRs can target `main` after review of completed work.
- Review technical correctness, data provenance, licences, CRS / units, reproducibility, security, and validation evidence.
- Keep branch protection enabled; do not bypass it for convenience.

## Access and public-content review

Periodically review collaborators, active branches, deploy keys, GitHub Actions permissions, repository secrets, and newly published content. Remove write access when project participation ends, following institutional policy. Public contributions are visible immediately after merge; check licences, data provenance, privacy, and sensitive infrastructure content during review.
