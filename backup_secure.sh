#!/usr/bin/env bash
set -euo pipefail

SRC="${1:?Укажите каталог-источник}"
DST="${2:?Укажите каталог для бэкапов}"

TS="$(date +%Y-%m-%d_%H-%M-%S)"
ARCHIVE="$DST/backup_$TS.tar.gz"
CHECKSUMS="$DST/backup_$TS.sha256"
LOG="$DST/backup.log"

log() { echo "[$(date '+%F %T')] $*" | tee -a "$LOG"; }

[[ -d "$SRC" ]] || { log "ОШИБКА: источник $SRC не найден"; exit 1; }
mkdir -p "$DST"

log "Создание архива $ARCHIVE"
tar -czf "$ARCHIVE" -C "$(dirname "$SRC")" "$(basename "$SRC")"

log "Расчёт SHA-256"
sha256sum "$ARCHIVE" > "$CHECKSUMS"

log "Проверка целостности"
if sha256sum -c "$CHECKSUMS" >> "$LOG" 2>&1; then
    log "OK: целостность подтверждена"
else
    log "ОШИБКА: контрольная сумма не совпала!"
    exit 2
fi

log "Ротация старых бэкапов (оставляем 7)"
ls -1t "$DST"/backup_*.tar.gz 2>/dev/null | tail -n +8 | while read -r old; do
    log "Удаление $old"
    rm -f "$old" "${old%.tar.gz}.sha256"
done

log "Готово: $ARCHIVE"
