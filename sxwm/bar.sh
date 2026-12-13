#!/bin/sh

BG="#000000"
FG="#ffffff"
ACTIVE_BG="#ffffff"
ACTIVE_FG="#000000"

get_workspaces() {
    curr=$(xprop -root -notype _NET_CURRENT_DESKTOP 2>/dev/null | awk '{print $3}')
    [ -z "$curr" ] && curr=0

    ws_out=""
    for i in 1 2 3 4 5 6 7 8 9; do
        idx=$((i - 1))
        if [ "$idx" -eq "$curr" ]; then
            ws_out="${ws_out}%{B${ACTIVE_BG}}%{F${ACTIVE_FG}} ${i} %{B-}%{F-}"
        else
            ws_out="${ws_out} ${i} "
        fi
    done
    printf "%s" "$ws_out"
}

get_ram() {
    awk '/MemTotal/ {total=$2} /MemAvailable/ {avail=$2} END {printf "%.0f%%", (total-avail)/total * 100}' /proc/meminfo
}

read -r _ user nice system idle iowait irq softirq steal _ < /proc/stat
prev_idle=$((idle + iowait))
prev_total=$((user + nice + system + idle + iowait + irq + softirq + steal))

get_cpu() {
    read -r _ user nice system idle iowait irq softirq steal _ < /proc/stat
    cur_idle=$((idle + iowait))
    cur_total=$((user + nice + system + idle + iowait + irq + softirq + steal))

    diff_idle=$((cur_idle - prev_idle))
    diff_total=$((cur_total - prev_total))

    prev_idle=$cur_idle
    prev_total=$cur_total

    if [ "$diff_total" -gt 0 ]; then
        printf "%d%%" $(( (diff_total - diff_idle) * 100 / diff_total ))
    else
        printf "0%%"
    fi
}

tick=0
cpu="0%"
ram="$(get_ram)"

while true; do
    if [ "$tick" -eq 0 ]; then
        cpu=$(get_cpu)
        ram=$(get_ram)
    fi
    tick=$(( (tick + 1) % 5 ))
    
    clock=$(date '+%a %-d %b %y %H:%M')

    printf "%%{l}%s | CPU %s | RAM %s%%{r} %s \n" \
        "$(get_workspaces)" "$cpu" "$ram" "$clock"

    sleep 0.2
done | lemonbar -p -B "$BG" -F "$FG" -g "x24" -f "Iosevka:size=12"
