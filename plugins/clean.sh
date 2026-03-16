#!/usr/bin/env bash

source "$PROD_HOME/core/logger.sh"

log_info "Iniciando limpeza da Área de Trabalho..."

# Define o destino usando a variável do .env
DEST_DIR="$PROD_DOCS_DIR/Organizados"
mkdir -p "$DEST_DIR"

# O 2>/dev/null oculta erros caso a área de trabalho já esteja vazia
if mv "$HOME/Área de Trabalho/"* "$DEST_DIR/" 2>/dev/null; then
    log_info "Arquivos movidos para $DEST_DIR."
else
    log_info "A Área de Trabalho já está limpa. Nenhuma ação necessária."
fi
