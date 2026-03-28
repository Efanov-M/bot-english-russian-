import telebot
from telebot import types
import config as c
from db.db import (
    register_user,
    add_phrase,
    add_word,
    get_category_id,
    get_user,
    add_user_word,
    remove_user_word,
    get_phrases_by_category,
    get_word_id_by_eng,
    get_categories
)
from logic.training import create_question, build_options, ask, check_answer, user_sessions


bot = telebot.TeleBot(c.BOT_TOKEN)
user_states = {}


def show_main_menu(chat_id):
    markup = types.ReplyKeyboardMarkup(resize_keyboard=True)

    btn_tranning = types.KeyboardButton("Tranning")
    btn_learning = types.KeyboardButton("Learn")
    btn_add_mode = types.KeyboardButton("Add mode")

    markup.add(btn_tranning, btn_learning, btn_add_mode)

    bot.send_message(chat_id, "Главное меню:", reply_markup=markup)


def go_to_menu(message, text="Главное меню:"):
    user_id = message.from_user.id
    user_states[user_id] = "menu"

    if text:
        bot.send_message(message.chat.id, text)

    show_main_menu(message.chat.id)


def menu_button_markup():
    markup = types.ReplyKeyboardMarkup(resize_keyboard=True)
    markup.add(types.KeyboardButton("В меню"))
    return markup



@bot.message_handler(commands=['start'])
def start_message(message):
    user_id = message.from_user.id
    user_states[user_id] = "menu"

    register_user(user_id)

    bot.send_message(
        message.chat.id,
        "Привет 👋\nВыбери режим :"
    )

    show_main_menu(message.chat.id)


@bot.message_handler(func=lambda m: True)
def handle(message):
    user_id = message.from_user.id
    state = user_states.get(user_id)

    if message.text == "В меню":
        go_to_menu(message)
        return

    # --- MENU ---
    if state == "menu":

        if message.text == "Tranning":
            user_states[user_id] = "Tranning mode"

            markup = types.ReplyKeyboardMarkup(resize_keyboard=True)
            markup.add(
                types.KeyboardButton("eng → rus"),
                types.KeyboardButton("rus → eng"),
                types.KeyboardButton("В меню")
            )

            bot.send_message(message.chat.id, "Выбери тип тренировки:", reply_markup=markup)

        elif message.text == "Learn":
            user_states[user_id] = "Learn mode"

            markup = types.ReplyKeyboardMarkup(resize_keyboard=True)
            markup.add(
                types.KeyboardButton("Показать категории"),
                types.KeyboardButton("Показать фразы"),
                types.KeyboardButton("В меню")
            )

            bot.send_message(message.chat.id, "Выбери:", reply_markup=markup)

        elif message.text == "Add mode":
            user_states[user_id] = "Add mode"

            markup = types.ReplyKeyboardMarkup(resize_keyboard=True)
            markup.add(
                types.KeyboardButton("Добавить слово"),
                types.KeyboardButton("Удалить слово"),
                types.KeyboardButton("Добавить фразу"),
                types.KeyboardButton("В меню")
            )

            bot.send_message(message.chat.id, "Выбери режим:", reply_markup=markup)

    # --- TRAINING MENU ---
    elif state == "Tranning mode":

        if message.text == "eng → rus":
            start_training_question(message, "eng")
            return

        elif message.text == "rus → eng":
            start_training_question(message, "rus")
            return

    # --- LEARN MODE ---
    elif state == "Learn mode":

        if message.text == "Показать категории":
            categories = get_categories()

            if not categories:
                bot.send_message(message.chat.id, "Категории пока не найдены")
            else:
                text = "Доступные категории:\n\n" + "\n".join(f"- {name}" for name in categories)
                bot.send_message(message.chat.id, text)


        elif message.text == "Показать фразы":
            user_states[user_id] = "waiting_category"
            bot.send_message(message.chat.id, "Введи название категории:")

    # --- ADD MODE ---
    elif state == "Add mode":

        if message.text == "Добавить слово":
            user_states[user_id] = "waiting_word"
            bot.send_message(message.chat.id, "Введи слово:")

        elif message.text == "Удалить слово":
            user_states[user_id] = "waiting_delete_word"
            bot.send_message(message.chat.id, "Введи слово для удаления:")

        elif message.text == "Добавить фразу":
            user_states[user_id] = "waiting_phrase"
            bot.send_message(message.chat.id, "Введи фразу:")

    # --- WAITING WORD ---
    elif state == "waiting_word":

        user_sessions[user_id] = {}
        user_sessions[user_id]['eng'] = message.text

        user_states[user_id] = "waiting_translation_word"

        bot.send_message(
            message.chat.id,
            "Введи перевод слова:",
            reply_markup=menu_button_markup()
        )

    elif state == "waiting_translation_word":

        user_sessions[user_id]['rus'] = message.text

        user_states[user_id] = "waiting_category_add_word"

        bot.send_message(
            message.chat.id,
            "Введи категорию:",
            reply_markup=menu_button_markup()
        )

    elif state == "waiting_category_add_word":

        category_name = message.text

        eng = user_sessions[user_id]['eng']
        rus = user_sessions[user_id]['rus']

        category_id = get_category_id(category_name)

        if category_id is None:
            go_to_menu(message, "Категория не найдена")
            return

        add_word(eng, rus, category_id)

        word_id = get_word_id_by_eng(eng)

        user_id_db = get_user(user_id)

        res = add_user_word(user_id_db, word_id)

        if res:
            bot.send_message(message.chat.id, "Слово добавлено в ваш список")
        else:
            bot.send_message(message.chat.id, "Слово уже есть у вас")

        go_to_menu(message, "")

    # --- WAITING PHRASE ---
    elif state == "waiting_phrase":
        user_sessions[user_id] = {}
        user_sessions[user_id]['eng'] = message.text

        user_states[user_id] = "waiting_translation_phrase"

        bot.send_message(
            message.chat.id,
            "Введи перевод фразы:",
            reply_markup=menu_button_markup()
        )

    elif state == "waiting_translation_phrase":

        user_sessions[user_id]['rus'] = message.text

        user_states[user_id] = "waiting_category_add_phrase"

        bot.send_message(
            message.chat.id,
            "Введи категорию:",
            reply_markup=menu_button_markup()
        )

    elif state == "waiting_category_add_phrase":

        category_name = message.text

        eng = user_sessions[user_id]['eng']
        rus = user_sessions[user_id]['rus']

        category_id = get_category_id(category_name)

        if category_id is None:
            go_to_menu(message, "Категория не найдена")
            return

        res = add_phrase(eng, rus, category_id)

        if res:
            bot.send_message(message.chat.id, "Фраза добавлена")
        else:
            bot.send_message(message.chat.id, "Фраза уже существует")

        go_to_menu(message, "")

    # --- DELETE WORD ---
    elif state == "waiting_delete_word":

        word = message.text

        word_id = get_word_id_by_eng(word)

        user_id_db = get_user(user_id)

        if word_id is None or user_id_db is None:
            go_to_menu(message, "Слово не найдено")
            return

        res = remove_user_word(user_id_db, word_id)

        if res:
            bot.send_message(message.chat.id, "Слово удалено из вашего списка")
        else:
            bot.send_message(message.chat.id, "У вас нет такого слова")

        go_to_menu(message, "")

    # --- Training eng -> rus ---
    # elif state == "training_eng":
    #     data = create_question(user_id, 'eng')
    #     if not data:
    #         bot.send_message(message.chat.id, "Ошибка, начни заново")
    #         user_states[user_id] = "menu"
    #         return
    #     user_sessions[user_id] = data

    #     question = ask(data)
    #     options = build_options(data)

    #     markup = types.ReplyKeyboardMarkup(resize_keyboard=True)
    #     markup.add(
    #         types.KeyboardButton(options[0]),
    #         types.KeyboardButton(options[1]),
    #         types.KeyboardButton(options[2]),
    #         types.KeyboardButton(options[3])
    #     )

    #     bot.send_message(
    #         message.chat.id,
    #         f"Выберите правильный перевод для слова:\n{question}",
    #         reply_markup=markup
    #     )
    #     user_states[user_id] = "waiting_answer_eng"

    elif state == "waiting_answer_eng":

        data = user_sessions.get(user_id)
        if not data:
            go_to_menu(message, "Ошибка, начни заново")
            return

        user_answer = message.text
        res = check_answer(data, user_answer)

        if res:
            markup = types.ReplyKeyboardMarkup(resize_keyboard=True)
            markup.add(
                types.KeyboardButton("Дальше"),
                types.KeyboardButton("В меню")
            )

            bot.send_message(
                message.chat.id,
                f"Правильно!\n{ask(data)}",
                reply_markup=markup
            )

            user_states[user_id] = "after_answer_eng"

        else:
            bot.send_message(
                message.chat.id,
                "Неверно, попробуй ещё раз"
            )

    # # --- Training rus -> eng ---
    # elif state == "training_rus":
    #     data = create_question(user_id, 'rus')
    #     if not data:
    #         bot.send_message(message.chat.id, "Ошибка, начни заново")
    #         user_states[user_id] = "menu"
    #         return
    #     user_sessions[user_id] = data

    #     question = ask(data)
    #     options = build_options(data)

    #     markup = types.ReplyKeyboardMarkup(resize_keyboard=True)
    #     markup.add(
    #         types.KeyboardButton(options[0]),
    #         types.KeyboardButton(options[1]),
    #         types.KeyboardButton(options[2]),
    #         types.KeyboardButton(options[3])
    #     )

    #     bot.send_message(
    #         message.chat.id,
    #         f"Выберите правильный перевод для слова:\n{question}",
    #         reply_markup=markup
    #     )
    #     user_states[user_id] = "waiting_answer_rus"

    elif state == "waiting_answer_rus":

        data = user_sessions.get(user_id)
        if not data:
            go_to_menu(message, "Ошибка, начни заново")
            return

        user_answer = message.text
        res = check_answer(data, user_answer)

        if res:
            markup = types.ReplyKeyboardMarkup(resize_keyboard=True)
            markup.add(
                types.KeyboardButton("Дальше"),
                types.KeyboardButton("В меню")
            )

            bot.send_message(
                message.chat.id,
                f"Правильно!\n{ask(data)}",
                reply_markup=markup
            )

            user_states[user_id] = "after_answer_rus"

        else:
            bot.send_message(
                message.chat.id,
                "Неверно, попробуй ещё раз"
            )

    elif state == "after_answer_eng":

        if message.text == "Дальше":
            start_training_question(message, "eng")
            return

        elif message.text == "В меню":
            user_states[user_id] = "menu"
            show_main_menu(message.chat.id)

    elif state == "after_answer_rus":

        if message.text == "Дальше":
            start_training_question(message, "rus")
            return

        elif message.text == "В меню":
            user_states[user_id] = "menu"
            show_main_menu(message.chat.id)

    elif state == "waiting_category":

        category_name = message.text

        phrases = get_phrases_by_category(category_name)

        if not phrases:
            bot.send_message(message.chat.id, "Фразы не найдены")
            user_states[user_id] = "Learn mode"
            return

        user_sessions[user_id] = {
            "phrases": phrases,
            "index": 0
        }

        phrase = phrases[0]

        markup = types.ReplyKeyboardMarkup(resize_keyboard=True)
        markup.add(types.KeyboardButton("Дальше"), types.KeyboardButton("В меню"))

        bot.send_message(
            message.chat.id,
            f"{phrase[0]} → {phrase[1]}",
            reply_markup=markup
        )

        user_states[user_id] = "show_phrases"

    elif state == "show_phrases":

        if message.text == "Дальше":

            session = user_sessions.get(user_id)
            if not session or "phrases" not in session or "index" not in session:
                go_to_menu(message, "Сессия потеряна, начни заново")
                return
            phrases = session["phrases"]
            index = session["index"] + 1

            if index >= len(phrases):
                go_to_menu(message, "Фразы закончились")
                return

            session["index"] = index

            phrase = phrases[index]

            bot.send_message(
                message.chat.id,
                f"{phrase[0]} → {phrase[1]}"
            )

        elif message.text == "В меню":
            user_states[user_id] = "menu"
            show_main_menu(message.chat.id)

def start_training_question(message, mode):
    user_id = message.from_user.id

    data = create_question(user_id, mode)
    if not data:
        go_to_menu(message, "Ошибка, начни заново")
        return

    user_sessions[user_id] = data

    question = ask(data)
    options = build_options(data)

    markup = types.ReplyKeyboardMarkup(resize_keyboard=True)
    markup.add(
        types.KeyboardButton(options[0]),
        types.KeyboardButton(options[1]),
        types.KeyboardButton(options[2]),
        types.KeyboardButton(options[3])
    )

    bot.send_message(
        message.chat.id,
        f"Выберите правильный перевод для слова:\n{question}",
        reply_markup=markup
    )

    if mode == "eng":
        user_states[user_id] = "waiting_answer_eng"
    elif mode == "rus":
        user_states[user_id] = "waiting_answer_rus"


if __name__ == "__main__":
    print("Bot started...")
    bot.infinity_polling()
