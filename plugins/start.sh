#!/usr/bin/env bash

# Importa o sistema de logs
source "$PROD_HOME/core/logger.sh"

log_info "Iniciando ambiente de trabalho..."

# Transforma a string de aplicativos em um array iterável
for app in $START_APPS; do
    # Verifica se o comando/app existe no sistema antes de tentar abrir
    if command -v "$app" &> /dev/null; then
        # Executa em background (&) e descarta saídas de texto no terminal
        "$app" &>/dev/null &
        log_info "Aplicativo iniciado: $app"
    else
        log_error "Aplicativo não encontrado no sistema: $app"
    fi
done

log_info "Ambiente de trabalho carregado com sucesso."
