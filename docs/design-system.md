# Дизайн-система AdQuality Pro

## Цветовая палитра

### Основные цвета
- **Primary**: `slate-900` (темно-серый для кнопок и акцентов)
- **Secondary**: `blue-600` (синий для основных действий)
- **Background**: `slate-50` (светло-серый фон)
- **Surface**: `white` (белый для карточек и форм)

### Состояния
- **Error**: `red-600` для сообщений об ошибках
- **Muted**: `slate-500` для вторичного текста
- **Border**: `border` (дефолтный серый)

## Типографика
- **Заголовки**: `font-semibold` с размерами `text-xl`, `text-2xl`
- **Основной текст**: дефолтный размер
- **Мелкий текст**: `text-sm`, `text-xs`
- **Мuted текст**: `text-slate-500`, `text-slate-400`

## Компоненты

### Кнопки
```vue
<!-- Основная кнопка -->
<button class="bg-slate-900 text-white px-4 py-2 rounded-md">

<!-- Вторичная кнопка -->
<button class="border px-4 py-2 rounded-md">

<!-- Акцентная кнопка -->
<button class="bg-blue-600 text-white px-4 py-2 rounded-md">
```

### Формы
```vue
<!-- Инпуты -->
<input class="w-full border rounded-md px-3 py-2" />

<!-- Селекты -->
<select class="border rounded-md px-3 py-2">
```

### Карточки
```vue
<!-- Основная карточка -->
<div class="bg-white rounded-xl shadow p-4">

<!-- Карточка с тенью -->
<div class="bg-white rounded-xl shadow-xl p-6">
```

### Модальные окна
```vue
<!-- Оверлей -->
<div class="fixed inset-0 bg-black/40 grid place-items-center">
```

## Отступы и размеры
- **Основные отступы**: `p-4`, `p-6` для карточек
- **Внутренние отступы**: `px-3 py-2` для форм
- **Внешние отступы**: `mt-4`, `mt-6` между блоками
- **Скругления**: `rounded-md`, `rounded-xl`

## Анимации
- **Переходы**: `transition: filter 300ms` для ховер эффектов
- **Фильтры**: `drop-shadow` для логотипов при ховере

Обновляется автоматически агентом дизайн-системы.
