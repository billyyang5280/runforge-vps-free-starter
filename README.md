# RunForge VPS Free Starter

A free, open-source guide to installing **Docker** and serving your first web page on an **Ubuntu VPS**.

Learn the basics of **self-hosting** on a **Linux server** with copy-paste commands, a Docker install script, and an **Nginx** reverse proxy example. Built for **DevOps** beginners and **homelab** enthusiasts — no prior server experience required.

**Target OS:** Ubuntu 22.04 or 24.04 LTS

---

## Live Test Screenshots

These screenshots show the VPS setup running on a real Ubuntu server, including Docker installation, firewall hardening, Fail2Ban protection, and Nginx reverse proxy testing.

## Docker Engine Installed and Verified

![Docker Engine Installed and Verified](screenshots/02-docker-install-success.png)

Docker has been successfully installed and verified on a fresh Ubuntu VPS.

## UFW Firewall Locked Down

![UFW Firewall Locked Down](screenshots/03-ufw-status.png)

UFW is configured to allow only the required ports while blocking unnecessary access.

## Fail2Ban Protecting SSH

![Fail2Ban Protecting SSH](screenshots/04-fail2ban-status.png)

Fail2Ban is active and monitoring SSH login attempts to help reduce brute-force risk.

## Nginx Reverse Proxy Working

![Nginx Reverse Proxy Working](screenshots/06-nginx-reverse-proxy-working.png)

Nginx is successfully routing traffic through a reverse proxy to the deployed app.

---

## What You'll Learn

- VPS provisioning basics
- SSH hardening
- UFW firewall setup
- Fail2Ban protection
- Docker installation
- Docker Compose deployment
- Nginx reverse proxy configuration
- Basic production server security

---

## Included

| File | Description |
|------|-------------|
| [Quick-Start.md](Quick-Start.md) | Step-by-step walkthrough with verification commands |
| [docker-install.sh](docker-install.sh) | Docker Engine installer for Ubuntu |
| [nginx-example.conf](nginx-example.conf) | Reverse proxy config for `localhost:8080` |
| `screenshots/` | Live test screenshots from a real Ubuntu VPS |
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

## Requirements

- Ubuntu 22.04 or 24.04 VPS
- SSH access with a sudo user
- ~30 minutes

---

## Disclaimer

You are responsible for your own servers and security. This free starter is for learning. Test on a non-production VPS before running anything critical.

---

## Need the Complete Version?

This free repository demonstrates the basics.

The complete **RunForge VPS Starter Pack** includes:

- Step-by-step deployment guides
- Production-ready documentation
- Security hardening walkthroughs
- Nginx reverse proxy setup
- Docker deployment workflows
- Troubleshooting guides
- Future updates

**Get the full package:**  
https://ryzenlycan.gumroad.com/l/runforge-vps-starter-pack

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
