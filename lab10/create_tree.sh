#!/bin/bash
# Варіант 29: AAA -> XBB(GR1, GR2), XDD, XFF
SURNAME="Kharkovskyi"        # власне прізвище (замість AAA)
NAME="Hordii"                  # ім'я
GROUP="KI-406"             # номер групи
EMAIL="hordiyboy@gmail.com"  # електронна пошта

ROOT="$SURNAME"
mkdir -p "$ROOT/XBB/GR1" "$ROOT/XBB/GR2" "$ROOT/XDD" "$ROOT/XFF"

echo "Група: $GROUP; дата виконання: $(date +%d.%m.%Y)" > "$ROOT/XBB/GR1/$NAME.txt"
echo "$EMAIL" > "$ROOT/XBB/GR2/$SURNAME.txt"

echo "Дерево каталогів створено:"
find "$ROOT" | sort
