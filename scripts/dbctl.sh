#!/usr/bin/env bash
set -euo pipefail

COMPOSE_FILE=${COMPOSE_FILE:-docker-compose.yml}

case "${1:-}" in
  start)
    echo "Starting PostgreSQL (imdb) using ${COMPOSE_FILE}..."
    docker compose -f "$COMPOSE_FILE" up -d
    ;;
  stop)
    echo "Stopping PostgreSQL (imdb)..."
    docker compose -f "$COMPOSE_FILE" down
    ;;
  restart)
    echo "Restarting PostgreSQL (imdb)..."
    docker compose -f "$COMPOSE_FILE" down
    docker compose -f "$COMPOSE_FILE" up -d
    ;;
  status)
    docker compose -f "$COMPOSE_FILE" ps
    ;;
  *)
    echo "Usage: $0 {start|stop|restart|status}"
    exit 1
    ;;
esac
