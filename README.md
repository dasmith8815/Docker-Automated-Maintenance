# Docker Automated Maintenance

![Bash](https://img.shields.io/badge/Shell-Bash-green)
![Docker](https://img.shields.io/badge/Docker-Automation-blue)
![Linux](https://img.shields.io/badge/Platform-Linux-orange)
![RHEL](https://img.shields.io/badge/Tested-RHEL%209-red)

A lightweight Bash script designed to automate Docker
maintenance, reclaim disk space, and prevent unused
images and build cache from accumulating on Linux servers.

## Features

- Automated cleanup of unused Docker images
- Configurable retention period (default: 30 days)
- Removal of unused Docker build cache
- Pre- and post-cleanup storage reporting
- Docker daemon availability checks
- Error handling and timestamped logging
- Preserves existing containers and persistent volumes
- Supports scheduled execution using cron

## Requirements

- Linux operating system
- Docker Engine
- Bash
- Cron
- Appropriate Docker permissions

## Installation

Copy the script to your system:

```bash
sudo cp docker-cleanup.sh /usr/local/sbin/
sudo chmod +x /usr/local/sbin/docker-cleanup.sh
```

## Manual Execution

```bash
sudo /usr/local/sbin/docker-cleanup.sh
```

## Automated Execution

Edit the root crontab:

```bash
sudo crontab -e
```

Add the following entry to schedule maintenance every
Sunday at 3:00 AM:

```cron
0 3 * * 0 /usr/local/sbin/docker-cleanup.sh >> /var/log/docker-cleanup.log 2>&1
```

Enable the cron service on RHEL:

```bash
sudo systemctl enable --now crond
```

## Custom Retention

Override the default 30-day retention period:

```bash
sudo RETENTION_DAYS=60 /usr/local/sbin/docker-cleanup.sh
```

## Monitoring and Logging

View maintenance logs:

```bash
sudo tail -50 /var/log/docker-cleanup.log
```

Review Docker storage utilization:

```bash
docker system df
```

## Safety

| Resource | Cleanup Behavior |
|----------|------------------|
| Running containers | Preserved |
| Stopped containers | Preserved |
| Persistent volumes | Preserved |
| Docker networks | Preserved |
| Images used by containers | Preserved |
| Unused images older than retention | Removed |
| Eligible unused build cache | Removed |

> **Note:** Unused images retained for rollback purposes
> may be removed if they meet the age threshold.

## Tested Environment

The original maintenance script was tested on:

- Red Hat Enterprise Linux 9
- Docker Engine
- 10 active Docker containers

## Test Results

| Metric | Before | After |
|--------|--------|-------|
| Docker images | 13 | 10 |
| Image storage | 4.005 GB | 3.593 GB |
| Active containers | 10 | 10 |
| Local volumes | 8 | 8 |
| Reclaimable image space | 412.4 MB | 0 MB |

## Author

**David Smith**

Cloud & Systems Engineering | Infrastructure Automation |
DevOps | Linux
