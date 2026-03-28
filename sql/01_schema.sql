
CREATE TABLE IF NOT EXISTS users (
    id SERIAL PRIMARY KEY,
    telegram_id BIGINT UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS categories (
    id SERIAL PRIMARY KEY,
    name TEXT UNIQUE NOT NULL
);

CREATE TABLE IF NOT EXISTS words (
    id SERIAL PRIMARY KEY,
    english TEXT NOT NULL,
    russian TEXT NOT NULL,
    category_id INT NOT NULL REFERENCES categories(id),
    UNIQUE(english, russian)
);


CREATE TABLE IF NOT EXISTS phrases (
    id SERIAL PRIMARY KEY,
    english TEXT NOT NULL,
    russian TEXT NOT NULL,
    category_id INT NOT NULL REFERENCES categories(id),
    UNIQUE (english, russian, category_id)
);

CREATE TABLE IF NOT EXISTS users_words (
    user_id INT NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    word_id INT NOT NULL REFERENCES words(id) ON DELETE CASCADE,
    PRIMARY KEY (user_id, word_id)
);