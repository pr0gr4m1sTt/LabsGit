#!/bin/bash
SURNAME="Kharkovskyi"
ROOT="$SURNAME"
find "$ROOT" -mindepth 2 -type f -name "*.txt" -exec cp {} "$ROOT/" \;
echo "Файли в кореневому каталозі $ROOT:"
ls -l "$ROOT"/*.txt
