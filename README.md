# TinyProxy Docker

A dockerized version of TinyProxy, a lightweight HTTP/HTTPS proxy daemon.

## Features

- Lightweight Alpine Linux base image
- Configurable via `tinyproxy.conf`
- Health checks included
- Auto-restart on failure
- Network isolation

## Quick Start

### Initial Setup

**First time setup:** Copy the example configuration file and .env to create your production config:

```bash
cp tinyproxy.example.conf tinyproxy.conf
cp example.env .env
```

Then edit `tinyproxy.conf` or `.env` to customize it for your needs. This file is not tracked in git (see `.gitignore`).

### Using Docker Compose (Recommended)

1. **Start the proxy:**
   ```bash
   docker compose up -d
   ```

2. **Check status:**
   ```bash
   docker compose ps
   ```

3. **View logs:**
   ```bash
   docker compose logs -f tinyproxy
   ```

4. **Stop the proxy:**
   ```bash
   docker compose down
   ```

### Using Docker directly

1. **Copy the example config (if not already done):**
   ```bash
   cp tinyproxy.example.conf tinyproxy.conf
   ```

2. **Build the image:**
   ```bash
   docker build -t tinyproxy .
   ```

3. **Run the container:**
   ```bash
   docker run -d \
     --name tinyproxy \
     -p 8888:8888 \
     -v $(pwd)/tinyproxy.conf:/etc/tinyproxy/tinyproxy.conf:ro \
     tinyproxy
   ```

## Configuration

The project includes `tinyproxy.example.conf` as a template. On first setup, copy it to `tinyproxy.conf`:

```bash
cp tinyproxy.example.conf tinyproxy.conf
```

Then edit `tinyproxy.conf` to customize the proxy behavior. Key settings:

- **Port**: Default is 8888 (change in both config and docker-compose.yml if needed)
- **Allow**: Controls which IPs can use the proxy (default: 0.0.0.0/0 - all)
- **Upstream**: Configure upstream proxy if needed
- **Filter**: Enable URL filtering if needed
- **BasicAuth**: Add authentication if needed

After changing the configuration:

```bash
docker compose restart tinyproxy
```

## Usage

### Set HTTP proxy environment variable:

```bash
export http_proxy=http://localhost:8888
export https_proxy=http://localhost:8888
```

### Use with curl:

```bash
curl -x http://localhost:8888 https://example.com
```

### Use with wget:

```bash
wget -e use_proxy=yes -e http_proxy=http://localhost:8888 https://example.com
```

### Use in applications:

Many applications respect the `http_proxy` and `https_proxy` environment variables.

## Security Notes

⚠️ **Important**: The default configuration allows connections from any IP (`Allow 0.0.0.0/0`). 

For production use:
1. Restrict the `Allow` directive to specific IPs or networks
2. Consider enabling BasicAuth
3. Use Docker networks to isolate the proxy
4. Consider using TLS termination in front of the proxy

## Troubleshooting

### Check if the proxy is running:

```bash
docker compose ps
```

### View logs:

```bash
docker compose logs tinyproxy
```

### Test the proxy:

```bash
curl -x http://localhost:8888 https://httpbin.org/ip
```

### Check configuration:

```bash
docker compose exec tinyproxy cat /etc/tinyproxy/tinyproxy.conf
```

## Port Customization

To use a different port:

1. Edit `.env` and change the `PROXY_PORT` variable
2. Edit `docker-compose.yml` and change the port mapping (e.g., `"3128:8888"`)

## License

This project uses TinyProxy, which is licensed under the GPL v2.
