# Raafae SJ | Personal Website

**Building ideas into real-world ventures.**

The central site for Raafae SJ and **Raafae Industries Group**: my personal brand, ventures, technical projects and ideas.

Live site: https://raafaeindustries.com

## What's on the site

- **About**: who I am and the journey so far
- **Ventures**: Two Wheels One Hustle, design and manufacturing, and others as they develop
- **Technology & Automation**: PC building, Proxmox, Linux, Docker, networking, self-hosting and n8n
- **Projects**: case studies with the tools used and what I learned
- **Contact**: email-based

## How it's built and hosted

- Static site (`index.html`), deployed on **Cloudflare Workers** by uploading `index.html` as a new deployment
- The live site is the source of truth; `index.html` here is kept in step with it
- Changes go to `main`; GitHub Actions checks every push and pull request

## Homelab security: securing Proxmox with a domain

I run my own Proxmox homelab, and I secured it over **HTTPS using my own domain, `raafaeindustries.com`**, instead of connecting by raw IP address with a browser certificate warning.

<!-- TODO: add specifics only if you want them public; write only what you actually did. -->
- **What I did:** secured the Proxmox web interface with HTTPS on the `raafaeindustries.com` domain
- **Why:** encrypted, trusted access with no browser warnings
- **Certificate method:** Let's Encrypt, issued with the Cloudflare DNS-01 challenge. Setup notes are in [homelab-infrastructure](https://github.com/raafae-sj/homelab-infrastructure).
- **What I learned:** open Proxmox by the hostname that matches the certificate, not its IP, or the browser warns. DNS-01 validation uses temporary TXT records in Cloudflare, and Let's Encrypt staging is the safe way to test repeatedly.

> Security note: this repo never contains internal IP addresses, API tokens, credentials or anything that would help someone attack the setup.

## Repo layout

```
index.html              the site
archive/                old site versions
.github/workflows/      automated checks
.github/dependabot.yml  keeps GitHub Actions up to date
```

## Contact

raafae@raafaeindustries.com | [LinkedIn](https://www.linkedin.com/in/raafae-sj/) | [GitHub](https://github.com/raafae-sj)

## Licence

All rights reserved. Content, branding and design are mine.
