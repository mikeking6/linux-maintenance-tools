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
LOGFILE="$LOG_DIR/clean_logs.log"

log() { echo "$(date '+%F %T') [clean] $*" | tee -a "$LOGFILE"; }

IFS=',' read -ra PATHS <<< "$CLEAN_PATHS"
for p in "${PATHS[@]}"; do
  if [ -d "$p" ]; then
    log "清理目录: $p ，保留 ${RETAIN_DAYS} 天内的文件"
    find "$p" -type f -mtime +"$RETAIN_DAYS" -print -delete 2>>"$LOGFILE" | tee -a "$LOGFILE" || true
  else
    log "跳过（不存在或非目录）: $p"
  fi
done

log "完成"
