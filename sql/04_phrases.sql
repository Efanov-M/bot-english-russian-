-- =========================
-- Categories required for phrases
-- =========================
INSERT INTO categories (name) VALUES
('Airport'),
('Hotel'),
('Restaurant'),
('Taxi'),
('Train'),
('Bus'),
('Shopping'),
('Hospital'),
('Police'),
('Internet'),
('Weather'),
('Directions'),
('Car Rental'),
('Banking'),
('Pharmacy'),
('Emergency'),
('Work'),
('Office'),
('Meeting'),
('Phone Calls'),
('Dating'),
('Friends'),
('Family'),
('School'),
('University'),
('Programming'),
('DevOps'),
('Cybersecurity'),
('Hacking'),
('Movies'),
('Swimming Pool'),
('Beach'),
('Mountains'),
('Camping'),
('Fishing'),
('Hunting'),
('Gym'),
('Yoga'),
('Meditation'),
('Pets')
ON CONFLICT (name) DO NOTHING;

-- =========================
-- PHRASES (5 per category)
-- =========================

-- Airport
INSERT INTO phrases (english, russian, category_id)
SELECT v.english, v.russian, c.id
FROM (
    VALUES
        ('Where is the gate?', 'Где выход?'),
        ('Show your passport', 'Покажите паспорт'),
        ('Boarding has started', 'Посадка началась'),
        ('Where is baggage claim?', 'Где выдача багажа?'),
        ('Is the flight delayed?', 'Рейс задержан?')
) AS v(english, russian)
JOIN categories c ON c.name = 'Airport'
ON CONFLICT (english, russian, category_id) DO NOTHING;

-- Hotel
INSERT INTO phrases (english, russian, category_id)
SELECT v.english, v.russian, c.id
FROM (
    VALUES
        ('I have a reservation', 'У меня есть бронь'),
        ('Can I check in?', 'Можно заселиться?'),
        ('Where is my room?', 'Где мой номер?'),
        ('Is breakfast included?', 'Завтрак включен?'),
        ('I need a towel', 'Мне нужно полотенце')
) AS v(english, russian)
JOIN categories c ON c.name = 'Hotel'
ON CONFLICT (english, russian, category_id) DO NOTHING;

-- Restaurant
INSERT INTO phrases (english, russian, category_id)
SELECT v.english, v.russian, c.id
FROM (
    VALUES
        ('Can I see the menu?', 'Можно меню?'),
        ('Table for two please', 'Столик на двоих'),
        ('The bill please', 'Счет пожалуйста'),
        ('No spicy food', 'Без острой еды'),
        ('Water please', 'Воды пожалуйста')
) AS v(english, russian)
JOIN categories c ON c.name = 'Restaurant'
ON CONFLICT (english, russian, category_id) DO NOTHING;

-- Taxi
INSERT INTO phrases (english, russian, category_id)
SELECT v.english, v.russian, c.id
FROM (
    VALUES
        ('Take me to the airport', 'Отвезите в аэропорт'),
        ('How much will it cost?', 'Сколько стоит?'),
        ('Stop here please', 'Остановите здесь'),
        ('Turn left', 'Поверните налево'),
        ('Go straight', 'Езжайте прямо')
) AS v(english, russian)
JOIN categories c ON c.name = 'Taxi'
ON CONFLICT (english, russian, category_id) DO NOTHING;

-- Train
INSERT INTO phrases (english, russian, category_id)
SELECT v.english, v.russian, c.id
FROM (
    VALUES
        ('Where is the station?', 'Где станция?'),
        ('Which platform?', 'Какая платформа?'),
        ('Is this the right train?', 'Это правильный поезд?'),
        ('Show your ticket', 'Покажите билет'),
        ('Next station', 'Следующая станция')
) AS v(english, russian)
JOIN categories c ON c.name = 'Train'
ON CONFLICT (english, russian, category_id) DO NOTHING;

-- Bus
INSERT INTO phrases (english, russian, category_id)
SELECT v.english, v.russian, c.id
FROM (
    VALUES
        ('Where is the bus stop?', 'Где остановка?'),
        ('Stop please', 'Остановите пожалуйста'),
        ('Next stop', 'Следующая остановка'),
        ('Is this the right bus?', 'Это нужный автобус?'),
        ('Take a seat', 'Садитесь')
) AS v(english, russian)
JOIN categories c ON c.name = 'Bus'
ON CONFLICT (english, russian, category_id) DO NOTHING;

-- Shopping
INSERT INTO phrases (english, russian, category_id)
SELECT v.english, v.russian, c.id
FROM (
    VALUES
        ('How much is this?', 'Сколько это стоит?'),
        ('Do you have size M?', 'Есть размер M?'),
        ('Can I try this on?', 'Можно примерить?'),
        ('Too expensive', 'Слишком дорого'),
        ('I will take it', 'Я беру это')
) AS v(english, russian)
JOIN categories c ON c.name = 'Shopping'
ON CONFLICT (english, russian, category_id) DO NOTHING;

-- Hospital
INSERT INTO phrases (english, russian, category_id)
SELECT v.english, v.russian, c.id
FROM (
    VALUES
        ('I need a doctor', 'Мне нужен врач'),
        ('It hurts here', 'Болит здесь'),
        ('Call an ambulance', 'Вызовите скорую'),
        ('I feel sick', 'Мне плохо'),
        ('Take this medicine', 'Примите лекарство')
) AS v(english, russian)
JOIN categories c ON c.name = 'Hospital'
ON CONFLICT (english, russian, category_id) DO NOTHING;

-- Police
INSERT INTO phrases (english, russian, category_id)
SELECT v.english, v.russian, c.id
FROM (
    VALUES
        ('I need help', 'Мне нужна помощь'),
        ('Call the police', 'Вызовите полицию'),
        ('I lost my bag', 'Я потерял сумку'),
        ('My passport is stolen', 'Украли паспорт'),
        ('Where is police station?', 'Где полиция?')
) AS v(english, russian)
JOIN categories c ON c.name = 'Police'
ON CONFLICT (english, russian, category_id) DO NOTHING;

-- Internet
INSERT INTO phrases (english, russian, category_id)
SELECT v.english, v.russian, c.id
FROM (
    VALUES
        ('Do you have Wi-Fi?', 'Есть Wi-Fi?'),
        ('What is the password?', 'Какой пароль?'),
        ('No connection', 'Нет соединения'),
        ('Restart the router', 'Перезагрузите роутер'),
        ('Signal is weak', 'Сигнал слабый')
) AS v(english, russian)
JOIN categories c ON c.name = 'Internet'
ON CONFLICT (english, russian, category_id) DO NOTHING;

-- Weather
INSERT INTO phrases (english, russian, category_id)
SELECT v.english, v.russian, c.id
FROM (
    VALUES
        ('What is the weather today?', 'Какая сегодня погода?'),
        ('It is very cold', 'Очень холодно'),
        ('It is hot outside', 'На улице жарко'),
        ('Will it rain?', 'Будет дождь?'),
        ('Strong wind today', 'Сегодня сильный ветер')
) AS v(english, russian)
JOIN categories c ON c.name = 'Weather'
ON CONFLICT (english, russian, category_id) DO NOTHING;

-- Directions
INSERT INTO phrases (english, russian, category_id)
SELECT v.english, v.russian, c.id
FROM (
    VALUES
        ('Where is the center?', 'Где центр?'),
        ('Turn right here', 'Поверните направо здесь'),
        ('Go straight ahead', 'Идите прямо'),
        ('It is near here', 'Это рядом'),
        ('It is far away', 'Это далеко')
) AS v(english, russian)
JOIN categories c ON c.name = 'Directions'
ON CONFLICT (english, russian, category_id) DO NOTHING;

-- Car Rental
INSERT INTO phrases (english, russian, category_id)
SELECT v.english, v.russian, c.id
FROM (
    VALUES
        ('I want to rent a car', 'Я хочу арендовать машину'),
        ('How much per day?', 'Сколько в день?'),
        ('Full insurance please', 'Полная страховка'),
        ('Where to return the car?', 'Где вернуть машину?'),
        ('Fuel is full', 'Бак полный')
) AS v(english, russian)
JOIN categories c ON c.name = 'Car Rental'
ON CONFLICT (english, russian, category_id) DO NOTHING;

-- Banking
INSERT INTO phrases (english, russian, category_id)
SELECT v.english, v.russian, c.id
FROM (
    VALUES
        ('I want to withdraw money', 'Хочу снять деньги'),
        ('Where is ATM?', 'Где банкомат?'),
        ('Can I pay by card?', 'Можно оплатить картой?'),
        ('Transaction failed', 'Операция не удалась'),
        ('Check my balance', 'Проверьте баланс')
) AS v(english, russian)
JOIN categories c ON c.name = 'Banking'
ON CONFLICT (english, russian, category_id) DO NOTHING;

-- Pharmacy
INSERT INTO phrases (english, russian, category_id)
SELECT v.english, v.russian, c.id
FROM (
    VALUES
        ('I need medicine', 'Мне нужно лекарство'),
        ('Do you have this?', 'У вас есть это?'),
        ('Take twice a day', 'Принимать дважды в день'),
        ('Any side effects?', 'Есть побочные эффекты?'),
        ('Without prescription', 'Без рецепта')
) AS v(english, russian)
JOIN categories c ON c.name = 'Pharmacy'
ON CONFLICT (english, russian, category_id) DO NOTHING;

-- Emergency
INSERT INTO phrases (english, russian, category_id)
SELECT v.english, v.russian, c.id
FROM (
    VALUES
        ('Call emergency', 'Вызовите экстренную службу'),
        ('I need help urgently', 'Мне срочно нужна помощь'),
        ('There is an accident', 'Произошла авария'),
        ('Send ambulance', 'Отправьте скорую'),
        ('Stay calm', 'Сохраняйте спокойствие')
) AS v(english, russian)
JOIN categories c ON c.name = 'Emergency'
ON CONFLICT (english, russian, category_id) DO NOTHING;

-- Work
INSERT INTO phrases (english, russian, category_id)
SELECT v.english, v.russian, c.id
FROM (
    VALUES
        ('I am at work', 'Я на работе'),
        ('Finish the task', 'Закончите задачу'),
        ('Send the report', 'Отправьте отчет'),
        ('Meeting starts now', 'Встреча начинается'),
        ('Good job', 'Хорошая работа')
) AS v(english, russian)
JOIN categories c ON c.name = 'Work'
ON CONFLICT (english, russian, category_id) DO NOTHING;

-- Office
INSERT INTO phrases (english, russian, category_id)
SELECT v.english, v.russian, c.id
FROM (
    VALUES
        ('Where is the office?', 'Где офис?'),
        ('Open the document', 'Откройте документ'),
        ('Print this file', 'Распечатайте файл'),
        ('Send email', 'Отправьте письмо'),
        ('Close the door', 'Закройте дверь')
) AS v(english, russian)
JOIN categories c ON c.name = 'Office'
ON CONFLICT (english, russian, category_id) DO NOTHING;

-- Meeting
INSERT INTO phrases (english, russian, category_id)
SELECT v.english, v.russian, c.id
FROM (
    VALUES
        ('Let us start meeting', 'Начнем встречу'),
        ('Any questions?', 'Есть вопросы?'),
        ('Speak louder please', 'Говорите громче'),
        ('I agree', 'Я согласен'),
        ('Meeting is over', 'Встреча окончена')
) AS v(english, russian)
JOIN categories c ON c.name = 'Meeting'
ON CONFLICT (english, russian, category_id) DO NOTHING;

-- Phone Calls
INSERT INTO phrases (english, russian, category_id)
SELECT v.english, v.russian, c.id
FROM (
    VALUES
        ('Can you hear me?', 'Вы меня слышите?'),
        ('Call me later', 'Позвоните позже'),
        ('Line is busy', 'Линия занята'),
        ('Wrong number', 'Неверный номер'),
        ('I will call back', 'Я перезвоню')
) AS v(english, russian)
JOIN categories c ON c.name = 'Phone Calls'
ON CONFLICT (english, russian, category_id) DO NOTHING;

-- Dating
INSERT INTO phrases (english, russian, category_id)
SELECT v.english, v.russian, c.id
FROM (
    VALUES
        ('Do you want to meet?', 'Хочешь встретиться?'),
        ('You look great', 'Ты отлично выглядишь'),
        ('Let’s go out', 'Давай сходим куда-нибудь'),
        ('I like you', 'Ты мне нравишься'),
        ('See you later', 'Увидимся позже')
) AS v(english, russian)
JOIN categories c ON c.name = 'Dating'
ON CONFLICT (english, russian, category_id) DO NOTHING;

-- Friends
INSERT INTO phrases (english, russian, category_id)
SELECT v.english, v.russian, c.id
FROM (
    VALUES
        ('How are you?', 'Как дела?'),
        ('Long time no see', 'Давно не виделись'),
        ('Let’s hang out', 'Давай погуляем'),
        ('Call me', 'Позвони мне'),
        ('Take care', 'Береги себя')
) AS v(english, russian)
JOIN categories c ON c.name = 'Friends'
ON CONFLICT (english, russian, category_id) DO NOTHING;

-- Family
INSERT INTO phrases (english, russian, category_id)
SELECT v.english, v.russian, c.id
FROM (
    VALUES
        ('This is my family', 'Это моя семья'),
        ('My parents are here', 'Мои родители здесь'),
        ('I have a brother', 'У меня есть брат'),
        ('We are together', 'Мы вместе'),
        ('Family is important', 'Семья важна')
) AS v(english, russian)
JOIN categories c ON c.name = 'Family'
ON CONFLICT (english, russian, category_id) DO NOTHING;

-- School
INSERT INTO phrases (english, russian, category_id)
SELECT v.english, v.russian, c.id
FROM (
    VALUES
        ('I am a student', 'Я студент'),
        ('Where is the classroom?', 'Где класс?'),
        ('Open your book', 'Откройте книгу'),
        ('Do your homework', 'Сделайте домашку'),
        ('Lesson is over', 'Урок закончен')
) AS v(english, russian)
JOIN categories c ON c.name = 'School'
ON CONFLICT (english, russian, category_id) DO NOTHING;

-- University
INSERT INTO phrases (english, russian, category_id)
SELECT v.english, v.russian, c.id
FROM (
    VALUES
        ('I study here', 'Я учусь здесь'),
        ('Where is the lecture hall?', 'Где аудитория?'),
        ('Submit your work', 'Сдайте работу'),
        ('Exam is tomorrow', 'Экзамен завтра'),
        ('Good luck', 'Удачи')
) AS v(english, russian)
JOIN categories c ON c.name = 'University'
ON CONFLICT (english, russian, category_id) DO NOTHING;

-- Programming
INSERT INTO phrases (english, russian, category_id)
SELECT v.english, v.russian, c.id
FROM (
    VALUES
        ('Run the code', 'Запусти код'),
        ('Fix the bug', 'Исправь ошибку'),
        ('Write function', 'Напиши функцию'),
        ('Check the output', 'Проверь вывод'),
        ('It works', 'Это работает')
) AS v(english, russian)
JOIN categories c ON c.name = 'Programming'
ON CONFLICT (english, russian, category_id) DO NOTHING;

-- DevOps
INSERT INTO phrases (english, russian, category_id)
SELECT v.english, v.russian, c.id
FROM (
    VALUES
        ('Deploy the app', 'Разверни приложение'),
        ('Check logs', 'Проверь логи'),
        ('Restart service', 'Перезапусти сервис'),
        ('Build container', 'Собери контейнер'),
        ('Everything is stable', 'Все стабильно')
) AS v(english, russian)
JOIN categories c ON c.name = 'DevOps'
ON CONFLICT (english, russian, category_id) DO NOTHING;

-- Cybersecurity
INSERT INTO phrases (english, russian, category_id)
SELECT v.english, v.russian, c.id
FROM (
    VALUES
        ('System is secure', 'Система защищена'),
        ('Check vulnerability', 'Проверь уязвимость'),
        ('Run scan', 'Запусти сканирование'),
        ('Access denied', 'Доступ запрещен'),
        ('Firewall is active', 'Фаервол активен')
) AS v(english, russian)
JOIN categories c ON c.name = 'Cybersecurity'
ON CONFLICT (english, russian, category_id) DO NOTHING;

-- Hacking
INSERT INTO phrases (english, russian, category_id)
SELECT v.english, v.russian, c.id
FROM (
    VALUES
        ('Start attack', 'Начать атаку'),
        ('Target found', 'Цель найдена'),
        ('Exploit works', 'Эксплойт работает'),
        ('Scan network', 'Сканируй сеть'),
        ('Access gained', 'Доступ получен')
) AS v(english, russian)
JOIN categories c ON c.name = 'Hacking'
ON CONFLICT (english, russian, category_id) DO NOTHING;

-- Movies
INSERT INTO phrases (english, russian, category_id)
SELECT v.english, v.russian, c.id
FROM (
    VALUES
        ('Let’s watch a movie', 'Давай посмотрим фильм'),
        ('This is interesting', 'Это интересно'),
        ('I like this scene', 'Мне нравится сцена'),
        ('Who is this actor?', 'Кто этот актер?'),
        ('The movie is great', 'Фильм отличный')
) AS v(english, russian)
JOIN categories c ON c.name = 'Movies'
ON CONFLICT (english, russian, category_id) DO NOTHING;

-- Swimming Pool
INSERT INTO phrases (english, russian, category_id)
SELECT v.english, v.russian, c.id
FROM (
    VALUES
        ('The pool is open', 'Бассейн открыт'),
        ('Water is cold', 'Вода холодная'),
        ('Do not jump here', 'Здесь нельзя прыгать'),
        ('Where is the shower?', 'Где душ?'),
        ('Swim carefully', 'Плавайте осторожно')
) AS v(english, russian)
JOIN categories c ON c.name = 'Swimming Pool'
ON CONFLICT (english, russian, category_id) DO NOTHING;

-- Beach
INSERT INTO phrases (english, russian, category_id)
SELECT v.english, v.russian, c.id
FROM (
    VALUES
        ('Let’s go to the beach', 'Пойдем на пляж'),
        ('The sea is warm', 'Море теплое'),
        ('Big waves today', 'Сегодня большие волны'),
        ('I need sunscreen', 'Мне нужен крем от солнца'),
        ('Relax and enjoy', 'Расслабься и отдыхай')
) AS v(english, russian)
JOIN categories c ON c.name = 'Beach'
ON CONFLICT (english, russian, category_id) DO NOTHING;

-- Mountains
INSERT INTO phrases (english, russian, category_id)
SELECT v.english, v.russian, c.id
FROM (
    VALUES
        ('Let’s climb the mountain', 'Давай поднимемся в горы'),
        ('The view is amazing', 'Вид потрясающий'),
        ('Be careful here', 'Будь осторожен здесь'),
        ('It is very high', 'Очень высоко'),
        ('We reached the top', 'Мы достигли вершины')
) AS v(english, russian)
JOIN categories c ON c.name = 'Mountains'
ON CONFLICT (english, russian, category_id) DO NOTHING;

-- Camping
INSERT INTO phrases (english, russian, category_id)
SELECT v.english, v.russian, c.id
FROM (
    VALUES
        ('Set up the tent', 'Поставь палатку'),
        ('Make a fire', 'Разожги костер'),
        ('It is cold at night', 'Ночью холодно'),
        ('Cook some food', 'Приготовь еду'),
        ('Good night', 'Спокойной ночи')
) AS v(english, russian)
JOIN categories c ON c.name = 'Camping'
ON CONFLICT (english, russian, category_id) DO NOTHING;

-- Fishing
INSERT INTO phrases (english, russian, category_id)
SELECT v.english, v.russian, c.id
FROM (
    VALUES
        ('Let’s go fishing', 'Пойдем на рыбалку'),
        ('I caught a fish', 'Я поймал рыбу'),
        ('Use this bait', 'Используй наживку'),
        ('The fish is big', 'Рыба большая'),
        ('Try again', 'Попробуй снова')
) AS v(english, russian)
JOIN categories c ON c.name = 'Fishing'
ON CONFLICT (english, russian, category_id) DO NOTHING;

-- Hunting
INSERT INTO phrases (english, russian, category_id)
SELECT v.english, v.russian, c.id
FROM (
    VALUES
        ('Stay quiet', 'Тихо'),
        ('Follow the tracks', 'Следуй по следам'),
        ('Wait here', 'Жди здесь'),
        ('Take the shot', 'Стреляй'),
        ('Target is far', 'Цель далеко')
) AS v(english, russian)
JOIN categories c ON c.name = 'Hunting'
ON CONFLICT (english, russian, category_id) DO NOTHING;

-- Gym
INSERT INTO phrases (english, russian, category_id)
SELECT v.english, v.russian, c.id
FROM (
    VALUES
        ('Start your workout', 'Начни тренировку'),
        ('Lift heavier', 'Подними тяжелее'),
        ('Take a break', 'Сделай перерыв'),
        ('Good form', 'Хорошая техника'),
        ('Finish strong', 'Заверши мощно')
) AS v(english, russian)
JOIN categories c ON c.name = 'Gym'
ON CONFLICT (english, russian, category_id) DO NOTHING;

-- Yoga
INSERT INTO phrases (english, russian, category_id)
SELECT v.english, v.russian, c.id
FROM (
    VALUES
        ('Take a deep breath', 'Сделай глубокий вдох'),
        ('Relax your body', 'Расслабь тело'),
        ('Hold the position', 'Держи позу'),
        ('Focus on breathing', 'Сконцентрируйся на дыхании'),
        ('Feel the balance', 'Почувствуй баланс')
) AS v(english, russian)
JOIN categories c ON c.name = 'Yoga'
ON CONFLICT (english, russian, category_id) DO NOTHING;

-- Meditation
INSERT INTO phrases (english, russian, category_id)
SELECT v.english, v.russian, c.id
FROM (
    VALUES
        ('Close your eyes', 'Закрой глаза'),
        ('Clear your mind', 'Очисти разум'),
        ('Stay calm', 'Оставайся спокойным'),
        ('Focus on breath', 'Сконцентрируйся на дыхании'),
        ('Be present', 'Будь в моменте')
) AS v(english, russian)
JOIN categories c ON c.name = 'Meditation'
ON CONFLICT (english, russian, category_id) DO NOTHING;

-- Pets
INSERT INTO phrases (english, russian, category_id)
SELECT v.english, v.russian, c.id
FROM (
    VALUES
        ('Feed the pet', 'Покорми питомца'),
        ('Take a walk', 'Пойдем гулять'),
        ('Play with me', 'Поиграй со мной'),
        ('Go home', 'Иди домой'),
        ('Good pet', 'Хороший питомец')
) AS v(english, russian)
JOIN categories c ON c.name = 'Pets'
ON CONFLICT (english, russian, category_id) DO NOTHING;
