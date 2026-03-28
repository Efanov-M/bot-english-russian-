FROM python:3.11-slim

WORKDIR /app

COPY . .

RUN pip install --no-cache-dir \
    pyTelegramBotAPI \
    psycopg2-binary \
    python-dotenv

CMD ["python", "-m", "bot.handlers"]