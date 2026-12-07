#!/bin/bash
LOG=/home/pludwin/homelab/scripts/docker-prune.log

{
  echo "Sprzątanie: $(date '+%Y-%m-%d %H:%M')"
  echo
  echo "--- Usunięte obrazy ---"
  docker image prune -f
  echo
  echo "--- Usunięty cache budowania ---"
  docker builder prune -f --filter until=168h
  echo
} >> "$LOG" 2>&1
