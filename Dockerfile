FROM python:3.11

WORKDIR /app

# Копируем зависимости
COPY requirements.txt .

# Устанавливаем зависимости
RUN pip install --upgrade pip
RUN pip install -r requirements.txt

# По умолчанию контейнер ничего не запускает
CMD ["bash"]