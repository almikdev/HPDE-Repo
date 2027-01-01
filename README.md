# HFDE (HPDE) — лёгкое окружение рабочего стола в стиле macOS

Кастомная минималистичная среда рабочего стола на базе `gnome-core` с нижним доком, плавным оформлением, темами Yaru/Papirus и минимальным потреблением оперативной памяти.

---

## быстрая установка одной командой (для любого дистрибутива)

Поддерживаются **Debian, Ubuntu, Linux Mint, Arch Linux, Manjaro, Fedora, openSUSE**:

```bash
curl -sL https://almikdev.github.io/HPDE-Repo/quick-install.sh | bash
```

---

## установка через APT (Debian / Ubuntu)

1. Подключите репозиторий:
   ```bash
   echo "deb [trusted=yes] https://almikdev.github.io/HPDE-Repo ./" | sudo tee /etc/apt/sources.list.d/hpde.list
   ```
2. Обновите списки и установите пакет:
   ```bash
   sudo apt update
   sudo apt install hpde
   ```

---

## ручная установка на другие дистрибутивы (Arch / Fedora / openSUSE)

1. Скачайте универсальный архив:
   ```bash
   curl -LO https://almikdev.github.io/HPDE-Repo/hpde-universal.tar.gz
   ```
2. Распакуйте и запустите установщик:
   ```bash
   tar -xzvf hpde-universal.tar.gz
   cd hpde-universal
   ./install.sh
   ```

---

## как запустить после установки

1. Перезагрузите компьютер или выйдите из текущего сеанса.
2. На экране входа нажмите на своё имя пользователя.
3. В правом нижнем углу нажмите на значок шестерёнки и выберите **HFDE**.

+ Fastfetch:
+ mkdir -p ~/.config/fastfetch
cat << 'EOF' > ~/.config/fastfetch/config.jsonc
{
  "$schema": "https://github.com",
  "modules": [
    "title",
    "separator",
    "os",
    "host",
    "kernel",
    "uptime",
    "packages",
    "shell",
    "display",
    {
      "type": "de",
      "key": "DE",
      "format": "HPDE"
    },
    "wm",
    "wmtheme",
    "theme",
    "icons",
    "font",
    "cursor",
    "terminal",
    "terminalfont",
    "cpu",
    "gpu",
    "memory",
    "swap",
    "disk",
    "localip",
    "battery",
    "locale",
    "break",
    "colors"
  ]
}
EOF
