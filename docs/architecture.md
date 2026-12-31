# Architecture

## Current project (local/demo)

```text
Browser
   |
   | HTTP :8080
   v
Docker container: cloudops-monitor
   |
   v
Nginx (port 80) serves app/ static files

GitHub repository --> GitHub Actions --> validate files + shell syntax + Docker build

Linux host --> scripts/health_check.sh --> HTTP check + host load/memory/disk log
```

## Planned AWS extension (not provisioned by this repository)

- Launch an Ubuntu EC2 instance in your own AWS account.
- Restrict SSH (port 22) to your current public IP only.
- Allow web traffic (port 80) only when you are ready to publish the demo.
- Install Docker and run the container on the instance.
- Optionally configure CloudWatch Agent and alarms for real host metrics.

Do not commit AWS access keys, passwords, `.pem` private keys, or `.env` secrets to GitHub.
