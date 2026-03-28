from db.db import get_random_word_en_rus
from random import randint, shuffle


user_sessions = {}


def create_question(user_id, mode):
    """
    EN:
    Create a new question for a specific user and store it in session.

    RU:
    Создаёт новый вопрос для пользователя и сохраняет его в сессии.

    Args:
        user_id (int): Telegram user ID
        mode (str): 'eng' or 'rus'

    Returns:
        dict: question data
    """
    data = generate_dict_for_ask(mode)
    user_sessions[user_id] = data
    return data


def get_user_data(user_id):
    """
    EN:
    Get stored question data for a user.

    RU:
    Получает сохранённые данные вопроса для пользователя.

    Args:
        user_id (int)

    Returns:
        dict | None
    """
    return user_sessions.get(user_id)

def clear_session(user_id):
    """
    EN:
    Clear user session.

    RU:
    Очистить состояние пользователя.
    """
    user_sessions.pop(user_id, None)


def generate_words():
    """
    EN:
    Load words from DB and split into two lists (eng / rus).

    RU:
    Загружает слова из БД и разделяет на два списка (eng / rus).

    Args:
        mode (str): not used directly (reserved for future logic)

    Returns:
        tuple: (eng_list, rus_list)
    """
    eng = []
    rus = []

    list_exam_words = get_random_word_en_rus()

  
    if not list_exam_words:
        return None, None

    for e, r in list_exam_words:
        eng.append(e)
        rus.append(r)

    return eng, rus


def generate_dict_for_ask(mode):
    """
    EN:
    Generate a training question.

    RU:
    Генерирует вопрос для тренировки.

    Args:
        mode (str): 'eng' or 'rus'

    Returns:
        dict:
            question_word (str)
            correct_answer (str)
            options (list)
    """
    dict_words = {
        'question_word': '',
        'correct_answer': '',
        'options': []
    }

    eng, rus = generate_words()

    if not eng or not rus:
        return None
    random_word = randint(0, len(eng) - 1)

    if mode == 'eng':
        dict_words['question_word'] = eng[random_word]
        dict_words['correct_answer'] = rus[random_word]
        shuffle(rus)
        dict_words['options'] = rus

    elif mode == 'rus':
        dict_words['question_word'] = rus[random_word]
        dict_words['correct_answer'] = eng[random_word]
        shuffle(eng)
        dict_words['options'] = eng

    return dict_words


def ask(data):
    """
    EN:
    Get question word.

    RU:
    Получить слово-вопрос.

    Args:
        data (dict)

    Returns:
        str
    """
    return data['question_word']


def check_answer(data, user_answer):
    """
    EN:
    Check if user answer is correct.

    RU:
    Проверяет правильность ответа пользователя.

    Args:
        data (dict)
        user_answer (str)

    Returns:
        bool
    """
    correct_answer = data['correct_answer']
    return correct_answer == user_answer


def build_options(data):
    """
    EN:
    Get answer options for current question.

    RU:
    Получить варианты ответа для текущего вопроса.

    Args:
        data (dict)

    Returns:
        list
    """
    return data['options']