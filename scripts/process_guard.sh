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
LOGFILE="$LOG_DIR/process_guard.log"

log() { echo "$(date '+%F %T') [guard] $*" | tee -a "$LOGFILE"; }

IFS=',' read -ra PROCS <<< "$GUARD_PROCS"
for p in "${PROCS[@]}"; do
  if pgrep -f "$p" >/dev/null 2>&1; then
    log "OK: 进程存在 -> $p"
  else
    log "MISSING: 未发现进程 -> $p"
    # 按需添加自启动命令：systemctl restart xxx 或自定义启动脚本
  fi
done
