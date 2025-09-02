# 🤖 Руководство по запуску агентов Otamateme

## Быстрый старт

### 1. 📱 Веб-приложение (уже запущено)
```bash
cd app
npm install
npm run dev
```
🌐 Доступно на: http://localhost:5173

### 2. 🤖 n8n (платформа автоматизации)
```bash
# Через Docker (рекомендуется)
docker compose up -d n8n

# Или через npm
npm install -g n8n
n8n start
```
🔧 Доступно на: http://localhost:5678

### 3. 🌐 BrowserTools (уже запущено в фоне)
```bash
npx --yes @agentdeskai/browser-tools-server &
npx --yes @agentdeskai/browser-tools-mcp &
```

### 4. 🗄️ Supabase (база данных)
```bash
# Установка CLI
curl -fsSL https://supabase.com/install.sh | sh

# Запуск
supabase start
```
📊 Доступно на: http://127.0.0.1:56103

## 🎯 Cursor агенты

Ваши агенты автоматически активируются при:

### 📝 Changelog Agent
- **Триггер**: Git commit
- **Функция**: Автообновление CHANGELOG.md
- **Статус**: ✅ Настроен

### 🎨 Design System Agent  
- **Триггер**: Изменения в CSS/Vue/React файлах
- **Функция**: Проверка дизайн-системы
- **Статус**: ✅ Настроен

### 📚 Documentation Agent
- **Триггер**: Изменения в JS/TS/Vue/Python файлах
- **Функция**: Автогенерация документации
- **Статус**: ✅ Настроен

## 🔍 Проверка статуса

```bash
# Проверить запущенные сервисы
curl http://localhost:5173  # Веб-приложение
curl http://localhost:5678  # n8n
curl http://localhost:56103 # Supabase

# Проверить процессы
ps aux | grep -E "(node|npm|supabase|n8n)"
```

## 🚀 Полный запуск одной командой

```bash
# Используйте созданный скрипт
./start_agents.sh
```

## ⚠️ Устранение неполадок

1. **Docker не работает**: Убедитесь, что Docker daemon запущен
2. **Порты заняты**: Проверьте `netstat -tlnp | grep :PORT`
3. **Права доступа**: Добавьте пользователя в группу docker: `sudo usermod -aG docker $USER`

## 📊 Мониторинг

- Веб-интерфейс: http://localhost:5173
- n8n workflows: http://localhost:5678  
- Supabase Studio: http://127.0.0.1:56103
- Логи: `docker-compose logs -f n8n`