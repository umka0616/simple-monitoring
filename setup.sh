#!/bin/bash

# setup.sh - Скрипт для установки Netdata на Ubuntu 22

# Обновляем список пакетов и устанавливаем зависимости
sudo apt update
sudo apt upgrade -y
sudo apt install -y curl git python3 python3-venv

# Установка Netdata через официальный скрипт
bash <(curl -Ss https://my-netdata.io/kickstart.sh)

# Запуск Netdata как службы
sudo systemctl enable netdata
sudo systemctl start netdata

# Проверка статуса
sudo systemctl status netdata

echo "Netdata успешно установлен!"
echo "Доступ к дашборду: http://$(hostname -I | awk '{print $1}'):19999"
