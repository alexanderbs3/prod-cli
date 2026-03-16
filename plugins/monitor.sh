#!/usr/bin/env bash

source "$PROD_HOME/core/logger.sh"

PID_FILE="$PROD_HOME/logs/monitor.pid"

# ==========================================
# Lógica de Negócio (O Loop de Monitoramento)
# ==========================================
daemon_loop() {
    log_info "Daemon de monitoramento iniciado (PID: $$)."
    
    while true; do
        # Coleta de CPU e Memória
        local cpu_usage=$(top -bn1 | grep "Cpu(s)" | awk '{print $2 + $4}' | cut -d. -f1)
        local mem_usage=$(free | awk '/Mem:/ {printf("%.0f", $3/$2 * 100)}')

        # Regras de Alerta baseadas no .env
        if [[ -n "$cpu_usage" ]] && (( cpu_usage > ALERT_CPU_THRESHOLD )); then
            notify-send "🔥 ALERTA PROD" "Uso de CPU crítico: ${cpu_usage}%"
            log_error "CPU atingiu limite crítico: ${cpu_usage}%"
        fi

        if [[ -n "$mem_usage" ]] && (( mem_usage > ALERT_MEM_THRESHOLD )); then
            notify-send "🧠 ALERTA PROD" "Uso de Memória crítico: ${mem_usage}%"
            log_error "Memória atingiu limite crítico: ${mem_usage}%"
        fi

        sleep 60
    done
}

# ==========================================
# Gerenciamento de Ciclo de Vida do Processo
# ==========================================
start_daemon() {
    if [[ -f "$PID_FILE" ]]; then
        local pid=$(cat "$PID_FILE")
        # kill -0 verifica silenciosamente se o processo está vivo
        if kill -0 "$pid" 2>/dev/null; then
            echo -e "[\e[33mAVISO\e[0m] O monitor já está rodando (PID: $pid)."
            exit 0
        else
            log_info "Removendo arquivo PID obsoleto."
            rm "$PID_FILE"
        fi
    fi

    # Inicia o loop em background usando o operador &
    daemon_loop &
    
    # Salva o PID do último processo jogado para background ($!)
    echo $! > "$PID_FILE"
    echo -e "[\e[32mOK\e[0m] Monitoramento iniciado em background."
}

stop_daemon() {
    if [[ -f "$PID_FILE" ]]; then
        local pid=$(cat "$PID_FILE")
        if kill -0 "$pid" 2>/dev/null; then
            kill "$pid"
            log_info "Daemon de monitoramento (PID: $pid) encerrado."
            echo -e "[\e[32mOK\e[0m] Monitoramento parado."
        else
            echo -e "[\e[33mAVISO\e[0m] Processo não encontrado. Limpando arquivo PID."
        fi
        rm -f "$PID_FILE"
    else
        echo -e "[\e[31mERRO\e[0m] O monitor não está rodando no momento."
    fi
}

status_daemon() {
    if [[ -f "$PID_FILE" ]] && kill -0 "$(cat "$PID_FILE")" 2>/dev/null; then
        echo -e "Monitoramento: \e[32mATIVO\e[0m (PID: $(cat "$PID_FILE"))"
    else
        echo -e "Monitoramento: \e[31mPARADO\e[0m"
    fi
}

# ==========================================
# Roteamento Interno do Plugin
# ==========================================
case "$1" in
    start)  start_daemon ;;
    stop)   stop_daemon ;;
    status) status_daemon ;;
    *)
        echo "Uso: prod monitor {start|stop|status}"
        exit 1
        ;;
esac
