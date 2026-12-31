#!/usr/bin/env bash
set -u

TARGET_URL="${1:-http://localhost:8080}"
LOG_DIR="${LOG_DIR:-./logs}"
mkdir -p "$LOG_DIR"
LOG_FILE="$LOG_DIR/health-check.log"
TIMESTAMP="$(date '+%Y-%m-%d %H:%M:%S')"

log() { printf '[%s] %s\n' "$TIMESTAMP" "$1" | tee -a "$LOG_FILE"; }

log "Starting CloudOps Monitor health check"
if command -v curl >/dev/null 2>&1; then
  HTTP_CODE="$(curl -L -sS -o /dev/null -w '%{http_code}' --max-time 8 "$TARGET_URL" || true)"
  if [[ "$HTTP_CODE" =~ ^2[0-9][0-9]$ ]]; then
    log "PASS: $TARGET_URL returned HTTP $HTTP_CODE"
  else
    log "FAIL: $TARGET_URL returned HTTP ${HTTP_CODE:-no response}"
  fi
else
  log "ERROR: curl is not installed; install curl and retry"
  exit 2
fi

if [[ -r /proc/loadavg ]]; then
  log "Load average: $(awk '{print $1, $2, $3}' /proc/loadavg)"
fi
if command -v free >/dev/null 2>&1; then
  log "Memory: $(free -h | awk '/^Mem:/ {print $3 " used of " $2}')"
fi
if command -v df >/dev/null 2>&1; then
  log "Root filesystem: $(df -h / | awk 'NR==2 {print $5 " used (" $3 " of " $2 ")"}')"
fi
log "Health check finished"
