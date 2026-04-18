#!/bin/bash
# ============================================
# Heightmap Generator - Запуск для Linux
# ============================================

echo ""
echo "========================================"
echo " Heightmap Generator для UE5"
echo " Settlers-style Strategy Game"
echo "========================================"
echo ""
echo "Запускаю генератор в браузере по умолчанию..."
echo ""

# Получаем путь к директории где лежит скрипт
SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
HTML_FILE="$SCRIPT_DIR/heightmap_generator.html"

# Проверяем существование файла
if [ ! -f "$HTML_FILE" ]; then
    echo "[ОШИБКА] Файл heightmap_generator.html не найден!"
    echo "Убедись что start_linux.sh лежит в одной папке с heightmap_generator.html"
    echo ""
    read -p "Нажми Enter чтобы выйти..."
    exit 1
fi

# Пробуем разные способы открытия
if command -v xdg-open &> /dev/null; then
    xdg-open "$HTML_FILE"
elif command -v gnome-open &> /dev/null; then
    gnome-open "$HTML_FILE"
elif command -v firefox &> /dev/null; then
    firefox "$HTML_FILE" &
elif command -v google-chrome &> /dev/null; then
    google-chrome "$HTML_FILE" &
elif command -v chromium &> /dev/null; then
    chromium "$HTML_FILE" &
else
    echo "[ПРЕДУПРЕЖДЕНИЕ] Не могу найти браузер автоматически."
    echo "Открой файл вручную: $HTML_FILE"
    read -p "Нажми Enter чтобы выйти..."
    exit 1
fi

echo "Готово! Если браузер не открылся автоматически,"
echo "просто открой файл heightmap_generator.html вручную."
echo ""
sleep 2
exit 0
