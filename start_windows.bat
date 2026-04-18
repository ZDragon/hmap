@echo off
REM ============================================
REM Heightmap Generator - Запуск для Windows
REM ============================================

echo.
echo ========================================
echo  Heightmap Generator для UE5
echo  Settlers-style Strategy Game
echo ========================================
echo.
echo Запускаю генератор в браузере по умолчанию...
echo.

REM Получаем абсолютный путь к HTML файлу
set "HTML_FILE=%~dp0heightmap_generator.html"

REM Проверяем существование файла
if not exist "%HTML_FILE%" (
    echo [ОШИБКА] Файл heightmap_generator.html не найден!
    echo Убедись что start_windows.bat лежит в одной папке с heightmap_generator.html
    echo.
    pause
    exit /b 1
)

REM Открываем в браузере по умолчанию
start "" "%HTML_FILE%"

echo Готово! Если браузер не открылся автоматически,
echo просто открой файл heightmap_generator.html вручную.
echo.
timeout /t 3 >nul
exit /b 0
