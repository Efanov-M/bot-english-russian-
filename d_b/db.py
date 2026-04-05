import psycopg2
import config as c


def main_db():
    """
    EN:
    Decorator for database operations.
    Opens connection, commits on success, rollbacks on error, closes connection.

    RU:
    Декоратор для работы с БД.
    Открывает соединение, делает commit при успехе,
    rollback при ошибке и закрывает соединение.
    """
    def decorator(func):
        def wrapper(*args, **kwargs):
            con = None
            try:
                con = psycopg2.connect(
                dbname=c.DB_NAME,
                user=c.DB_USER,
                password=c.DB_PASSWORD,
                host=c.DB_HOST,
                port=c.DB_PORT
                )

                result = func(con, *args, **kwargs)
                con.commit()
                return result
            except psycopg2.Error:
                if con:
                    con.rollback()
                    raise
            finally:
                if con:
                    con.close()
        return wrapper
    return decorator


@main_db()
def create_table(con):
    """
    EN:
    Creates all required tables if they do not exist.

    RU:
    Создаёт все необходимые таблицы, если они ещё не существуют.
    """
    text = [
        """CREATE TABLE IF NOT EXISTS users (
            id SERIAL PRIMARY KEY,
            telegram_id BIGINT UNIQUE NOT NULL,
            created_at TIMESTAMP DEFAULT NOW()
        );""",

        """CREATE TABLE IF NOT EXISTS categories (
            id SERIAL PRIMARY KEY,
            name TEXT UNIQUE NOT NULL
        );""",

        """CREATE TABLE IF NOT EXISTS words (
            id SERIAL PRIMARY KEY,
            english TEXT NOT NULL,
            russian TEXT NOT NULL,
            category_id INT NOT NULL REFERENCES categories(id),
            UNIQUE(english, russian)
        );""",

        """CREATE TABLE IF NOT EXISTS phrases (
            id SERIAL PRIMARY KEY,
            english TEXT NOT NULL,
            russian TEXT NOT NULL,
            category_id INT NOT NULL REFERENCES categories(id),
            UNIQUE (english, russian, category_id)
        );""",

        """CREATE TABLE IF NOT EXISTS users_words (
            user_id INT NOT NULL REFERENCES users(id) ON DELETE CASCADE,
            word_id INT NOT NULL REFERENCES words(id) ON DELETE CASCADE,
            PRIMARY KEY (user_id, word_id)
        );"""
    ]

    cur = con.cursor()
    for blok in text:
        cur.execute(blok)
    cur.close()


@main_db()
def add_word(con, word_eng, word_rus, category_id):
    """
    EN:
    Adds a word to the database. Ignores duplicates.

    RU:
    Добавляет слово в базу данных. Игнорирует дубликаты.
    """
    cur = con.cursor()
    cur.execute(
        "INSERT INTO words (english, russian, category_id) VALUES (%s,%s,%s) ON CONFLICT DO NOTHING;",
        (word_eng, word_rus, category_id)
    )
    res = cur.rowcount
    cur.close()
    return res == 1


@main_db()
def add_phrase(con, word_eng, word_rus, category_id):
    """
    EN:
    Adds a phrase to the database. Ignores duplicates based on UNIQUE constraint.

    RU:
    Добавляет фразу в базу данных. Игнорирует дубликаты по UNIQUE ограничению.
    """
    cur = con.cursor()
    cur.execute(
        "INSERT INTO phrases (english, russian, category_id) VALUES (%s,%s,%s) ON CONFLICT DO NOTHING;",
        (word_eng, word_rus, category_id)
    )
    res = cur.rowcount
    cur.close()
    return res == 1


@main_db()
def get_category_id(con, name):
    """
    EN:
    Returns category ID by name.

    RU:
    Возвращает ID категории по её названию.
    """
    cur = con.cursor()
    cur.execute("SELECT id FROM categories WHERE name = %s;", (name,))
    res = cur.fetchone()
    cur.close()
    if res is None:
        return None
    return res[0]


@main_db()
def register_user(con, telegram_id):
    """
    EN:
    Registers a new user. Ignores if already exists.

    RU:
    Регистрирует пользователя. Если уже существует — игнорирует.
    """
    cur = con.cursor()
    cur.execute(
        "INSERT INTO users (telegram_id) VALUES(%s) ON CONFLICT DO NOTHING",
        (telegram_id,)
    )
    res = cur.rowcount
    cur.close()
    return res == 1


@main_db()
def get_user(con, telegram_id):
    """
    EN:
    Returns user ID by Telegram ID.

    RU:
    Возвращает ID пользователя по Telegram ID.
    """
    cur = con.cursor()
    cur.execute("SELECT id FROM users WHERE telegram_id = %s;", (telegram_id,))
    res = cur.fetchone()
    cur.close()
    if res is None:
        return None
    return res[0]


@main_db()
def get_random_word_en_rus(con):
    """
    EN:
    Returns 4 random words with translations.

    RU:
    Возвращает 4 случайных слова с переводом.
    """
    cur = con.cursor()
    cur.execute("SELECT english, russian FROM words ORDER BY random() LIMIT 4;")
    res = cur.fetchall()
    cur.close()
    return res


@main_db()
def add_user_word(con, user_id, word_id):
    """
    EN:
    Adds a word to user's personal list.

    RU:
    Добавляет слово в персональный список пользователя.
    """
    cur = con.cursor()
    cur.execute(
        """
        INSERT INTO users_words (user_id, word_id)
        VALUES (%s, %s)
        ON CONFLICT DO NOTHING;
        """,
        (user_id, word_id)
    )
    res = cur.rowcount
    cur.close()
    return res == 1

@main_db()
def remove_user_word(con, user_id, word_id):
    """
    EN:
    Removes a word from user's personal list.

    RU:
    Удаляет слово из персонального списка пользователя.
    """
    cur = con.cursor()
    cur.execute(
        """
        DELETE FROM users_words
        WHERE user_id = %s AND word_id = %s;
        """,
        (user_id, word_id)
    )
    res = cur.rowcount
    cur.close()
    return res == 1


@main_db()
def get_word_id_by_eng(con, eng):
    cur = con.cursor()
    cur.execute(
        "SELECT id FROM words WHERE english = %s;",
        (eng,)
    )
    res = cur.fetchone()
    cur.close()
    return res[0] if res else None


@main_db()
def get_user_words(con, user_id):
    """
    EN:
    Returns all words added by the user.

    RU:
    Возвращает все слова, добавленные пользователем.
    """
    cur = con.cursor()
    cur.execute(
        """
        SELECT w.id, w.english, w.russian
        FROM users_words uw
        JOIN words w ON uw.word_id = w.id
        WHERE uw.user_id = %s
        ORDER BY w.id;
        """,
        (user_id,)
    )
    res = cur.fetchall()
    cur.close()
    return res


@main_db()
def get_phrases_by_category(con, category_name):
    """
    EN:
    Returns all phrases for a given category.

    RU:
    Возвращает все фразы для указанной категории.
    """
    cur = con.cursor()
    cur.execute("SELECT id FROM categories WHERE name = %s;", (category_name,))
    res = cur.fetchone()

    if res is None:
        cur.close()
        return []

    category_id = res[0]

    cur.execute(
        "SELECT english, russian FROM phrases WHERE category_id = %s;",
        (category_id,)
    )
    phrases = cur.fetchall()
    cur.close()
    return phrases


@main_db()
def get_categories(con):
    cur = con.cursor()
    cur.execute("SELECT name FROM categories ORDER BY name;")
    rows = cur.fetchall()
    cur.close()
    return [row[0] for row in rows]