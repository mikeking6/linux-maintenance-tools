# CRON 定时任务

编辑当前用户的 crontab：
```bash
crontab -e
```

建议配置：
```cron
# 每天 01:10 清理 7 天前的日志
10 1 * * * /bin/bash ~/linux-maintenance-tools/scripts/clean_logs.sh -c ~/linux-maintenance-tools/config/app.conf >> ~/linux-maintenance-tools/logs/clean_logs.log 2>&1

# 每 5 分钟采集 CPU/内存/磁盘占用
*/5 * * * * /bin/bash ~/linux-maintenance-tools/scripts/monitor_resources.sh -c ~/linux-maintenance-tools/config/app.conf >> ~/linux-maintenance-tools/logs/monitor_resources.log 2>&1

# 每 10 分巡检关键服务
*/10 * * * * /bin/bash ~/linux-maintenance-tools/scripts/service_health_check.sh -c ~/linux-maintenance-tools/config/app.conf >> ~/linux-maintenance-tools/logs/service_health_check.log 2>&1

# 每 5 分保活关键进程
*/5 * * * * /bin/bash ~/linux-maintenance-tools/scripts/process_guard.sh -c ~/linux-maintenance-tools/config/app.conf >> ~/linux-maintenance-tools/logs/process_guard.log 2>&1

# 每天 02:30 备份 MySQL，并清理 7 天前备份
30 2 * * * /bin/bash ~/linux-maintenance-tools/scripts/backup_mysql.sh -c ~/linux-maintenance-tools/config/app.conf >> ~/linux-maintenance-tools/logs/backup_mysql.log 2>&1
```
