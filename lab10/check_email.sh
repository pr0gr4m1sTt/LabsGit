#!/bin/bash
SURNAME="Kharkovskyi"
NAME="Hordii"
REGEX='^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$'
for f in "$SURNAME/XBB/GR2/$SURNAME.txt" "$SURNAME/XBB/GR1/$NAME.txt"; do
  if grep -Eq "$REGEX" "$f"; then
    echo "$f: містить коректну e-mail адресу: $(grep -Eo "$REGEX" "$f")"
  else
    echo "$f: e-mail адресу НЕ знайдено"
  fi
done
