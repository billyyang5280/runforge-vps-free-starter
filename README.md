# RunForge VPS Free Starter

A free, open-source guide to installing **Docker** and serving your first web page on an **Ubuntu VPS**.

Learn the basics of **self-hosting** on a **Linux server** with copy-paste commands, a Docker install script, and an **Nginx** reverse proxy example. Built for **DevOps** beginners and **homelab** enthusiasts — no prior server experience required.

**Target OS:** Ubuntu 22.04 or 24.04 LTS

---

## What You'll Learn

- Install Docker Engine from the official repository on Ubuntu
- Run your first container on a Linux VPS
- Serve a simple web page with Nginx in Docker
- Configure a basic Nginx reverse proxy on the host
- Understand the foundation of self-hosting and homelab deployments

---

## Included

| File | Description |
|------|-------------|
| [Quick-Start.md](Quick-Start.md) | Step-by-step walkthrough with verification commands |
| [docker-install.sh](docker-install.sh) | Docker Engine installer for Ubuntu |
| [nginx-example.conf](nginx-example.conf) | Reverse proxy config for `localhost:8080` |
| `assets/` | RunForge logo and free starter thumbnail |

---

## Who This Is For

- Linux beginners taking their first steps on an Ubuntu VPS
- Developers deploying a side project for the first time
- Homelab enthusiasts exploring Docker and Nginx
- Self-hosters who want a small, working DevOps example before going further

---

## Quick Start

```bash
git clone https://github.com/billyyang5280/runforge-vps-free-starter.git
cd runforge-vps-free-starter
chmod +x docker-install.sh
```

Copy to your server (or clone directly on the VPS):

```bash
scp -r runforge-vps-free-starter/ user@your-server:~/
ssh user@your-server
cd ~/runforge-vps-free-starter
```

Follow [Quick-Start.md](Quick-Start.md).

---

## Looking For The Full Version?

This repository covers Docker installation and a basic deployment. The **RunForge VPS Starter Pack** is the complete production workflow:

- SSH hardening
- UFW firewall
- Fail2Ban
- Docker Compose
- Nginx reverse proxy (full guide)
- Automated backups
- Monitoring basics
- Troubleshooting reference
- Deployment checklists
- 12 detailed guides
- 6 automation scripts

**[RunForge VPS Starter Pack on Gumroad](https://ryzenlycan.gumroad.com/l/runforge-vps-starter-pack)**

---

## Requirements

- Ubuntu 22.04 or 24.04 VPS
- SSH access with a sudo user
- ~30 minutes

---

## Disclaimer

You are responsible for your own servers and security. This free starter is for learning. Test on a non-production VPS before running anything critical.

---

## Support

**Email:** [billyyang5280@gmail.com](mailto:billyyang5280@gmail.com)  
**GitHub:** https://github.com/billyyang5280  
**Response time:** 1–3 business days

---

## License

MIT License — see [LICENSE.md](LICENSE.md).

---

**RunForge** — Build on solid ground.
