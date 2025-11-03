# 使用说明（USAGE）

## 配置文件
编辑 `config/app.conf`：
- LOG_DIR：脚本运行日志目录
- CLEAN_PATHS：需要清理的目录（逗号分隔）
- RETAIN_DAYS：日志保留天数
- CPU_THRESHOLD / MEM_THRESHOLD / DISK_THRESHOLD：监控阈值（百分比）
- SERVICES：巡检的服务名（以 systemd 服务名为准）
- GUARD_PROCS：需要保活的进程名（以 pgrep 匹配）
- MYSQL_*：MySQL 连接信息与备份路径

## 执行
```bash
./scripts/clean_logs.sh -c config/app.conf
./scripts/monitor_resources.sh -c config/app.conf
./scripts/service_health_check.sh -c config/app.conf
./scripts/process_guard.sh -c config/app.conf
./scripts/backup_mysql.sh -c config/app.conf
```

## 输出
- 日志文件写入 `logs/` 目录，按脚本名称区分。

## 常见问题
- 权限不足：赋予脚本执行权限；清理目录需具备写权限。
- systemd 服务名不一致：使用 `systemctl list-units --type=service` 查看实际名称。
- MySQL 备份失败：检查账户权限、网络连通、磁盘空间。
