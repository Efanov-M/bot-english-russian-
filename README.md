# 🌍 Travel English Bot (EnglishCard)

⸻

## 📌 Description

Telegram bot for learning English vocabulary and travel phrases.

The system includes:
 • 📚 Training mode (quiz with answers)
 • ✈️ Phrase mode (quick real-life phrases)

⸻

## 🧱 Architecture

[ Telegram ]
      ↓
[ Bot (Python) ]
      ↓
[ PostgreSQL ]

⸻

## 🗄️ Database

Tables:
 • users
 • categories
 • words
 • phrases
 • users_words

⸻

## 🐳 Docker Setup

1. Clone project

git clone <your_repo>
cd project

⸻

1. Create .env

BOT_TOKEN=your_token
DB_HOST=db
DB_PORT=5432
DB_NAME=bot_english_travel
DB_USER=postgres
DB_PASSWORD=postgres

⸻

1. Run

docker-compose up --build

⸻

⚙️ What happens automatically
 • PostgreSQL starts
 • Tables are created
 • Categories, words, phrases inserted
 • Bot starts

⸻

## 📸 Screenshots

Architecture

![Bot_english](assets/Bot_english.png)


Bot UI

![Снимок экрана 2026-03-28 в 15.02.32](assets/%D0%A1%D0%BD%D0%B8%D0%BC%D0%BE%D0%BA%20%D1%8D%D0%BA%D1%80%D0%B0%D0%BD%D0%B0%202026-03-28%20%D0%B2%2015.02.32.png)
![Снимок экрана 2026-03-28 в 15.02.44](assets/%D0%A1%D0%BD%D0%B8%D0%BC%D0%BE%D0%BA%20%D1%8D%D0%BA%D1%80%D0%B0%D0%BD%D0%B0%202026-03-28%20%D0%B2%2015.02.44.png)


⸻

## 🤖 Usage

 1. Open Telegram
 2. Send /start
 3. Choose mode:
 • Training
 • Learn
 • Add mode

⸻

## 🧠 Technologies

 • Python
 • PostgreSQL
 • Docker
 • Telegram Bot API

⸻

## 📌 Notes

 • DB auto-initializes from /sql
 • Data persists via Docker volume

⸻

## 👨‍💻 Author

Mikhail Efanov
