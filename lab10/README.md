# Лабораторна робота №10 — Команди CLI та BASH

Виконав: Kharkovskyi Hordii, група KI-406. Варіант 29.

| Скрипт | Призначення |
|---|---|
| `create_tree.sh` | створює дерево каталогів Kharkovskyi/XBB/{GR1,GR2}, XDD, XFF та файли Hordii.txt (група, дата) і Kharkovskyi.txt (e-mail) |
| `copy_files.sh` | копіює .txt файли з підкаталогів у кореневий каталог |
| `check_email.sh` | перевіряє регулярним виразом, чи містить файл e-mail адресу |
| `find_404.sh` | знаходить у журналі Apache кількість і всі записи з помилкою 404 |

## Запуск

```bash
chmod +x *.sh
./create_tree.sh
./copy_files.sh
./check_email.sh
./find_404.sh access.log
```
