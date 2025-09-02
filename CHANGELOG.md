# CHANGELOG

All notable changes to AdQuality Pro will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

### Added
- Базовая система аутентификации с Supabase (email/password и Google OAuth)
- Страница управления проектами с CRUD операциями
- Модальное окно создания проектов с формой клиента
- Защищенные маршруты для авторизованных пользователей
- Интеграция с Supabase для хранения данных проектов
- Responsive дизайн с Tailwind CSS
- Автоматические Cursor агенты для документации и дизайн-системы
- Полная документация API и дизайн-системы

### Changed
- Обновлена структура проекта для микро-SaaS архитектуры
- Настроен роутинг с защитой маршрутов
- Улучшена конфигурация Cursor агентов с контекстом проекта

### Fixed
- Автоматическое перенаправление после успешной аутентификации

## [0.1.0] - 2024-01-XX

### Added
- Начальная настройка проекта Vue 3 + TypeScript + Tailwind
- Docker конфигурация для локальной разработки
- Базовая структура файлов и папок