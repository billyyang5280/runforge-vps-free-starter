# Quick Start

Get Docker running and serve a web page from an Nginx container on Ubuntu.

**Time estimate:** ~30 minutes  
**Target OS:** Ubuntu 22.04 or 24.04  
**Prerequisite:** SSH access with a sudo user

---

## Step 1: Connect and Update Ubuntu

```bash
ssh youruser@YOUR_SERVER_IP
```

Update packages:

```bash
sudo apt update && sudo apt upgrade -y
```

### Verification

```bash
lsb_release -a
```

Expected: `Ubuntu 22.04` or `Ubuntu 24.04`

---

## Step 2: Get This Repository on Your Server

**Option A — Clone on the VPS:**

```bash
git clone https://github.com/billyyang5280/runforge-vps-free-starter.git
cd runforge-vps-free-starter
```

**Option B — Copy from your local machine:**

```bash
# From your local machine
scp -r runforge-vps-free-starter/ youruser@YOUR_SERVER_IP:~/
```

```bash
# On the server
cd ~/runforge-vps-free-starter
```

### Verification

```bash
ls
```

Expected: `README.md` `Quick-Start.md` `docker-install.sh` `nginx-example.conf`

---

## Step 3: Install Docker

Make the script executable:

```bash
chmod +x docker-install.sh
```

Review the script (recommended):

```bash
less docker-install.sh
```

Run as root:

```bash
sudo ./docker-install.sh
```

Add your user to the `docker` group:

```bash
sudo usermod -aG docker $USER
```

Log out and back in so group membership applies:

```bash
exit
ssh youruser@YOUR_SERVER_IP
cd ~/runforge-vps-free-starter
```

### Verification

```bash
docker --version
docker compose version
docker run --rm hello-world
```

Expected: version strings and `Hello from Docker!`

```bash
sudo systemctl is-active docker
```

Expected: `active`

---

## Step 4: Run an Nginx Container

Create a simple HTML page:

```bash
mkdir -p ~/free-demo/html
cat > ~/free-demo/html/index.html << 'EOF'
<!DOCTYPE html>
<html>
<head><title>RunForge Free Starter</title></head>
<body>
  <h1>It works!</h1>
  <p>Nginx container on port 8080.</p>
</body>
</html>
EOF
```

Start Nginx in a container, mapping port 8080 on the host to port 80 in the container:

```bash
docker run -d \
  --name runforge-web \
  -p 8080:80 \
  -v ~/free-demo/html:/usr/share/nginx/html:ro \
  nginx:alpine
```

### Verification

```bash
docker ps
```

Expected: `runforge-web` status `Up`, ports `0.0.0.0:8080->80/tcp`

```bash
curl -s http://localhost:8080 | head -5
```

Expected: HTML containing `It works!`

---

## Step 5: Access via Browser

On your local machine, open:

```
http://YOUR_SERVER_IP:8080
```

Replace `YOUR_SERVER_IP` with your VPS public IP.

### Verification

- Browser shows your HTML page
- Page title or heading reads "It works!"

> **Note:** Port 8080 must be reachable. Some providers block non-standard ports until you open them in a firewall. If the page does not load externally but `curl localhost:8080` works on the server, check your provider's firewall or complete the reverse proxy step below to use port 80.

---

## Step 6: View Logs

```bash
docker logs runforge-web
```

Follow logs in real time:

```bash
docker logs -f runforge-web
```

Press `Ctrl+C` to stop following (the container keeps running).

### Verification

Expected: Nginx access or startup lines with no critical errors.

---

## Step 7: Stop the Container

```bash
docker stop runforge-web
```

### Verification

```bash
docker ps
```

Expected: `runforge-web` no longer listed as running.

```bash
docker ps -a
```

Expected: `runforge-web` status `Exited`

```bash
curl -s http://localhost:8080 || echo "Connection refused (expected)"
```

---

## Step 8: Remove the Container

```bash
docker rm runforge-web
```

### Verification

```bash
docker ps -a
```

Expected: `runforge-web` no longer appears.

---

## Optional: Nginx Reverse Proxy on Port 80

This routes public HTTP traffic on port 80 to your container on port 8080 — the same pattern used in production setups.

Start the container again:

```bash
docker run -d \
  --name runforge-web \
  -p 8080:80 \
  -v ~/free-demo/html:/usr/share/nginx/html:ro \
  nginx:alpine
```

Install Nginx on the host:

```bash
sudo apt install -y nginx
```

Copy and enable the example config:

```bash
sudo cp ~/runforge-vps-free-starter/nginx-example.conf \
  /etc/nginx/sites-available/runforge-free
sudo ln -sf /etc/nginx/sites-available/runforge-free /etc/nginx/sites-enabled/
sudo rm -f /etc/nginx/sites-enabled/default
sudo nginx -t
sudo systemctl reload nginx
```

### Verification

```bash
curl -s http://localhost | head -5
```

From your local machine:

```
http://YOUR_SERVER_IP
```

Expected: same HTML as port 8080, now served through Nginx on port 80.

---

## Troubleshooting

| Problem | Fix |
|---------|-----|
| `permission denied` on `docker` | Re-login after `usermod -aG docker` |
| `Cannot connect to the Docker daemon` | `sudo systemctl start docker` |
| `curl localhost:8080` fails | `docker ps` — ensure container is running |
| Browser cannot reach port 8080 | Try reverse proxy on port 80 (optional section) |
| `502 Bad Gateway` on port 80 | Container not running on 8080: `docker ps` |
| Port already in use | `sudo ss -tlnp \| grep 8080` |

---

## What's Next?

This guide covers Docker basics and a simple deployment. For SSH hardening, firewall setup, Fail2Ban, backups, monitoring, and the full 12-guide workflow, see the **RunForge VPS Starter Pack** linked in [README.md](README.md).

---

**RunForge** — Build on solid ground.
