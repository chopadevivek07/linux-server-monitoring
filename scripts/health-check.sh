
#!/bin/bash

PROJECT_DIR="$HOME/linux-server-monitoring"
LOG_DIR="$PROJECT_DIR/logs"

mkdir -p "$LOG_DIR"

LOG_FILE="$LOG_DIR/health-$(date +%F).log"

# Write output to terminal and log file
log() {
    echo "$1" | tee -a "$LOG_FILE"
}

log "======================================"
log "    LINUX SERVER HEALTH MONITOR"
log "======================================"

log "Hostname: $(hostname)"
log "Date: $(date)"
log "User: $(whoami)"

log ""
log "---------- CPU MONITORING ----------"
uptime 2>&1 | tee -a "$LOG_FILE"

log ""
log "---------- MEMORY MONITORING ----------"
free -h 2>&1 | tee -a "$LOG_FILE"

MEMORY_USAGE=$(free | awk '/Mem:/ {
    printf "%.0f", ($3/$2)*100
}')

if [ "$MEMORY_USAGE" -ge 80 ]; then
    log "WARNING: Memory usage is ${MEMORY_USAGE}%"
else
    log "OK: Memory usage is ${MEMORY_USAGE}%"
fi

log ""
log "---------- DISK MONITORING ----------"
df -h / 2>&1 | tee -a "$LOG_FILE"

DISK_USAGE=$(df -P / | awk 'NR==2 {
    gsub("%","",$5); print $5
}')

if [ "$DISK_USAGE" -ge 80 ]; then
    log "WARNING: Disk usage is ${DISK_USAGE}%"
else
    log "OK: Disk usage is ${DISK_USAGE}%"
fi

log ""
log "---------- NETWORK MONITORING ----------"
ip -brief addr 2>&1 | tee -a "$LOG_FILE"

log ""
log "---------- SSH SERVICE ----------"

if systemctl is-active --quiet ssh; then
    log "OK: SSH service is running"
else
    log "WARNING: SSH service is not running"
fi

log ""
log "Monitoring completed."
log "Log saved at: $LOG_FILE"
log "======================================"

