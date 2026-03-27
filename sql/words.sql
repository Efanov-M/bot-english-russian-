INSERT INTO words (english, russian, category_id) VALUES
('airport', 'аэропорт', 1),
('ticket', 'билет', 1),
('passport', 'паспорт', 1),
('flight', 'рейс', 1),
('gate', 'выход на посадку', 1),

('hotel', 'отель', 2),
('room', 'номер', 2),
('reservation', 'бронь', 2),
('key', 'ключ', 2),
('reception', 'ресепшн', 2),

('restaurant', 'ресторан', 3),
('menu', 'меню', 3),
('table', 'стол', 3),
('waiter', 'официант', 3),
('bill', 'счёт', 3),

('taxi', 'такси', 4),
('driver', 'водитель', 4),
('fare', 'стоимость проезда', 4),
('destination', 'место назначения', 4),
('traffic', 'трафик', 4),

('train', 'поезд', 5),
('station', 'станция', 5),
('platform', 'платформа', 5),
('schedule', 'расписание', 5),
('ticket office', 'касса', 5),

('bus', 'автобус', 6),
('stop', 'остановка', 6),
('route', 'маршрут', 6),
('driver', 'водитель', 6),
('passenger', 'пассажир', 6),

('shopping', 'покупки', 7),
('price', 'цена', 7),
('discount', 'скидка', 7),
('cash', 'наличные', 7),
('card', 'карта', 7),

('hospital', 'больница', 8),
('doctor', 'врач', 8),
('medicine', 'лекарство', 8),
('pharmacy', 'аптека', 8),
('pain', 'боль', 8),

('police', 'полиция', 9),
('help', 'помощь', 9),
('lost', 'потерянный', 9),
('report', 'заявление', 9),
('problem', 'проблема', 9),

('wifi', 'вайфай', 10),
('password', 'пароль', 10),
('connection', 'соединение', 10),
('internet', 'интернет', 10),
('signal', 'сигнал', 10)
ON CONFLICT (name) DO NOTHING;