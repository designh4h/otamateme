# API Documentation

## Supabase Integration

### Аутентификация
```typescript
// Вход по email/password
supabase.auth.signInWithPassword({ email, password })

// OAuth вход
supabase.auth.signInWithOAuth({ provider: 'google' })

// Получение сессии
supabase.auth.getSession()
```

### База данных

#### Таблица `projects`
```sql
CREATE TABLE projects (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  name TEXT NOT NULL,
  description TEXT,
  status TEXT DEFAULT 'active',
  client_name TEXT,
  client_email TEXT,
  client_phone TEXT,
  user_id UUID REFERENCES auth.users(id),
  created_at TIMESTAMP DEFAULT NOW()
);
```

#### Запросы проектов
```typescript
// Получение проектов пользователя
supabase
  .from('projects')
  .select('id,name,description,status,client_name')
  .order('created_at', { ascending: false })
  .limit(50)

// Создание проекта
supabase.from('projects').insert([projectData])
```

### Планируемые эндпоинты
- Управление листингами
- Генерация отчетов  
- Анализ качества рекламы

Обновляется агентом документации.
