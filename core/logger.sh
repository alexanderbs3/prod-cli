#!/usr/bin/env bash

# Garante que as pastas de log existam
mkdir -p "$(dirname "$PROD_LOG_FILE")"

log_info() {
    # Imprime no console e adiciona ao arquivo de log simultaneamente (uso do tee)
    echo -e "[\e[32mINFO\e[0m] $(date '+%Y-%m-%d %H:%M:%S') - $1" | tee -a "$PROD_LOG_FILE"
}

log_error() {
    # Imprime em vermelho e joga para a saída de erro padrão (stderr)
    echo -e "[\e[31mERRO\e[0m] $(date '+%Y-%m-%d %H:%M:%S') - $1" | tee -a "$PROD_LOG_FILE" >&2
}
