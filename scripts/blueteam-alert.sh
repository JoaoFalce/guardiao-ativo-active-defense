#!/bin/bash

ACAO="$1"
IP="$2"
JAIL="$3"
DATA_HORA=$(date "+%Y-%m-%d %H:%M:%S")

LOG_FILE="/var/log/blueteam/auditoria.log"

if [ "$ACAO" = "ban" ]; then
    echo "[🚨 ALERT - $DATA_HORA] INCIDENTE DETECTADO! O IP $IP foi BANIDO na jail [$JAIL] apos multiplas tentativas falhas de login." >> "$LOG_FILE"
elif [ "$ACAO" = "unban" ]; then
    echo "[ℹ️ INFO - $DATA_HORA] O banimento do IP $IP na jail [$JAIL] expirou e o acesso foi liberado." >> "$LOG_FILE"
fi
