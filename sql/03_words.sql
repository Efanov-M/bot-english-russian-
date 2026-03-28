-- =========================
-- Categories required for words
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
('Park'),
('Zoo'),
('Library'),
('School'),
('University'),
('Office'),
('Post Office'),
('Embassy'),
('Consulate'),
('Car Rental'),
('Gas Station'),
('Parking'),
('Highway'),
('Border Control'),
('Customs'),
('Emergency'),
('Doctor'),
('Dentist'),
('Hairdresser'),
('Spa'),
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
-- Airport
-- =========================
INSERT INTO words (english, russian, category_id)
SELECT v.english, v.russian, c.id
FROM (
    VALUES
        ('airport', 'аэропорт'),
        ('ticket', 'билет'),
        ('passport', 'паспорт'),
        ('flight', 'рейс'),
        ('gate', 'выход на посадку'),
        ('boarding', 'посадка'),
        ('luggage', 'багаж'),
        ('check-in', 'регистрация'),
        ('security', 'контроль безопасности'),
        ('terminal', 'терминал'),
        ('departure', 'вылет'),
        ('arrival', 'прилет'),
        ('delay', 'задержка'),
        ('boarding pass', 'посадочный талон'),
        ('customs', 'таможня')
) AS v(english, russian)
JOIN categories c ON c.name = 'Airport'
ON CONFLICT (english, russian) DO NOTHING;

-- =========================
-- Hotel
-- =========================
INSERT INTO words (english, russian, category_id)
SELECT v.english, v.russian, c.id
FROM (
    VALUES
        ('hotel', 'отель'),
        ('room', 'номер'),
        ('reservation', 'бронь'),
        ('key', 'ключ'),
        ('reception', 'ресепшн'),
        ('check-in', 'заселение'),
        ('check-out', 'выезд'),
        ('lobby', 'лобби'),
        ('elevator', 'лифт'),
        ('floor', 'этаж'),
        ('towel', 'полотенце'),
        ('bed', 'кровать'),
        ('bathroom', 'ванная'),
        ('cleaning', 'уборка'),
        ('wifi', 'вайфай')
) AS v(english, russian)
JOIN categories c ON c.name = 'Hotel'
ON CONFLICT (english, russian) DO NOTHING;

-- =========================
-- Restaurant
-- =========================
INSERT INTO words (english, russian, category_id)
SELECT v.english, v.russian, c.id
FROM (
    VALUES
        ('restaurant', 'ресторан'),
        ('menu', 'меню'),
        ('table', 'стол'),
        ('waiter', 'официант'),
        ('bill', 'счет'),
        ('order', 'заказ'),
        ('dish', 'блюдо'),
        ('drink', 'напиток'),
        ('water', 'вода'),
        ('wine', 'вино'),
        ('beer', 'пиво'),
        ('dessert', 'десерт'),
        ('tip', 'чаевые'),
        ('reservation', 'бронь'),
        ('kitchen', 'кухня')
) AS v(english, russian)
JOIN categories c ON c.name = 'Restaurant'
ON CONFLICT (english, russian) DO NOTHING;

-- =========================
-- Taxi
-- =========================
INSERT INTO words (english, russian, category_id)
SELECT v.english, v.russian, c.id
FROM (
    VALUES
        ('taxi', 'такси'),
        ('driver', 'водитель'),
        ('fare', 'стоимость'),
        ('destination', 'место назначения'),
        ('route', 'маршрут'),
        ('traffic', 'трафик'),
        ('stop', 'остановка'),
        ('turn left', 'налево'),
        ('turn right', 'направо'),
        ('straight', 'прямо'),
        ('fast', 'быстро'),
        ('slow', 'медленно'),
        ('payment', 'оплата'),
        ('cash', 'наличные'),
        ('card', 'карта')
) AS v(english, russian)
JOIN categories c ON c.name = 'Taxi'
ON CONFLICT (english, russian) DO NOTHING;

-- =========================
-- Train
-- =========================
INSERT INTO words (english, russian, category_id)
SELECT v.english, v.russian, c.id
FROM (
    VALUES
        ('train', 'поезд'),
        ('station', 'станция'),
        ('platform', 'платформа'),
        ('ticket', 'билет'),
        ('seat', 'место'),
        ('carriage', 'вагон'),
        ('schedule', 'расписание'),
        ('departure', 'отправление'),
        ('arrival', 'прибытие'),
        ('delay', 'задержка'),
        ('conductor', 'проводник'),
        ('window', 'окно'),
        ('luggage', 'багаж'),
        ('trip', 'поездка'),
        ('railway', 'железная дорога')
) AS v(english, russian)
JOIN categories c ON c.name = 'Train'
ON CONFLICT (english, russian) DO NOTHING;

-- =========================
-- Bus
-- =========================
INSERT INTO words (english, russian, category_id)
SELECT v.english, v.russian, c.id
FROM (
    VALUES
        ('bus', 'автобус'),
        ('stop', 'остановка'),
        ('route', 'маршрут'),
        ('driver', 'водитель'),
        ('ticket', 'билет'),
        ('passenger', 'пассажир'),
        ('seat', 'место'),
        ('door', 'дверь'),
        ('window', 'окно'),
        ('fare', 'оплата'),
        ('schedule', 'расписание'),
        ('delay', 'задержка'),
        ('crowd', 'толпа'),
        ('station', 'станция'),
        ('trip', 'поездка')
) AS v(english, russian)
JOIN categories c ON c.name = 'Bus'
ON CONFLICT (english, russian) DO NOTHING;

-- =========================
-- Shopping
-- =========================
INSERT INTO words (english, russian, category_id)
SELECT v.english, v.russian, c.id
FROM (
    VALUES
        ('shop', 'магазин'),
        ('price', 'цена'),
        ('discount', 'скидка'),
        ('cash', 'наличные'),
        ('card', 'карта'),
        ('receipt', 'чек'),
        ('bag', 'пакет'),
        ('size', 'размер'),
        ('color', 'цвет'),
        ('try on', 'примерить'),
        ('buy', 'купить'),
        ('sell', 'продавать'),
        ('expensive', 'дорого'),
        ('cheap', 'дешево'),
        ('customer', 'покупатель')
) AS v(english, russian)
JOIN categories c ON c.name = 'Shopping'
ON CONFLICT (english, russian) DO NOTHING;

-- =========================
-- Hospital
-- =========================
INSERT INTO words (english, russian, category_id)
SELECT v.english, v.russian, c.id
FROM (
    VALUES
        ('hospital', 'больница'),
        ('doctor', 'врач'),
        ('nurse', 'медсестра'),
        ('medicine', 'лекарство'),
        ('pain', 'боль'),
        ('fever', 'температура'),
        ('headache', 'головная боль'),
        ('appointment', 'прием'),
        ('treatment', 'лечение'),
        ('emergency', 'экстренно'),
        ('ambulance', 'скорая помощь'),
        ('injury', 'травма'),
        ('pill', 'таблетка'),
        ('prescription', 'рецепт'),
        ('pharmacy', 'аптека')
) AS v(english, russian)
JOIN categories c ON c.name = 'Hospital'
ON CONFLICT (english, russian) DO NOTHING;

-- =========================
-- Police
-- =========================
INSERT INTO words (english, russian, category_id)
SELECT v.english, v.russian, c.id
FROM (
    VALUES
        ('police', 'полиция'),
        ('officer', 'офицер'),
        ('crime', 'преступление'),
        ('report', 'заявление'),
        ('help', 'помощь'),
        ('lost', 'потерянный'),
        ('stolen', 'украденный'),
        ('passport', 'паспорт'),
        ('ID', 'документ'),
        ('arrest', 'арест'),
        ('law', 'закон'),
        ('fine', 'штраф'),
        ('station', 'участок'),
        ('investigation', 'расследование'),
        ('witness', 'свидетель')
) AS v(english, russian)
JOIN categories c ON c.name = 'Police'
ON CONFLICT (english, russian) DO NOTHING;

-- =========================
-- Internet
-- =========================
INSERT INTO words (english, russian, category_id)
SELECT v.english, v.russian, c.id
FROM (
    VALUES
        ('internet', 'интернет'),
        ('wifi', 'вайфай'),
        ('password', 'пароль'),
        ('connection', 'соединение'),
        ('signal', 'сигнал'),
        ('router', 'роутер'),
        ('network', 'сеть'),
        ('browser', 'браузер'),
        ('download', 'скачать'),
        ('upload', 'загрузить'),
        ('online', 'онлайн'),
        ('offline', 'офлайн'),
        ('slow', 'медленный'),
        ('fast', 'быстрый'),
        ('disconnect', 'отключить')
) AS v(english, russian)
JOIN categories c ON c.name = 'Internet'
ON CONFLICT (english, russian) DO NOTHING;

-- =========================
-- Park
-- =========================
INSERT INTO words (english, russian, category_id)
SELECT v.english, v.russian, c.id
FROM (
    VALUES
        ('park', 'парк'),
        ('tree', 'дерево'),
        ('grass', 'трава'),
        ('bench', 'скамейка'),
        ('path', 'дорожка'),
        ('lake', 'озеро'),
        ('pond', 'пруд'),
        ('flower', 'цветок'),
        ('playground', 'детская площадка'),
        ('dog', 'собака'),
        ('walk', 'прогулка'),
        ('run', 'бег'),
        ('shade', 'тень'),
        ('picnic', 'пикник'),
        ('fountain', 'фонтан')
) AS v(english, russian)
JOIN categories c ON c.name = 'Park'
ON CONFLICT (english, russian) DO NOTHING;

-- =========================
-- Zoo
-- =========================
INSERT INTO words (english, russian, category_id)
SELECT v.english, v.russian, c.id
FROM (
    VALUES
        ('zoo', 'зоопарк'),
        ('animal', 'животное'),
        ('lion', 'лев'),
        ('tiger', 'тигр'),
        ('elephant', 'слон'),
        ('giraffe', 'жираф'),
        ('monkey', 'обезьяна'),
        ('bird', 'птица'),
        ('cage', 'клетка'),
        ('keeper', 'смотритель'),
        ('feed', 'кормить'),
        ('exhibit', 'вольер'),
        ('ticket', 'билет'),
        ('map', 'карта'),
        ('visit', 'посещение')
) AS v(english, russian)
JOIN categories c ON c.name = 'Zoo'
ON CONFLICT (english, russian) DO NOTHING;

-- =========================
-- Library
-- =========================
INSERT INTO words (english, russian, category_id)
SELECT v.english, v.russian, c.id
FROM (
    VALUES
        ('library', 'библиотека'),
        ('book', 'книга'),
        ('author', 'автор'),
        ('title', 'название'),
        ('shelf', 'полка'),
        ('borrow', 'брать (взаймы)'),
        ('return', 'возвращать'),
        ('reader', 'читатель'),
        ('catalog', 'каталог'),
        ('quiet', 'тишина'),
        ('desk', 'стойка'),
        ('card', 'карта читателя'),
        ('section', 'раздел'),
        ('novel', 'роман'),
        ('magazine', 'журнал')
) AS v(english, russian)
JOIN categories c ON c.name = 'Library'
ON CONFLICT (english, russian) DO NOTHING;

-- =========================
-- School
-- =========================
INSERT INTO words (english, russian, category_id)
SELECT v.english, v.russian, c.id
FROM (
    VALUES
        ('school', 'школа'),
        ('student', 'ученик'),
        ('teacher', 'учитель'),
        ('classroom', 'класс'),
        ('lesson', 'урок'),
        ('homework', 'домашнее задание'),
        ('subject', 'предмет'),
        ('test', 'тест'),
        ('grade', 'оценка'),
        ('schedule', 'расписание'),
        ('break', 'перемена'),
        ('exam', 'экзамен'),
        ('board', 'доска'),
        ('desk', 'парта'),
        ('bell', 'звонок')
) AS v(english, russian)
JOIN categories c ON c.name = 'School'
ON CONFLICT (english, russian) DO NOTHING;

-- =========================
-- University
-- =========================
INSERT INTO words (english, russian, category_id)
SELECT v.english, v.russian, c.id
FROM (
    VALUES
        ('university', 'университет'),
        ('student', 'студент'),
        ('professor', 'профессор'),
        ('lecture', 'лекция'),
        ('seminar', 'семинар'),
        ('course', 'курс'),
        ('degree', 'степень'),
        ('faculty', 'факультет'),
        ('campus', 'кампус'),
        ('library', 'библиотека'),
        ('exam', 'экзамен'),
        ('assignment', 'задание'),
        ('research', 'исследование'),
        ('lab', 'лаборатория'),
        ('schedule', 'расписание')
) AS v(english, russian)
JOIN categories c ON c.name = 'University'
ON CONFLICT (english, russian) DO NOTHING;

-- =========================
-- Office
-- =========================
INSERT INTO words (english, russian, category_id)
SELECT v.english, v.russian, c.id
FROM (
    VALUES
        ('office', 'офис'),
        ('employee', 'сотрудник'),
        ('manager', 'менеджер'),
        ('meeting', 'встреча'),
        ('desk', 'стол'),
        ('computer', 'компьютер'),
        ('email', 'почта'),
        ('report', 'отчет'),
        ('task', 'задача'),
        ('project', 'проект'),
        ('deadline', 'дедлайн'),
        ('call', 'звонок'),
        ('document', 'документ'),
        ('printer', 'принтер'),
        ('schedule', 'расписание')
) AS v(english, russian)
JOIN categories c ON c.name = 'Office'
ON CONFLICT (english, russian) DO NOTHING;

-- =========================
-- Post Office
-- =========================
INSERT INTO words (english, russian, category_id)
SELECT v.english, v.russian, c.id
FROM (
    VALUES
        ('post office', 'почта'),
        ('letter', 'письмо'),
        ('parcel', 'посылка'),
        ('stamp', 'марка'),
        ('envelope', 'конверт'),
        ('send', 'отправить'),
        ('receive', 'получить'),
        ('address', 'адрес'),
        ('delivery', 'доставка'),
        ('tracking', 'отслеживание'),
        ('queue', 'очередь'),
        ('counter', 'окно'),
        ('signature', 'подпись'),
        ('express', 'экспресс'),
        ('package', 'пакет')
) AS v(english, russian)
JOIN categories c ON c.name = 'Post Office'
ON CONFLICT (english, russian) DO NOTHING;

-- =========================
-- Embassy
-- =========================
INSERT INTO words (english, russian, category_id)
SELECT v.english, v.russian, c.id
FROM (
    VALUES
        ('embassy', 'посольство'),
        ('visa', 'виза'),
        ('passport', 'паспорт'),
        ('application', 'заявление'),
        ('appointment', 'запись'),
        ('document', 'документ'),
        ('interview', 'собеседование'),
        ('consul', 'консул'),
        ('citizen', 'гражданин'),
        ('foreign', 'иностранный'),
        ('permit', 'разрешение'),
        ('entry', 'въезд'),
        ('exit', 'выезд'),
        ('form', 'форма'),
        ('approval', 'одобрение')
) AS v(english, russian)
JOIN categories c ON c.name = 'Embassy'
ON CONFLICT (english, russian) DO NOTHING;

-- =========================
-- Consulate
-- =========================
INSERT INTO words (english, russian, category_id)
SELECT v.english, v.russian, c.id
FROM (
    VALUES
        ('consulate', 'консульство'),
        ('consul', 'консул'),
        ('document', 'документ'),
        ('visa', 'виза'),
        ('passport', 'паспорт'),
        ('service', 'услуга'),
        ('application', 'заявление'),
        ('appointment', 'запись'),
        ('support', 'поддержка'),
        ('citizen', 'гражданин'),
        ('legal', 'юридический'),
        ('help', 'помощь'),
        ('issue', 'выдача'),
        ('travel', 'путешествие'),
        ('information', 'информация')
) AS v(english, russian)
JOIN categories c ON c.name = 'Consulate'
ON CONFLICT (english, russian) DO NOTHING;

-- =========================
-- Car Rental
-- =========================
INSERT INTO words (english, russian, category_id)
SELECT v.english, v.russian, c.id
FROM (
    VALUES
        ('car rental', 'аренда авто'),
        ('car', 'машина'),
        ('rent', 'арендовать'),
        ('driver', 'водитель'),
        ('license', 'права'),
        ('insurance', 'страховка'),
        ('deposit', 'залог'),
        ('contract', 'договор'),
        ('fuel', 'топливо'),
        ('price', 'цена'),
        ('return', 'возврат'),
        ('pickup', 'получение'),
        ('damage', 'повреждение'),
        ('mileage', 'пробег'),
        ('key', 'ключ')
) AS v(english, russian)
JOIN categories c ON c.name = 'Car Rental'
ON CONFLICT (english, russian) DO NOTHING;

-- =========================
-- Gas Station
-- =========================
INSERT INTO words (english, russian, category_id)
SELECT v.english, v.russian, c.id
FROM (
    VALUES
        ('gas station', 'заправка'),
        ('fuel', 'топливо'),
        ('petrol', 'бензин'),
        ('diesel', 'дизель'),
        ('pump', 'колонка'),
        ('nozzle', 'пистолет'),
        ('tank', 'бак'),
        ('fill up', 'заправить'),
        ('price', 'цена'),
        ('liter', 'литр'),
        ('payment', 'оплата'),
        ('cash', 'наличные'),
        ('card', 'карта'),
        ('receipt', 'чек'),
        ('service', 'сервис')
) AS v(english, russian)
JOIN categories c ON c.name = 'Gas Station'
ON CONFLICT (english, russian) DO NOTHING;

-- =========================
-- Parking
-- =========================
INSERT INTO words (english, russian, category_id)
SELECT v.english, v.russian, c.id
FROM (
    VALUES
        ('parking', 'парковка'),
        ('space', 'место'),
        ('ticket', 'талон'),
        ('pay', 'оплатить'),
        ('hour', 'час'),
        ('zone', 'зона'),
        ('garage', 'паркинг'),
        ('entry', 'въезд'),
        ('exit', 'выезд'),
        ('barrier', 'шлагбаум'),
        ('fine', 'штраф'),
        ('permit', 'разрешение'),
        ('spot', 'место'),
        ('sign', 'знак'),
        ('car', 'машина')
) AS v(english, russian)
JOIN categories c ON c.name = 'Parking'
ON CONFLICT (english, russian) DO NOTHING;

-- =========================
-- Highway
-- =========================
INSERT INTO words (english, russian, category_id)
SELECT v.english, v.russian, c.id
FROM (
    VALUES
        ('highway', 'шоссе'),
        ('road', 'дорога'),
        ('lane', 'полоса'),
        ('speed', 'скорость'),
        ('limit', 'ограничение'),
        ('sign', 'знак'),
        ('exit', 'съезд'),
        ('entry', 'въезд'),
        ('traffic', 'трафик'),
        ('jam', 'пробка'),
        ('bridge', 'мост'),
        ('tunnel', 'туннель'),
        ('turn', 'поворот'),
        ('straight', 'прямо'),
        ('direction', 'направление')
) AS v(english, russian)
JOIN categories c ON c.name = 'Highway'
ON CONFLICT (english, russian) DO NOTHING;

-- =========================
-- Border Control
-- =========================
INSERT INTO words (english, russian, category_id)
SELECT v.english, v.russian, c.id
FROM (
    VALUES
        ('border', 'граница'),
        ('control', 'контроль'),
        ('passport', 'паспорт'),
        ('visa', 'виза'),
        ('check', 'проверка'),
        ('entry', 'въезд'),
        ('exit', 'выезд'),
        ('stamp', 'штамп'),
        ('officer', 'офицер'),
        ('document', 'документ'),
        ('queue', 'очередь'),
        ('inspection', 'осмотр'),
        ('permit', 'разрешение'),
        ('crossing', 'переход'),
        ('travel', 'путешествие')
) AS v(english, russian)
JOIN categories c ON c.name = 'Border Control'
ON CONFLICT (english, russian) DO NOTHING;

-- =========================
-- Customs
-- =========================
INSERT INTO words (english, russian, category_id)
SELECT v.english, v.russian, c.id
FROM (
    VALUES
        ('customs', 'таможня'),
        ('declare', 'декларировать'),
        ('goods', 'товары'),
        ('duty', 'пошлина'),
        ('tax', 'налог'),
        ('limit', 'лимит'),
        ('baggage', 'багаж'),
        ('inspection', 'проверка'),
        ('officer', 'офицер'),
        ('prohibited', 'запрещено'),
        ('allowed', 'разрешено'),
        ('form', 'форма'),
        ('value', 'стоимость'),
        ('receipt', 'чек'),
        ('import', 'импорт')
) AS v(english, russian)
JOIN categories c ON c.name = 'Customs'
ON CONFLICT (english, russian) DO NOTHING;

-- =========================
-- Emergency
-- =========================
INSERT INTO words (english, russian, category_id)
SELECT v.english, v.russian, c.id
FROM (
    VALUES
        ('emergency', 'экстренно'),
        ('help', 'помощь'),
        ('call', 'звонок'),
        ('ambulance', 'скорая'),
        ('fire', 'пожар'),
        ('police', 'полиция'),
        ('danger', 'опасность'),
        ('injury', 'травма'),
        ('accident', 'авария'),
        ('urgent', 'срочно'),
        ('safe', 'безопасно'),
        ('alert', 'сигнал'),
        ('rescue', 'спасение'),
        ('first aid', 'первая помощь'),
        ('hospital', 'больница')
) AS v(english, russian)
JOIN categories c ON c.name = 'Emergency'
ON CONFLICT (english, russian) DO NOTHING;

-- =========================
-- Doctor
-- =========================
INSERT INTO words (english, russian, category_id)
SELECT v.english, v.russian, c.id
FROM (
    VALUES
        ('doctor', 'врач'),
        ('patient', 'пациент'),
        ('appointment', 'прием'),
        ('symptom', 'симптом'),
        ('diagnosis', 'диагноз'),
        ('treatment', 'лечение'),
        ('medicine', 'лекарство'),
        ('checkup', 'осмотр'),
        ('prescription', 'рецепт'),
        ('pain', 'боль'),
        ('fever', 'температура'),
        ('test', 'анализ'),
        ('result', 'результат'),
        ('clinic', 'клиника'),
        ('health', 'здоровье')
) AS v(english, russian)
JOIN categories c ON c.name = 'Doctor'
ON CONFLICT (english, russian) DO NOTHING;

-- =========================
-- Dentist
-- =========================
INSERT INTO words (english, russian, category_id)
SELECT v.english, v.russian, c.id
FROM (
    VALUES
        ('dentist', 'стоматолог'),
        ('tooth', 'зуб'),
        ('pain', 'боль'),
        ('cavity', 'кариес'),
        ('filling', 'пломба'),
        ('cleaning', 'чистка'),
        ('appointment', 'прием'),
        ('clinic', 'клиника'),
        ('drill', 'сверло'),
        ('gum', 'десна'),
        ('brush', 'чистить'),
        ('floss', 'нить'),
        ('treatment', 'лечение'),
        ('checkup', 'осмотр'),
        ('smile', 'улыбка')
) AS v(english, russian)
JOIN categories c ON c.name = 'Dentist'
ON CONFLICT (english, russian) DO NOTHING;

-- =========================
-- Hairdresser
-- =========================
INSERT INTO words (english, russian, category_id)
SELECT v.english, v.russian, c.id
FROM (
    VALUES
        ('hairdresser', 'парикмахер'),
        ('hair', 'волосы'),
        ('cut', 'стричь'),
        ('style', 'укладка'),
        ('wash', 'мыть'),
        ('dry', 'сушить'),
        ('color', 'красить'),
        ('short', 'коротко'),
        ('long', 'длинно'),
        ('trim', 'подровнять'),
        ('appointment', 'запись'),
        ('salon', 'салон'),
        ('mirror', 'зеркало'),
        ('comb', 'расческа'),
        ('scissors', 'ножницы')
) AS v(english, russian)
JOIN categories c ON c.name = 'Hairdresser'
ON CONFLICT (english, russian) DO NOTHING;

-- =========================
-- Spa
-- =========================
INSERT INTO words (english, russian, category_id)
SELECT v.english, v.russian, c.id
FROM (
    VALUES
        ('spa', 'спа'),
        ('relax', 'расслабиться'),
        ('massage', 'массаж'),
        ('sauna', 'сауна'),
        ('steam', 'пар'),
        ('pool', 'бассейн'),
        ('treatment', 'процедура'),
        ('skin', 'кожа'),
        ('oil', 'масло'),
        ('therapy', 'терапия'),
        ('appointment', 'запись'),
        ('room', 'комната'),
        ('towel', 'полотенце'),
        ('water', 'вода'),
        ('rest', 'отдых')
) AS v(english, russian)
JOIN categories c ON c.name = 'Spa'
ON CONFLICT (english, russian) DO NOTHING;

-- =========================
-- Swimming Pool
-- =========================
INSERT INTO words (english, russian, category_id)
SELECT v.english, v.russian, c.id
FROM (
    VALUES
        ('pool', 'бассейн'),
        ('water', 'вода'),
        ('swim', 'плавать'),
        ('lane', 'дорожка'),
        ('deep', 'глубокий'),
        ('shallow', 'мелкий'),
        ('lifeguard', 'спасатель'),
        ('towel', 'полотенце'),
        ('locker', 'шкафчик'),
        ('shower', 'душ'),
        ('goggles', 'очки'),
        ('cap', 'шапочка'),
        ('float', 'поплавок'),
        ('jump', 'прыгать'),
        ('clean', 'чистый')
) AS v(english, russian)
JOIN categories c ON c.name = 'Swimming Pool'
ON CONFLICT (english, russian) DO NOTHING;

-- =========================
-- Beach
-- =========================
INSERT INTO words (english, russian, category_id)
SELECT v.english, v.russian, c.id
FROM (
    VALUES
        ('beach', 'пляж'),
        ('sand', 'песок'),
        ('sea', 'море'),
        ('wave', 'волна'),
        ('sun', 'солнце'),
        ('umbrella', 'зонт'),
        ('towel', 'полотенце'),
        ('swim', 'плавать'),
        ('relax', 'отдыхать'),
        ('shell', 'ракушка'),
        ('shore', 'берег'),
        ('hot', 'жарко'),
        ('cold', 'холодно'),
        ('drink', 'напиток'),
        ('vacation', 'отпуск')
) AS v(english, russian)
JOIN categories c ON c.name = 'Beach'
ON CONFLICT (english, russian) DO NOTHING;

-- =========================
-- Mountains
-- =========================
INSERT INTO words (english, russian, category_id)
SELECT v.english, v.russian, c.id
FROM (
    VALUES
        ('mountain', 'гора'),
        ('hill', 'холм'),
        ('climb', 'подниматься'),
        ('peak', 'вершина'),
        ('trail', 'тропа'),
        ('forest', 'лес'),
        ('rock', 'скала'),
        ('view', 'вид'),
        ('cold', 'холодно'),
        ('snow', 'снег'),
        ('wind', 'ветер'),
        ('camp', 'лагерь'),
        ('tent', 'палатка'),
        ('hike', 'поход'),
        ('nature', 'природа')
) AS v(english, russian)
JOIN categories c ON c.name = 'Mountains'
ON CONFLICT (english, russian) DO NOTHING;

-- =========================
-- Camping
-- =========================
INSERT INTO words (english, russian, category_id)
SELECT v.english, v.russian, c.id
FROM (
    VALUES
        ('camping', 'кемпинг'),
        ('tent', 'палатка'),
        ('fire', 'костер'),
        ('wood', 'дрова'),
        ('sleep', 'спать'),
        ('bag', 'мешок'),
        ('lamp', 'лампа'),
        ('night', 'ночь'),
        ('cook', 'готовить'),
        ('food', 'еда'),
        ('drink', 'пить'),
        ('river', 'река'),
        ('forest', 'лес'),
        ('insect', 'насекомое'),
        ('outdoor', 'на улице')
) AS v(english, russian)
JOIN categories c ON c.name = 'Camping'
ON CONFLICT (english, russian) DO NOTHING;

-- =========================
-- Fishing
-- =========================
INSERT INTO words (english, russian, category_id)
SELECT v.english, v.russian, c.id
FROM (
    VALUES
        ('fishing', 'рыбалка'),
        ('fish', 'рыба'),
        ('rod', 'удочка'),
        ('hook', 'крючок'),
        ('bait', 'наживка'),
        ('line', 'леска'),
        ('catch', 'ловить'),
        ('water', 'вода'),
        ('lake', 'озеро'),
        ('river', 'река'),
        ('boat', 'лодка'),
        ('net', 'сеть'),
        ('big', 'большой'),
        ('small', 'маленький'),
        ('fresh', 'свежий')
) AS v(english, russian)
JOIN categories c ON c.name = 'Fishing'
ON CONFLICT (english, russian) DO NOTHING;

-- =========================
-- Hunting
-- =========================
INSERT INTO words (english, russian, category_id)
SELECT v.english, v.russian, c.id
FROM (
    VALUES
        ('hunting', 'охота'),
        ('animal', 'животное'),
        ('gun', 'ружье'),
        ('shot', 'выстрел'),
        ('track', 'след'),
        ('forest', 'лес'),
        ('hide', 'прятаться'),
        ('aim', 'целиться'),
        ('target', 'цель'),
        ('wild', 'дикий'),
        ('hunter', 'охотник'),
        ('dog', 'собака'),
        ('field', 'поле'),
        ('wait', 'ждать'),
        ('shoot', 'стрелять')
) AS v(english, russian)
JOIN categories c ON c.name = 'Hunting'
ON CONFLICT (english, russian) DO NOTHING;

-- =========================
-- Gym
-- =========================
INSERT INTO words (english, russian, category_id)
SELECT v.english, v.russian, c.id
FROM (
    VALUES
        ('gym', 'зал'),
        ('exercise', 'упражнение'),
        ('weight', 'вес'),
        ('lift', 'поднимать'),
        ('run', 'бегать'),
        ('machine', 'тренажер'),
        ('trainer', 'тренер'),
        ('set', 'подход'),
        ('rep', 'повтор'),
        ('strong', 'сильный'),
        ('fit', 'в форме'),
        ('body', 'тело'),
        ('sweat', 'пот'),
        ('rest', 'отдых'),
        ('goal', 'цель')
) AS v(english, russian)
JOIN categories c ON c.name = 'Gym'
ON CONFLICT (english, russian) DO NOTHING;

-- =========================
-- Yoga
-- =========================
INSERT INTO words (english, russian, category_id)
SELECT v.english, v.russian, c.id
FROM (
    VALUES
        ('yoga', 'йога'),
        ('pose', 'поза'),
        ('stretch', 'тянуться'),
        ('breath', 'дыхание'),
        ('relax', 'расслабиться'),
        ('balance', 'баланс'),
        ('mat', 'коврик'),
        ('body', 'тело'),
        ('mind', 'разум'),
        ('calm', 'спокойствие'),
        ('focus', 'концентрация'),
        ('slow', 'медленно'),
        ('practice', 'практика'),
        ('energy', 'энергия'),
        ('health', 'здоровье')
) AS v(english, russian)
JOIN categories c ON c.name = 'Yoga'
ON CONFLICT (english, russian) DO NOTHING;

-- =========================
-- Meditation
-- =========================
INSERT INTO words (english, russian, category_id)
SELECT v.english, v.russian, c.id
FROM (
    VALUES
        ('meditation', 'медитация'),
        ('silence', 'тишина'),
        ('mind', 'разум'),
        ('focus', 'фокус'),
        ('breath', 'дыхание'),
        ('calm', 'спокойствие'),
        ('relax', 'расслабиться'),
        ('peace', 'покой'),
        ('thought', 'мысль'),
        ('attention', 'внимание'),
        ('present', 'настоящее'),
        ('practice', 'практика'),
        ('session', 'сессия'),
        ('energy', 'энергия'),
        ('balance', 'баланс')
) AS v(english, russian)
JOIN categories c ON c.name = 'Meditation'
ON CONFLICT (english, russian) DO NOTHING;

-- =========================
-- Pets
-- =========================
INSERT INTO words (english, russian, category_id)
SELECT v.english, v.russian, c.id
FROM (
    VALUES
        ('pet', 'питомец'),
        ('dog', 'собака'),
        ('cat', 'кошка'),
        ('bird', 'птица'),
        ('fish', 'рыба'),
        ('food', 'еда'),
        ('water', 'вода'),
        ('walk', 'гулять'),
        ('play', 'играть'),
        ('toy', 'игрушка'),
        ('vet', 'ветеринар'),
        ('care', 'забота'),
        ('home', 'дом'),
        ('sleep', 'спать'),
        ('friend', 'друг')
) AS v(english, russian)
JOIN categories c ON c.name = 'Pets'
ON CONFLICT (english, russian) DO NOTHING;
