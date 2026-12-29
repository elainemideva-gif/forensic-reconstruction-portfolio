#!/usr/bin/env bash
#Forensic IoC Extractor (Linux Bash Edition)

if [ $# -ne 1 ]; then
echo "Usage: ./extract_iocs.sh <log_file>"
exit 1
fi
LOG_FILE="$1"

echo "=== Public IPv4 Addresses ===="
grep -oE '\b([0-9]{1,3}\.){3}[0-9]{1,3}\b' "$LOG_FILE" | grep -vE '^(10\.|127\.|192||.168|.)'| sort -u

echo "===URLs ==="
grep -oE 'https?://[^"<>]+' "$LOG_FILE" | sort -u

echo "=== SHA-256 Hashes ==="
grep -oE '\b[a-fA-FO-9]{64}\b' "LOG_FILE" | sort -u
