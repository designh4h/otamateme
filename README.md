# AdQuality Pro - Микро-SaaS платформа

> **AdQuality Pro** - современная платформа для автоматизации создания отчетов о качестве рекламы листингов на площадках Airbnb, Vrbo, Expedia, Booking и других.

## ✨ Особенности

- 🔐 **Полная аутентификация** через Supabase (email/password + Google OAuth)
- 📊 **Управление проектами** с информацией о клиентах и листингах
- 🤖 **AI автоматизация** через n8n для анализа качества рекламы
- 🎨 **Современный UI** с Tailwind CSS v4 и shadcn компонентами
- 📱 **Responsive дизайн** для всех устройств

## 🚀 Быстрый старт

### Требования
- Docker Desktop
- Supabase CLI: `scoop install supabase` (Windows) или `npm install -g supabase`
- Node.js 20+

### Локальная разработка
```bash
# Запуск всех сервисов
./scripts/dev.ps1

# Остановка
./scripts/stop.ps1
```

### Доступные сервисы
- **Web приложение**: http://localhost:5173
- **n8n автоматизация**: http://localhost:5678  
- **Supabase Studio**: http://127.0.0.1:56103

## 🏗️ Архитектура

**Frontend**: Vue 3 + TypeScript + Tailwind CSS v4
**Backend**: Supabase (PostgreSQL, Auth, API)
**Автоматизация**: n8n workflows
**AI**: Cursor агенты для документации и качества кода

## 📁 Структура проекта

```
/app                    # Frontend Vue 3 приложение
  /src
    /pages             # Страницы приложения
    /components        # Переиспользуемые компоненты
    /lib               # Утилиты и интеграции
/docs                  # Документация проекта
/.cursor/agents        # Автоматические агенты
/supabase             # База данных и схемы
```

## 🌐 Production

```bash
# Сборка и запуск в продакшене
docker compose build web
docker compose up -d web n8n
```

**Production URL**: http://localhost:8080

## 📚 Документация

- [Подробное описание](./docs/README.md)
- [API документация](./docs/api.md)
- [Дизайн-система](./docs/design-system.md)
- [История изменений](./CHANGELOG.md)

