# Linux 运维脚本集（linux-maintenance-tools）

这是一套在日常环境中可直接使用或按需修改的 Linux 运维脚本，覆盖日志清理、资源监控、服务巡检、进程保活、数据库备份等常见场景。
脚本以常见 Linux 发行版为目标（Debian/Ubuntu/CentOS），可配合 crontab 定时执行。

## 目录结构
```
linux-maintenance-tools/
├── scripts/            # 可执行脚本
│   ├── clean_logs.sh
│   ├── monitor_resources.sh
│   ├── service_health_check.sh
│   ├── process_guard.sh
│   └── backup_mysql.sh
├── config/
│   └── app.conf        # 全局配置（清理路径、阈值、MySQL 连接等）
├── docs/
│   ├── CRON.md         # 定时任务配置
│   └── USAGE.md        # 使用说明
├── logs/               # 脚本运行日志输出目录（默认）
└── README.md
```

## 快速开始
1. 修改 `config/app.conf` 中的路径与参数；
2. 赋予执行权限：
   ```bash
   chmod +x scripts/*.sh
   ```
3. 运行：
   ```bash
   ./scripts/clean_logs.sh -c config/app.conf
   ./scripts/monitor_resources.sh -c config/app.conf
   ./scripts/service_health_check.sh -c config/app.conf
   ./scripts/process_guard.sh -c config/app.conf
   ./scripts/backup_mysql.sh -c config/app.conf
   ```
4. 需要定时执行时参考 `docs/CRON.md`。

## 适用场景
- 滚动清理日志目录/临时目录
- 采集 CPU/内存/磁盘使用率并记录
- 巡检常用服务（如 nginx/mysql/redis/docker 等）
- 关键进程保活与异常检测
- MySQL 备份与过期清理

> 默认将运行信息记录在 `logs/` 目录；如需接入邮件或告警平台，可在脚本中扩展 `notify()`。
