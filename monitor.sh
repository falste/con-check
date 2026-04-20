#!/bin/sh
CSV="/data/connectivity.csv"
OUTSIDE="${OUTSIDE:-1.1.1.1}"
ROUTER="${ROUTER:-192.168.178.1}"
INTERVAL="${INTERVAL:-30}"

[ -f "$CSV" ] || echo "timestamp,router,router_ms,outside,outside_ms" > "$CSV"

while true; do
    ts=$(date -u +"%Y-%m-%dT%H:%M:%SZ")

    if out=$(ping -c1 -W3 "$ROUTER" 2>/dev/null); then
        router_ms=$(echo "$out" | grep -o "time=[0-9.]*" | cut -d= -f2)
        router_status=ok
    else
        router_ms=; router_status=fail
    fi

    if out=$(ping -c1 -W3 "$OUTSIDE" 2>/dev/null); then
        outside_ms=$(echo "$out" | grep -o "time=[0-9.]*" | cut -d= -f2)
        outside_status=ok
    else
        outside_ms=; outside_status=fail
    fi

    echo "$ts,$router_status,$router_ms,$outside_status,$outside_ms" >> "$CSV"
    sleep "$INTERVAL"
done