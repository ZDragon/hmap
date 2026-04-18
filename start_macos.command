#!/bin/bash
# ============================================
# Heightmap Generator - Запуск для macOS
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
    echo "Убедись что start_macos.command лежит в одной папке с heightmap_generator.html"
    echo ""
    read -p "Нажми Enter чтобы выйти..."
    exit 1
fi

# Открываем в браузере по умолчанию
open "$HTML_FILE"

echo "Готово! Если браузер не открылся автоматически,"
echo "просто открой файл heightmap_generator.html вручную."
echo ""
sleep 2
exit 0
