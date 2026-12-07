#!/usr/bin/env bash
set -euo pipefail

FILE="${1:?Укажите файл}"
SUMFILE="${2:-$FILE.sha256}"

echo "Ожидаемая сумма: $(cat "$SUMFILE")"
echo "Фактическая:     $(sha256sum "$FILE")"

sha256sum -c "$SUMFILE" && echo "✔ Целостность OK" || echo "✘ Файл повреждён!"
