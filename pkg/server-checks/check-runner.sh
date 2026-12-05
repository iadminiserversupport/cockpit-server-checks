#!/usr/bin/env bash
set -euo pipefail

UNITS="${1:-sshd systemd-journald}"
DOMAINS="${2:-}"

echo "=== Systemd Service Health ==="
for unit in $UNITS; do
  status=$(systemctl is-active "$unit" 2>/dev/null || true)
  printf "%-24s %s\n" "$unit" "${status:-unknown}"
done

if [ -n "$DOMAINS" ]; then
  echo ""
  echo "=== TLS / SSL Certificate Expiry ==="
  for host in $DOMAINS; do
    end_date=$(echo | timeout 5 openssl s_client -servername "$host" -connect "$host:443" 2>/dev/null | openssl x509 -noout -enddate 2>/dev/null | cut -d= -f2 || true)
    if [ -n "$end_date" ]; then
      exp_epoch=$(date -d "$end_date" +%s 2>/dev/null || echo 0)
      now_epoch=$(date +%s)
      days_left=$(( (exp_epoch - now_epoch) / 86400 ))
      printf "%-24s expires in %d days (%s)\n" "$host" "$days_left" "$end_date"
    else
      printf "%-24s unable to fetch certificate\n" "$host"
    fi
  done
fi
