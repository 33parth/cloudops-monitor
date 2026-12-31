# CloudOps Monitor

A beginner-friendly CloudOps portfolio project demonstrating containerized web deployment, a Linux health-check script, and a GitHub Actions CI workflow.

> **Honest project scope:** CPU, memory and disk numbers shown in the browser dashboard are sample values. The Bash script collects real host-side load, memory and disk information on Linux and checks the app's HTTP response. AWS/CloudWatch deployment is a next step that must be configured in your own account.

## Features

- Static operations dashboard served by Nginx.
- Dockerfile and Docker Compose configuration.
- Bash health check for HTTP availability, load average, memory and disk usage.
- GitHub Actions workflow to validate files, check shell syntax and build the Docker image.
- Architecture notes and operational runbook.

## Requirements

- Docker Desktop on Windows/macOS, or Docker Engine + Docker Compose plugin on Linux.
- Git (for pushing to GitHub).
- Bash and curl for running the health-check script (WSL Ubuntu is suitable on Windows).

## Run the project

```bash
git clone <your-repository-url>
cd CloudOps-Monitor
docker compose up --build -d
```

Open **http://localhost:8080**.

Run the health check:

```bash
bash scripts/health_check.sh http://localhost:8080
```

Stop the project:

```bash
docker compose down
```

## Repository layout

```text
CloudOps-Monitor/
├── app/                    # Dashboard HTML, CSS and JavaScript
├── scripts/                # Linux health-check script
├── docs/                   # Architecture and runbook
├── .github/workflows/      # GitHub Actions CI
├── Dockerfile
├── docker-compose.yml
├── .dockerignore
├── .gitignore
└── README.md
```

## CI workflow

On pushes and pull requests to `main`, GitHub Actions checks required files, validates Bash syntax and builds the Docker image. It does not deploy to AWS yet.

## Next milestones

1. Run locally and capture a screenshot.
2. Push the repository to GitHub and confirm the Actions workflow passes.
3. Deploy to an AWS EC2 Ubuntu instance with security-group rules restricted appropriately.
4. Add CloudWatch Agent and alarms for real host metrics (optional extension).

## Security and cost notes

- Never commit credentials, private keys or AWS secret access keys.
- Keep SSH access limited to your own IP; do not expose port 22 to the whole internet.
- EC2, EBS, public IPv4 and CloudWatch usage can incur charges. Review current AWS pricing and free-tier eligibility before provisioning, and stop/terminate resources when finished.
