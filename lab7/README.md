# Лабораторна робота №13 — Маршрутизація віртуальних мереж

Мета: здобути практичні навики роботи з технологіями VLAN (IEEE 802.1Q) та Static Routing.
Середовище: Cisco Packet Tracer.

## Структура репозиторію

```
running-config/   конфігураційні файли (вивід show running-config)
  sw_1.cfg        Cisco 2960-24TT, комутатор 1
  sw_2.cfg        Cisco 2960-24TT, комутатор 2
  sw_main.cfg     Cisco 3560-24PS, L3-комутатор
setup-commands/   команди для вставки в CLI з нуля
  sw_1.txt
  sw_2.txt
  sw_main.txt
```

## Топологія

- SW_MAIN Fa0/1 ↔ SW_1 Fa0/7 — trunk 802.1Q
- SW_MAIN Fa0/2 ↔ SW_2 Fa0/5 — trunk 802.1Q
- SW_MAIN Fa0/3 ↔ S1, Fa0/4 ↔ S2 — access, VLAN 6
- SW_1 Fa0/1–6 ↔ PC1–PC6, SW_2 Fa0/1–4 ↔ PC7–PC10

## Адресація

| VLAN | Назва | Мережа | Шлюз (SVI на SW_MAIN) | Вузли |
|---|---|---|---|---|
| 1 | default (керування) | 192.168.0.0/24 | 192.168.0.3 | sw_1 .1, sw_2 .2 |
| 2 | designers | 192.168.2.0/24 | 192.168.2.200 | PC1, PC2, PC7, PC8 (.1–.4) |
| 3 | buhgalteria | 192.168.3.0/24 | 192.168.3.200 | PC3, PC4 (.1–.2) |
| 4 | administraciya | 192.168.4.0/24 | 192.168.4.200 | PC5, PC6 (.1–.2) |
| 5 | managers | 192.168.5.0/24 | 192.168.5.200 | PC9, PC10 (.1–.2) |
| 6 | servers | 192.168.6.0/24 | 192.168.6.200 | S1 .201, S2 .202 |

Маршрут за замовчуванням на SW_MAIN: `ip route 0.0.0.0 0.0.0.0 192.168.6.201`.

## Як застосувати

1. Відкрити вкладку CLI потрібного комутатора в Packet Tracer.
2. Вставити вміст відповідного файлу з `setup-commands/`.

## Перевірка

- `show vlan brief`, `show interfaces trunk`, `show ip route`
- `ping` між ПК різних VLAN, наприклад з PC1: `ping 192.168.3.1`. Відповіді мають прийти з TTL=127.

