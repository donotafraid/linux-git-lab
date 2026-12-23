#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/../.." && pwd)"
cd "$ROOT"

mkdir -p out

# 1. 打包 linux/text
tar -czf out/text-lab.tar.gz linux/text

# 2. 查看归档内容（不解包）
tar -tzf out/text-lab.tar.gz

# 3. 排除 *.log 再打包
tar -czf out/text-lab-no-log.tar.gz --exclude='*.log' linux/text

# 4. 解包到 out/extracted
mkdir -p out/extracted
tar -xzf out/text-lab.tar.gz -C out/extracted

# 5. 对比文件列表
find out/extracted -type f | sort