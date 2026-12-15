#!/bin/sh
set -e

export LANG="zh_CN.UTF-8"

CRONTAB_FILE="/dailycheckin/cron/crontab_list.sh"

echo "使用镜像内置的修复版 dailycheckin（不再从 PyPI 升级，避免覆盖本地修复）..."

echo "加载最新的定时任务文件..."
# 清掉 CRLF：cron 把行尾 \r 当命令的一部分，导致 >> 重定向报 "redir error" 且任务不执行
sed -i 's/\r$//' "$CRONTAB_FILE"
crontab $CRONTAB_FILE

if [ $CRONTAB_FILE ]; then
  chmod -R 777 $CRONTAB_FILE
fi

echo "启动 crondtab 定时任务主进程..."
crond -f
