#!/usr/bin/env bash
set -euo pipefail

CONF="config/app.conf"
while getopts "c:" opt; do
  case $opt in
    c) CONF="$OPTARG";;
  esac
done
source "$CONF"

mkdir -p "$LOG_DIR" "$MYSQL_BACKUP_DIR"
LOGFILE="$LOG_DIR/backup_mysql.log"

log() { echo "$(date '+%F %T') [backup] $*" | tee -a "$LOGFILE"; }

STAMP="$(date '+%Y%m%d_%H%M%S')"
OUT="${MYSQL_BACKUP_DIR}/${MYSQL_DB}_${STAMP}.sql.gz"

log "开始备份: ${MYSQL_DB} -> ${OUT}"
mysqldump -h"$MYSQL_HOST" -P"$MYSQL_PORT" -u"$MYSQL_USER" -p"$MYSQL_PASS" --single-transaction --quick "$MYSQL_DB" | gzip > "$OUT"   && log "备份完成: $OUT" || log "备份失败"

log "清理 ${MYSQL_RETAIN_DAYS} 天前的历史备份"
find "$MYSQL_BACKUP_DIR" -type f -name "${MYSQL_DB}_*.sql.gz" -mtime +${MYSQL_RETAIN_DAYS} -print -delete | tee -a "$LOGFILE" || true
