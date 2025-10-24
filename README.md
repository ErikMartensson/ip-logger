# IP Logger

A simple Docker container that logs your public IP address at configurable intervals.

> **Note:** This project uses the free public IP address API from [ipify.org](https://www.ipify.org/) to detect your external IP address. The service is provided by ipify and is not affiliated with this project.

## Ultra-Lightweight Design

This Docker image is highly optimized for minimal size:
- **Image size**: Only 2.03MB (84% smaller than typical Alpine-based images)
- **Base**: Built from scratch with minimal busybox binary

## Automated Builds

Docker images are automatically built and published to GitHub Container Registry via GitHub Actions:
- **Trigger**: Every push to `main` branch and on version tags
- **Registry**: `ghcr.io/erikmartensson/ip-logger`
- **Tags**: `latest` for main branch, semantic versioning for releases

## Usage

### Using Pre-built Images

Pre-built images are automatically published to GitHub Container Registry on every commit to main:

```bash
# Pull and run with default 1-hour interval
docker run ghcr.io/erikmartensson/ip-logger:latest

# Run with custom interval (e.g., 30 minutes = 1800 seconds)
docker run -e SLEEP_INTERVAL=1800 ghcr.io/erikmartensson/ip-logger:latest

# Run with 5-minute interval
docker run -e SLEEP_INTERVAL=300 ghcr.io/erikmartensson/ip-logger:latest

# Run in detached mode with a name
docker run -d --name ip-logger -e SLEEP_INTERVAL=3600 ghcr.io/erikmartensson/ip-logger:latest

# View logs
docker logs -f ip-logger
```

### Building Locally

If you prefer to build the image yourself:

```bash
# Build the image
docker build -t ip-logger .

# Run with default 1-hour interval
docker run ip-logger

# Run with custom interval
docker run -e SLEEP_INTERVAL=1800 ip-logger
```

## Configuration

- `SLEEP_INTERVAL`: Time in seconds between IP checks (default: 3600 = 1 hour)

## Output Format
```
2025-09-28T15:00:00Z 203.0.113.1
2025-09-28T16:00:00Z 203.0.113.1
```

Each line contains an ISO 8601 UTC timestamp followed by the detected public IP address.
