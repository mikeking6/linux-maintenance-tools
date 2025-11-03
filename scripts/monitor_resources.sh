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
LOGFILE="$LOG_DIR/monitor_resources.log"

log() { echo "$(date '+%F %T') [monitor] $*" | tee -a "$LOGFILE"; }

# CPU
CPU_IDLE=$(top -bn1 | awk '/Cpu\(s\)/{print $8}' | cut -d'.' -f1 || echo 0)
CPU_USAGE=$((100-CPU_IDLE))

# MEM
read -r _ total used free shared buff cache available < <(free -m | awk '/Mem:/ {print $1,$2,$3,$4,$5,$6,$7}')
MEM_PCT=$(( used*100/total ))

# DISK (root mount)
DISK_PCT=$(df -P / | awk 'NR==2 {gsub("%","",$5); print $5}')

log "CPU=${CPU_USAGE}% MEM=${MEM_PCT}% DISK=${DISK_PCT}%"
[ "$CPU_USAGE" -ge "$CPU_THRESHOLD" ] && log "CPU 超阈值: ${CPU_USAGE}% >= ${CPU_THRESHOLD}%"
[ "$MEM_PCT" -ge "$MEM_THRESHOLD" ] && log "内存超阈值: ${MEM_PCT}% >= ${MEM_THRESHOLD}%"
[ "$DISK_PCT" -ge "$DISK_THRESHOLD" ] && log "磁盘超阈值: ${DISK_PCT}% >= ${DISK_THRESHOLD}%"

# 可在此扩展通知：notify "资源告警" "CPU=${CPU_USAGE}% MEM=${MEM_PCT}% DISK=${DISK_PCT}%"
