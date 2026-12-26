# Koha 开发环境准备

针对隔离的 Linux 或 WSL 开发环境。需要 Git、Bash、Docker Engine 和 Compose。请先确认有权使用当前 Docker 上下文，避免连接生产环境。

1. 在 Linux 文件系统中分别检出[上游版本表](../../upstream/README.md)列出的两个提交。用 git rev-parse HEAD 对照版本。
2. 按 KTD 自身说明在其检出目录准备本地环境文件。使用专用测试数据和独立凭据，限制服务可访问范围。切勿将环境文件复制到发布仓库。
3. 将 KTD_HOME 和 SYNC_REPO 分别设为 KTD 和 Koha 检出目录的绝对路径，按 KTD 要求设置 PROJECTS_DIR。确认镜像标签与开发环境匹配。
4. 需要拉取镜像时，在仓库根执行 `bash scripts/wsl/07-pull-images.sh`。该操作会访问镜像仓库并写入本地镜像缓存。

发布脚本经过精简。仅作语法检查，未用这些副本重跑部署。请在本地处理命令输出，分享前逐项脱敏。
