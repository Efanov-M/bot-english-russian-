# 🌍 Travel English Bot (EnglishCard)

## 🇬🇧 Description

Travel English Bot is a Telegram bot designed to help users learn essential English vocabulary and quickly access useful phrases for real-life travel situations.

The project combines two independent systems:
 • 📚 Training mode — learn and practice English words
 • ✈️ Phrase helper — quick access to ready-to-use travel phrases

This project is developed as part of a database course and demonstrates practical usage of:
 • PostgreSQL
 • Telegram Bot API
 • Python backend architecture

⸻

## 🇷🇺 Описание

Travel English Bot — это Telegram-бот для изучения английского языка, ориентированный на реальные ситуации в путешествиях.

Бот состоит из двух независимых режимов:
 • 📚 Режим обучения — изучение слов
 • ✈️ Помощник фраз — быстрый доступ к готовым фразам

Проект разработан в рамках курсовой работы по базам данных.

⸻

## 🚀 Features

 • Telegram bot interface
 • Word training with multiple-choice answers
 • Travel phrase library (Airport, Hotel, Restaurant, etc.)
 • User-specific vocabulary
 • PostgreSQL database
 • Clean and scalable architecture

⸻

## 🧱 Project Structure

project/
├── bot/            # Telegram handlers & UI
├── db/             # Database models & queries
├── logic/          # Business logic
├── sql/            # SQL scripts (schema + seed)
├── config.py
├── main.py

⸻

## 🗄️ Database Structure

The database includes at least 5 tables:
 • users
 • categories
 • words
 • phrases
 • user_words

(See ER diagram below)

⸻

## ⚙️ Installation

1. Clone repository

git clone <https://github.com/yourusername/travel-english-bot.git>
cd travel-english-bot

1. Install dependencies

pip install -r requirements.txt

1. Setup PostgreSQL

Create database:

CREATE DATABASE english_bot;

Run schema:

psql -U user -d english_bot -f sql/schema.sql

⸻

1. Configure environment

Create .env file:

BOT_TOKEN=your_telegram_token
DB_HOST=localhost
DB_PORT=5432
DB_NAME=bot_english_travel
DB_USER=postgres
DB_PASSWORD=yourpassword

⸻

1. Run bot

python main.py

⸻

## 🤖 Usage

 1. Start bot:

/start

 1. Choose mode:

 • 📚 Learn words
 • ✈️ Travel phrases

 1. Follow instructions in Telegram

⸻

🧠 Technologies
 • Python 3
 • PostgreSQL
 • pyTelegramBotAPI
 • Git / GitHub

⸻

📌 Roadmap

See ROADMAP.md￼

⸻

📄 License

MIT License

⸻

👨‍💻 Author

EFANOV MIKHAIL
