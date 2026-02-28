# 🚀 Django + PostgreSQL + Docker Template

Готовая заготовка для запуска Django и PostgreSQL в Docker.  
Проект создаётся внутри контейнера вручную — это чистый стартовый шаблон.

---

# 📦 Стек

- Python 3.11
- Django
- PostgreSQL
- Docker
- Docker Compose

---

# 📂 Структура проекта

```
.
├── Dockerfile
├── docker-compose.yml
├── requirements.txt
├── .env
├── .gitignore
└── README.md
```

---

# ⚙ 1️⃣ Сборка контейнеров

Собираем Docker-образы:

```bash
docker-compose up --build
```

После сборки остановите контейнеры:

```bash
CTRL + C
```

---

# 🏗 2️⃣ Создание Django проекта

Создаём Django проект внутри контейнера:

```bash
docker-compose run web django-admin startproject config .
```

Теперь в папке появится структура Django проекта.

---

# 🛠 3️⃣ Настройка подключения к PostgreSQL

Откройте:

```
config/settings.py
```

Найдите `DATABASES` и замените на:

```python
import os

DATABASES = {
    "default": {
        "ENGINE": "django.db.backends.postgresql",
        "NAME": os.environ.get("POSTGRES_DB"),
        "USER": os.environ.get("POSTGRES_USER"),
        "PASSWORD": os.environ.get("POSTGRES_PASSWORD"),
        "HOST": os.environ.get("POSTGRES_HOST"),
        "PORT": os.environ.get("POSTGRES_PORT"),
    }
}
```

---

# 🧱 4️⃣ Применение миграций

```bash
docker-compose run web python manage.py migrate
```

Если всё настроено правильно — таблицы создадутся в PostgreSQL.

---

# 👤 5️⃣ Создание суперпользователя

```bash
docker-compose run web python manage.py createsuperuser
```

---

# ▶ 6️⃣ Запуск проекта

```bash
docker-compose up
```

Открыть в браузере:

```
http://localhost:8000
```

Админка:

```
http://localhost:8000/admin
```

---

# 🔐 Переменные окружения (.env)

```
POSTGRES_DB=mydb
POSTGRES_USER=myuser
POSTGRES_PASSWORD=mypassword
POSTGRES_HOST=db
POSTGRES_PORT=5432
```

---

# 🧠 Как это работает

- `web` — контейнер с Django
- `db` — контейнер с PostgreSQL
- `POSTGRES_HOST=db` — это имя сервиса внутри Docker-сети
- Docker автоматически создаёт внутреннюю сеть, где контейнеры видят друг друга по имени

---

# 📌 Полезные команды

Пересобрать контейнеры:

```bash
docker-compose down -v
docker-compose up --build
```

Зайти внутрь контейнера:

```bash
docker-compose exec web bash
```

---

# 🎯 Что дальше?

Можно добавить:

- Gunicorn (production)
- Nginx
- CI/CD
- Redis + Celery
- Разделение dev/prod конфигураций

---

Готовый шаблон можно использовать как основу для любых Django проектов.