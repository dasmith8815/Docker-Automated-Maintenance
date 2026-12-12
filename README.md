# Docker-Automated-Maintenance
A lightweight Bash script designed to automate Docker maintenance, reclaim disk space, and prevent unused images and build cache from accumulating on Linux servers.

Features

Automated cleanup of unused Docker images.

Configurable retention period (default: 30 days).

Removal of unused Docker build cache.

Pre- and post-cleanup storage reporting.

Docker daemon availability checks.

Error handling and timestamped logging.

Preserves existing containers, networks, and persistent volumes.

Supports scheduled execution using cron.

Requirements

Linux operating system

Docker Engine

Bash

Cron (for automated execution)

Appropriate Docker permissions

Installation

sudo cp docker-cleanup.sh /usr/local/sbin/
sudo chmod +x /usr/local/sbin/docker-cleanup.sh

Manual Execution

sudo /usr/local/sbin/docker-cleanup.sh

Automated Execution

Edit the root crontab:

sudo crontab -e

Schedule maintenance every Sunday at 3:00 AM:

0 3 * * 0 /usr/local/sbin/docker-cleanup.sh >> /var/log/docker-cleanup.log 2>&1

Custom Retention

Override the default retention period:

sudo RETENTION_DAYS=60 /usr/local/sbin/docker-cleanup.sh

Monitoring

Review maintenance logs:

tail -50 /var/log/docker-cleanup.log

Review Docker storage utilization:

docker system df

Safety

The script does not remove containers, networks, or persistent volumes. Unused images retained for rollback purposes may be removed if they meet the age threshold.

Tested Environment

The original maintenance script was successfully tested on:

Red Hat Enterprise Linux 9

Docker Engine

Homelab environment with 10 active containers

Author

David Smith
