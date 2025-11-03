#!/usr/bin/env bash
set -euo pipefail

CONF="config/app.conf"
while getopts "c:" opt; do
  case $opt in
    c) CONF="$OPTARG";;
  esac
done
source "$CONF"

mkdir -p "$LOG_DIR"
LOGFILE="$LOG_DIR/service_health_check.log"

log() { echo "$(date '+%F %T') [svc] $*" | tee -a "$LOGFILE"; }

IFS=',' read -ra SVCS <<< "$SERVICES"
for s in "${SVCS[@]}"; do
  if systemctl is-active --quiet "$s"; then
    log "OK: $s 运行中"
  else
    log "DOWN: $s 未运行，尝试启动"
    systemctl start "$s" || log "启动失败: $s"
  fi
done
