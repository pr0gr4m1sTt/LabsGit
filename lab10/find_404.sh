#!/bin/bash
LOG="${1:-access.log}"
# код відповіді сервера – 8-ме поле рядка журналу
COUNT=$(awk '$8 == 404' "$LOG" | wc -l)
echo "Кількість помилок 404: $COUNT"
echo "Повідомлення про помилку 404:"
awk '$8 == 404 { url=$6; if (length(url) > 60) url = substr(url, 1, 60) "...";
                 gsub(/\[/, "", $3); print NR ": " $3 " " $5 " " url " -> " $8 }' "$LOG" | tr -d '"'
