# Operations runbook

## Start locally

```bash
docker compose up --build -d
```

Open `http://localhost:8080`.

## Check the container

```bash
docker ps
docker logs cloudops-monitor
docker inspect --format='{{.State.Health.Status}}' cloudops-monitor
```

## Run the host health check

```bash
bash scripts/health_check.sh http://localhost:8080
```

The script writes logs to `./logs/health-check.log` by default. It checks the HTTP response and, on Linux, reports load average, memory and root filesystem usage.

## Stop

```bash
docker compose down
```

## Troubleshooting

- Port 8080 is busy: change the left side of `8080:80` in `docker-compose.yml`, then restart.
- Docker command not found: install and start Docker Desktop (Windows/macOS) or Docker Engine (Linux).
- Page does not load: check `docker ps`, then `docker logs cloudops-monitor`.
- Health check reports no response: confirm the container is running and the URL/port is correct.
