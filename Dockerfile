# Використовуємо легкий образ Python 3.13
FROM python:3.13-slim

# Встановимо змінну середовища
ENV APP_HOME /app

# Встановимо робочу директорію всередині контейнера
WORKDIR $APP_HOME

# Копіюємо файли конфігурації Poetry
COPY pyproject.toml poetry.lock* ./

# Встановимо Poetry та залежності всередині контейнера
RUN pip install poetry && \
    poetry config virtualenvs.create false && \
    poetry install --no-root --without dev



COPY . .
# Запускаємо наш застосунок всередині контейнера
ENTRYPOINT ["python", "AddressBook.py"]
