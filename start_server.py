#!/usr/bin/env python3
"""
============================================
Heightmap Generator - Локальный сервер
============================================
Альтернативный способ запуска, если прямое открытие 
HTML файла в браузере не работает (блокируется политиками безопасности).

Требует Python 3.x (обычно уже установлен в системе).

Использование:
    python3 start_server.py
    или
    python start_server.py

Затем в браузере откроется http://localhost:8765
"""

import http.server
import socketserver
import webbrowser
import os
import sys
from pathlib import Path

PORT = 8765

def main():
    # Переходим в директорию со скриптом
    script_dir = Path(__file__).resolve().parent
    os.chdir(script_dir)
    
    html_file = script_dir / "heightmap_generator.html"
    if not html_file.exists():
        print("[ОШИБКА] Файл heightmap_generator.html не найден!")
        print(f"Ожидался в: {html_file}")
        input("Нажми Enter чтобы выйти...")
        sys.exit(1)
    
    print("")
    print("========================================")
    print(" Heightmap Generator для UE5")
    print(" Settlers-style Strategy Game")
    print("========================================")
    print("")
    
    # Пробуем запустить сервер
    handler = http.server.SimpleHTTPRequestHandler
    
    # Пробуем найти свободный порт начиная с PORT
    port = PORT
    for attempt in range(10):
        try:
            with socketserver.TCPServer(("127.0.0.1", port), handler) as httpd:
                url = f"http://localhost:{port}/heightmap_generator.html"
                print(f"[OK] Сервер запущен на {url}")
                print("")
                print("Открываю в браузере...")
                print("Для остановки нажми Ctrl+C")
                print("")
                webbrowser.open(url)
                try:
                    httpd.serve_forever()
                except KeyboardInterrupt:
                    print("")
                    print("Сервер остановлен. Пока!")
                    sys.exit(0)
        except OSError:
            port += 1
            continue
    
    print(f"[ОШИБКА] Не удалось найти свободный порт (пробовал {PORT}-{port})")
    input("Нажми Enter чтобы выйти...")
    sys.exit(1)

if __name__ == "__main__":
    main()
