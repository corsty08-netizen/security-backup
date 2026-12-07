
## 1. Антивирус
- **Linux:** ClamAV (`clamscan -r /home`, обновление `freshclam`).
- **Windows:** Defender/Kaspersky, сканирование по расписанию.
- Вывод: регулярные обновления баз + периодическая полная проверка.

## 2. Брандмауэр
- **Linux:** `ufw default deny incoming; ufw allow 22/tcp; ufw enable`.
- **Windows:** `New-NetFirewallRule` / оснастка брандмауэра.
- Принцип: запрещено всё, что не разрешено явно.

## 3. Открытые порты
- Просмотр: `ss -tulnp`, `nmap -sT localhost`.
- Windows: `netstat -ano` / `Get-NetTCPConnection`.
- Лишнее закрываем: остановка службы, правило ufw/firewall.

## 4. Генератор паролей
- `openssl rand -base64 24`, `pwgen -s 20 1`.
- Python (криптостойкий, `secrets`):
```python
import secrets, string
alphabet = string.ascii_letters + string.digits + "!@#$%^&*"
print(''.join(secrets.choice(alphabet) for _ in range(20)))
