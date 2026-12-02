# Лабораторна робота №8 – Vagrant

**Тема:** ознайомлення з системою автоматизації віртуальних середовищ Vagrant.
**Варіант:** 29 – `generic/oracle9` (Oracle Linux 9).

## Структура

| Шлях | Опис |
|------|------|
| `vagrant_demo/Vagrantfile` | Тестова ВМ на `bento/ubuntu-22.04` |
| `lab8/Vagrantfile` | ВМ варіанта 29: hostname `lab8-vm`, 1024 МБ ОЗУ, 1 CPU, порт 8080 → 80, Nginx і Docker CE |

## Запуск

```bash
cd lab8
vagrant up          # створення та налаштування ВМ
vagrant ssh         # підключення по SSH
```

Після запуску вебсервер доступний за адресою http://localhost:8080

## Основні команди

```bash
vagrant status                      # стан ВМ
vagrant halt                        # вимкнення
vagrant suspend / vagrant resume    # призупинення / відновлення
vagrant reload --provision          # перезапуск із застосуванням змін
vagrant snapshot save lab8-snap     # знімок стану
vagrant destroy -f                  # видалення ВМ
```

## Вимоги

- VirtualBox 7.x
- Vagrant 2.4+
- Увімкнена апаратна віртуалізація (Intel VT-x / AMD-V)
