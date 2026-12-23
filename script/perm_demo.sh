#!/usr/bin/env bash
set -euo pipefail

mkdir -p out
touch out/file.txt
chmod 644 out/file.txt
ls -l out/file.txt

chmod 755 out/file.txt
ls -l out/file.txt

umask 022
touch out/new.txt
ls -l out/new.txt

chmod +x ../linux/text/analyze.sh 2>/dev/null || true
ls -l ../linux/text/analyze.sh 2>/dev/null || true