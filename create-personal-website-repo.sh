#!/usr/bin/env bash
# Creates the personal-website repo on GitHub with README, CI and Dependabot.
# Prereqs: git + GitHub CLI (https://cli.github.com), then run `gh auth login` once.
# Usage: run from inside the folder that holds your site (index.html), or an empty folder.
set -euo pipefail

REPO="personal-website"
OWNER="raafae-sj"

git init -b main 2>/dev/null || true
mkdir -p .github/workflows

cat > README.md <<'EOF'
# Raafae SJ | Personal Website

The central site for Raafae SJ and **Raafae Industries Group**: my personal brand, ventures, technical projects and ideas.

Live site: https://raafaeindustries.com

## What's on the site

- **About**: who I am and the journey so far
- **Ventures**: Two Wheels One Hustle, design and manufacturing, and others as they develop
- **Technology & Automation**: PC building, Proxmox, Linux, Docker, networking, self-hosting and n8n
- **Projects**: case studies with the tools used and what I learned
- **Contact**: email-based

## How it's built and hosted

- Static site (`index.html`), deployed on **Cloudflare** with `raafaeindustries.com` attached
- Changes go to `main`; GitHub Actions checks every push and pull request

## Homelab security: securing Proxmox with a domain

I run my own Proxmox homelab, and I secured it over **HTTPS using my own domain, `raafaeindustries.com`**, instead of connecting by raw IP address with a browser certificate warning.

<!-- TODO: add specifics only if you want them public; write only what you actually did. -->
- **What I did:** secured the Proxmox web interface with HTTPS on the `raafaeindustries.com` domain
- **Why:** encrypted, trusted access with no browser warnings
- **Certificate method / DNS setup:** `TODO` (e.g. which subdomain, how the certificate is issued and renewed)
- **What I learned:** `TODO`

> Security note: this repo never contains internal IP addresses, API tokens, credentials or anything that would help someone attack the setup.

## Repo layout

```
index.html              the site
.github/workflows/      automated checks
.github/dependabot.yml  keeps GitHub Actions up to date
```

## Contact

raafae21009@gmail.com | [LinkedIn](https://www.linkedin.com/in/raafae-saeed-jaan/) | [GitHub](https://github.com/raafae-sj)

## Licence

All rights reserved. Content, branding and design are mine; please ask before reusing.
EOF

cat > .gitignore <<'EOF'
.DS_Store
node_modules/
.env
.env.*
*.pem
*.key
.wrangler/
EOF

cat > .github/workflows/check.yml <<'EOF'
name: Check site
on:
  push:
    branches: [main]
  pull_request:
permissions:
  contents: read
jobs:
  validate:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - name: index.html exists
        run: test -f index.html
      - name: Validate HTML
        run: npx --yes html-validate index.html
        continue-on-error: true
      - name: Block accidental secrets
        run: |
          if grep -rEI "(api[_-]?key|secret|token|password)\s*[:=]" --include=*.html --include=*.js --include=*.json . ; then
            echo "Possible secret found"; exit 1
          fi
EOF

cat > .github/dependabot.yml <<'EOF'
version: 2
updates:
  - package-ecosystem: github-actions
    directory: /
    schedule:
      interval: weekly
EOF

[ -f index.html ] || echo "<!-- put your site here -->" > index.html

git add -A
git commit -m "Initial commit: personal website, README, CI"

gh repo create "$OWNER/$REPO" --public --source=. --remote=origin --push \
  --description "Personal website for Raafae SJ and Raafae Industries Group"
gh repo edit "$OWNER/$REPO" --homepage "https://raafaeindustries.com" \
  --add-topic personal-website --add-topic portfolio --add-topic proxmox --add-topic homelab --add-topic cloudflare

echo "Done: https://github.com/$OWNER/$REPO"
