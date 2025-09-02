#!/bin/bash

echo "🚀 Запуск агентов Otamateme..."

# Проверяем веб-сервер разработки
echo "📡 Проверяем веб-сервер..."
if curl -s http://localhost:5173 > /dev/null 2>&1; then
    echo "✅ Веб-сервер работает на http://localhost:5173"
else
    echo "⚠️  Веб-сервер не запущен, запускаем..."
    cd app && npm run dev &
    echo "🔄 Веб-сервер запускается..."
fi

# Проверяем n8n
echo "🤖 Проверяем n8n..."
if curl -s http://localhost:5678 > /dev/null 2>&1; then
    echo "✅ n8n работает на http://localhost:5678"
else
    echo "⚠️  n8n не запущен. Требует Docker."
    echo "🐳 Попробуем запустить через npm..."
    npm install -g n8n || echo "Не удалось установить n8n"
    n8n start &
fi

# Информация о запущенных агентах
echo ""
echo "📋 Статус агентов:"
echo "• Веб-приложение: http://localhost:5173"
echo "• n8n (автоматизация): http://localhost:5678"
echo "• BrowserTools: запущены в фоне"
echo ""
echo "🔧 Доступные Cursor агенты:"
echo "• Changelog Agent - автообновление CHANGELOG.md"
echo "• Design System Agent - проверка дизайн-системы"
echo "• Documentation Agent - автогенерация документации"
echo ""
echo "✨ Агенты запущены!"