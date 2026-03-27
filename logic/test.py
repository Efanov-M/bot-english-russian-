from random import randint, shuffle

dict_words = {'question_word':'', 'correct_answer':'', 'options':[] }

eng = ['a', 'b', 'c', 'd']
rus = ['A', 'B', 'C', 'D']
random_word = randint(0,len(eng)-1)
dict_words['question_word'] = eng.pop(random_word)
dict_words['correct_answer'] = rus[random_word]
shuffle(rus)
dict_words['options'] = rus
print(random_word)
print(dict_words)