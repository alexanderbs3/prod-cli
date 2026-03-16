#!/usr/bin/env bash

source "$PROD_HOME/core/logger.sh"

# Definindo as rotinas
# Backup todos os dias às 18:00
CRON_BACKUP="0 18 * * * $PROD_HOME/bin/prod backup > /dev/null 2>&1"
# Limpeza do desktop todos os dias às 17:30
CRON_CLEAN="30 17 * * * $PROD_HOME/bin/prod clean > /dev/null 2>&1"

TMP_CRON=$(mktemp)

# Exporta o cron atual (se existir) para o arquivo temporário
crontab -l > "$TMP_CRON" 2>/dev/null

log_info "Verificando rotinas de automação no cron..."

# Verifica e injeta o Backup
if ! grep -q "$PROD_HOME/bin/prod backup" "$TMP_CRON"; then
    echo "$CRON_BACKUP" >> "$TMP_CRON"
    log_info "Rotina de BACKUP adicionada (18:00 diariamente)."
else
    echo -e "[\e[33mAVISO\e[0m] Rotina de backup já estava agendada."
fi

# Verifica e injeta a Limpeza
if ! grep -q "$PROD_HOME/bin/prod clean" "$TMP_CRON"; then
    echo "$CRON_CLEAN" >> "$TMP_CRON"
    log_info "Rotina de CLEAN adicionada (17:30 diariamente)."
else
    echo -e "[\e[33mAVISO\e[0m] Rotina de limpeza já estava agendada."
fi

# Carrega o novo arquivo para o sistema e remove o temporário
crontab "$TMP_CRON"
rm "$TMP_CRON"

echo -e "[\e[32mOK\e[0m] Agendamentos atualizados com sucesso. Use 'crontab -l' para verificar."
